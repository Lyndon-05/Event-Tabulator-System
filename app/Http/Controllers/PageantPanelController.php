<?php

namespace App\Http\Controllers;

use App\Support\EventRoles;
use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantPanelController
{
    public function index(Request $request)
    {
        $names = \App\Support\PageantNames::LABELS;
        $selected = $request->query('pageant', 'mr-ms-adfc');
        abort_unless(is_string($selected) && isset($names[$selected]), 404);
        $editions = \App\Support\PageantNames::query(DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant']), $selected)->orderByDesc('event_date')->orderByDesc('event_id')->get();
        $edition = \App\Support\PageantSelection::choose($editions, $request->query('event'));
        $events = $edition ? collect([$edition]) : collect();
        $judges = DB::table('competition_pageant_panel_judges as j')->join('competitions as e', 'e.event_id', '=', 'j.event_id')->join('users as p', 'p.user_id', '=', 'j.primary_user_id')->join('users as b', 'b.user_id', '=', 'j.backup_user_id')->whereNull('j.deleted_at')->select('j.*', 'e.event_name', 'p.full_name as primary_name', 'b.full_name as backup_name')->orderBy('e.event_name')->orderBy('j.label')->get();
        $tabulators = EventRoles::users('Tabulator')->orderBy('u.full_name')->get(['u.user_id', 'u.full_name']);
        $categories = DB::table('competition_pageant_categories')->whereIn('event_id', $events->pluck('event_id'))->orderBy('category_order')->get();
        $candidates = DB::table('competition_entries as e')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')
            ->whereIn('e.event_id', $events->pluck('event_id'))->where('e.status', 'Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')
            ->select('e.entry_id', 'e.event_id', 'e.entry_code', 'p.participant_id', 'p.first_name', 'p.last_name')->orderBy('e.entry_code')->get();
        $photoParticipantIds = \Illuminate\Support\Facades\Schema::hasTable('competition_participant_photos')
            ? DB::table('competition_participant_photos')->whereIn('participant_id', $candidates->pluck('participant_id'))->pluck('participant_id')->all()
            : [];
        $scores = DB::table('competition_pageant_category_scores as s')->join('competition_pageant_panel_judges as j', 'j.id', '=', 's.judge_id')->join('competition_entries as e', 'e.entry_id', '=', 's.entry_id')->join('competition_participants as p', 'p.participant_id', '=', 'e.participant_id')->whereIn('s.category_id', $categories->pluck('id'))->whereIn('j.event_id', $events->pluck('event_id'))->whereIn('e.event_id', $events->pluck('event_id'))->select('s.*', 'j.label as judge_label', 'e.entry_code', 'p.first_name', 'p.last_name')->orderBy('e.entry_code')->orderBy('j.label')->get();
        $sheetLocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_locks');
        $sheetUnlocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_unlocks');
        $sheetLocks = $sheetLocksAvailable ? DB::table('competition_pageant_sheet_locks')->get() : collect();
        $divisionLocksAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_division_sheet_locks') && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_division_unlocks');
        $divisionLocks = $divisionLocksAvailable ? DB::table('competition_pageant_division_sheet_locks')->get() : collect();
        $divisionsAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_divisions');
        $divisions = $divisionsAvailable ? DB::table('competition_pageant_divisions')->whereIn('entry_id', $candidates->pluck('entry_id'))->get()->keyBy('entry_id') : collect();
        $profilesAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_candidate_profiles');
        $profiles = $profilesAvailable ? DB::table('competition_pageant_candidate_profiles')->whereIn('entry_id', $candidates->pluck('entry_id'))->get()->keyBy('entry_id') : collect();
        $scoringCandidates = $candidates;
        $advancementNotice = null;
        $currentCategory = $categories->whereNull('closed_at')->first();
        if ($currentCategory) {
            try {
                $eligible = \App\Support\PageantAdvancement::entries($currentCategory);
                if ($eligible !== null) $scoringCandidates = $candidates->whereIn('entry_id',$eligible);
            } catch (ValidationException $exception) {
                $scoringCandidates = collect();
                $advancementNotice = 'Final Q&A scoring is locked until Top 6 is confirmed.';
            }
        }
        $judges = $judges->whereIn('event_id', $events->pluck('event_id'));
        $sheetThemesAvailable = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_themes');
        $sheetImagesAvailable = $sheetThemesAvailable && \Illuminate\Support\Facades\Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename');
        $sheetThemes = \App\Support\PageantSheetTheme::forEvents($events->pluck('event_id'));
        $sheetImages = $sheetImagesAvailable ? DB::table('competition_pageant_sheet_themes')->whereIn('event_id', $events->pluck('event_id'))->whereNotNull('image_filename')->pluck('event_id')->all() : [];
        $setupMissing = $edition ? \App\Support\PageantSetup::missing($edition) : [];
        return view('admin.pageant-panel', compact('events', 'editions', 'edition', 'judges', 'tabulators', 'categories', 'scores', 'candidates', 'scoringCandidates', 'advancementNotice', 'sheetLocks', 'sheetLocksAvailable', 'sheetUnlocksAvailable', 'selected', 'names', 'divisionsAvailable', 'divisions', 'divisionLocksAvailable', 'divisionLocks', 'profilesAvailable', 'profiles', 'photoParticipantIds', 'sheetThemesAvailable', 'sheetImagesAvailable', 'sheetThemes', 'sheetImages', 'setupMissing'));
    }

    public function updateTheme(Request $request, int $event)
    {
        abort_unless(\Illuminate\Support\Facades\Schema::hasTable('competition_pageant_sheet_themes'), 503, 'Score sheet theme storage is unavailable.');
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant', 404);
        $data = $request->validate(['theme'=>['required', \Illuminate\Validation\Rule::in(array_keys(\App\Support\PageantSheetTheme::OPTIONS))]]);
        if ($data['theme'] === 'custom' && (!\Illuminate\Support\Facades\Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename') || !DB::table('competition_pageant_sheet_themes')->where('event_id', $event)->whereNotNull('image_filename')->exists())) throw ValidationException::withMessages(['theme'=>'Upload a custom background image first.']);
        DB::table('competition_pageant_sheet_themes')->updateOrInsert(['event_id'=>$event], ['theme'=>$data['theme']]);
        return back()->with('success', 'Score sheet background updated. Tabulators will see it when they reload.');
    }

    public function store(Request $request)
    {
        $data = $this->validated($request);
        $selected = $request->query('pageant');
        abort_unless(is_string($selected) && isset(\App\Support\PageantNames::LABELS[$selected]), 404);
        try {
            DB::transaction(function () use ($data, $selected) {
                $event = DB::table('competitions')->where('event_id', $data['event_id'])->lockForUpdate()->first();
                abort_unless($event && strtolower(trim($event->event_category)) === 'pageant', 404);
                \App\Support\PageantSelection::lock($selected, $event->event_id);
                $this->ensurePanelChangeAllowed((int) $event->event_id);
                $this->checkTabulators($data);
                DB::table('competition_pageant_panel_judges')->insert($data + ['active_user_id'=>$data['primary_user_id'], 'created_at'=>now(), 'updated_at'=>now()]);
            });
        } catch (UniqueConstraintViolationException $e) {
            throw ValidationException::withMessages(['label'=>'That judge label has already been used in this pageant.']);
        }
        return back()->with('success', 'Pageant judge and tabulators added.');
    }

    public function update(Request $request, int $judge)
    {
        $data = $request->validate(['label'=>'required|string|max:100']);
        try {
            $record = DB::table('competition_pageant_panel_judges')->where('id', $judge)->whereNull('deleted_at')->first();
            abort_unless($record, 404);
            DB::table('competition_pageant_panel_judges')->where('id', $judge)->whereNull('deleted_at')->update(['label'=>$data['label'], 'updated_at'=>now()]);
        } catch (UniqueConstraintViolationException $e) {
            throw ValidationException::withMessages(['label'=>'That judge label has already been used in this pageant.']);
        }
        return back()->with('success', 'Judge label updated.');
    }

    public function destroy(int $judge)
    {
        DB::transaction(function () use ($judge) {
            $record = DB::table('competition_pageant_panel_judges')->where('id', $judge)->whereNull('deleted_at')->first();
            abort_unless($record, 404);
            DB::table('competitions')->where('event_id', $record->event_id)->lockForUpdate()->first();
            $this->ensurePanelChangeAllowed((int) $record->event_id);
            DB::table('competition_pageant_panel_judges')->where('id', $judge)->whereNull('deleted_at')->update(['deleted_at'=>now(), 'updated_at'=>now()]);
        });
        return back()->with('success', 'Judge removed from the pageant panel.');
    }

    public function activate(Request $request, int $judge)
    {
        $data = $request->validate(['reason'=>'required|string|max:1000']);
        DB::transaction(function () use ($judge, $data, $request) {
            $record = DB::table('competition_pageant_panel_judges')->where('id', $judge)->whereNull('deleted_at')->lockForUpdate()->first();
            abort_unless($record, 404);
            if ((int) $record->active_user_id !== (int) $record->primary_user_id || !EventRoles::users('Tabulator')->where('u.user_id', $record->backup_user_id)->exists()) throw ValidationException::withMessages(['reason'=>'An active backup is required and takeover can happen only once.']);
            DB::table('competition_pageant_takeovers')->insert(['judge_id'=>$judge, 'activated_by'=>$request->session()->get('admin_id'), 'reason'=>$data['reason'], 'activated_at'=>now()]);
            DB::table('competition_pageant_panel_judges')->where('id', $judge)->update(['active_user_id'=>$record->backup_user_id, 'updated_at'=>now()]);
        });
        return back()->with('success', 'Backup activated for the remainder of the pageant.');
    }

    private function validated(Request $request): array
    {
        return $request->validate(['event_id'=>'required|integer|min:1', 'label'=>'required|string|max:100', 'primary_user_id'=>'required|integer|min:1', 'backup_user_id'=>'required|integer|min:1|different:primary_user_id']);
    }

    private function ensurePanelChangeAllowed(int $event): void
    {
        $categories = DB::table('competition_pageant_categories')->where('event_id', $event)->orderBy('category_order')->get();
        if ($categories->isEmpty()) return;
        $current = $categories->firstWhere('closed_at', null);
        if (!$current) throw ValidationException::withMessages(['label'=>'All categories are saved; the judging panel cannot be changed.']);
        if (DB::table('competition_pageant_category_scores')->where('category_id', $current->id)->exists()) throw ValidationException::withMessages(['label'=>'The current category already has scores. Change judges only before scoring begins for a category.']);
        foreach (['competition_pageant_sheet_locks', 'competition_pageant_division_sheet_locks'] as $table) {
            if (\Illuminate\Support\Facades\Schema::hasTable($table) && DB::table($table)->where('category_id', $current->id)->exists()) throw ValidationException::withMessages(['label'=>'The current category has locked sheets. Change judges only before scoring begins for a category.']);
        }
    }

    private function checkTabulators(array $data): void
    {
        foreach ([$data['primary_user_id'], $data['backup_user_id']] as $id) {
            if (!EventRoles::users('Tabulator')->where('u.user_id', $id)->exists()) throw ValidationException::withMessages(['primary_user_id'=>'Select active tabulators with event access.']);
        }
    }
}