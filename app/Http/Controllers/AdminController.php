<?php
namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class AdminController
{
    public function index(string $page)
    {
        if ($page === 'judges') return redirect()->route('admin.pageant-panel.index');
        if ($page === 'criteria') {
            $names = \App\Support\PageantNames::LABELS;
            $selected = request()->query('pageant', 'mr-ms-adfc');
            abort_unless(is_string($selected) && isset($names[$selected]), 404);
            $editions = \App\Support\PageantNames::query(DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['pageant']), $selected)->orderByDesc('event_date')->orderByDesc('event_id')->get();
            $edition = \App\Support\PageantSelection::choose($editions, request()->query('event'));
            $events = $edition ? collect([$edition]) : collect();
            $criteria = DB::table('competition_criteria as c')->join('competitions as e','e.event_id','=','c.event_id')->whereIn('c.event_id', $events->pluck('event_id'))->select('c.*','e.event_name')->orderBy('c.display_order')->orderBy('c.criterion_id')->get();
            return view('admin.criteria', compact('events','criteria','names','selected','editions','edition'));
        }
        if ($page === 'scores') {
            $scores = DB::table('competition_scores as s')
                ->join('competition_entries as en', 'en.entry_id', '=', 's.entry_id')
                ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
                ->join('competition_judges as ej', 'ej.assignment_id', '=', 's.assignment_id')
                ->join('users as u', 'u.user_id', '=', 'ej.judge_user_id')
                ->join('competition_criteria as c', 'c.criterion_id', '=', 's.criterion_id')
                ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
                ->leftJoin('competition_teams as t', 't.team_id', '=', 'en.team_id')
                ->select('e.event_name', 'en.entry_code', 'p.first_name', 'p.last_name', 't.team_name', 'u.full_name as judge_name', 'c.criterion_name', 'c.maximum_score', 's.score_value', 's.status')
                ->orderBy('e.event_name')->orderBy('en.entry_code')->orderBy('u.full_name')->orderBy('c.display_order')->get();
            return view('admin.scores', compact('scores'));
        }
        if ($page === 'rankings') {
            $results = DB::table('competition_results as r')
                ->join('competition_entries as en', 'en.entry_id', '=', 'r.entry_id')
                ->join('competitions as e', 'e.event_id', '=', 'en.event_id')
                ->leftJoin('competition_participants as p', 'p.participant_id', '=', 'en.participant_id')
                ->leftJoin('competition_teams as t', 't.team_id', '=', 'en.team_id')
                ->leftJoin('competition_point_awards as pa', 'pa.result_id', '=', 'r.result_id')
                ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])
                ->select('e.event_id', 'e.event_name', 'en.entry_code', 'p.first_name', 'p.last_name', 't.team_name', 'r.result_id', 'r.total_score', 'r.rank_position', 'r.result_status', 'pa.point_award_id', 'pa.points_awarded')
                ->orderBy('e.event_name')->orderBy('e.event_id')->orderByRaw('r.rank_position IS NULL')->orderBy('r.rank_position')->orderBy('en.entry_code')->get();
            $entries = DB::table('competition_entries as en')->join('competitions as e','e.event_id','=','en.event_id')
                ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])->where('en.status','Registered')->whereNotExists(fn ($q) => $q->selectRaw('1')->from('competition_results as r')->whereColumn('r.entry_id','en.entry_id'))
                ->select('en.entry_id','en.entry_code','e.event_name')->orderBy('e.event_name')->orderBy('en.entry_code')->get();
            $sportsEvents = DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports'])->orderBy('event_name')->get(['event_id','event_name']);
            $automaticEventIds = Schema::hasTable('sports_result_configs') ? DB::table('sports_result_configs')->pluck('event_id')->all() : [];
            $confirmedEventIds = Schema::hasTable('sports_result_configs') ? DB::table('sports_result_configs')->whereNotNull('confirmed_at')->pluck('event_id')->all() : [];
            return view('admin.rankings', compact('results','entries','sportsEvents','automaticEventIds','confirmedEventIds'));
        }
        if ($page === 'points') {
            $rules = DB::table('competition_point_rules as pr')->join('competitions as e','e.event_id','=','pr.event_id')
                ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])
                ->select('e.event_name','pr.rank_position','pr.points_value')->orderBy('e.event_name')->orderBy('pr.rank_position')->get();
            $awards = DB::table('competition_point_awards as pa')
                ->join('competition_results as r','r.result_id','=','pa.result_id')
                ->join('competition_entries as en','en.entry_id','=','r.entry_id')
                ->join('competitions as e','e.event_id','=','en.event_id')
                ->leftJoin('competition_participants as p','p.participant_id','=','pa.participant_id')
                ->leftJoin('competition_teams as t','t.team_id','=','pa.team_id')
                ->leftJoin('competition_point_rules as pr', function ($join) {
                    $join->on('pr.event_id', '=', 'en.event_id')->on('pr.rank_position', '=', 'r.rank_position');
                })
                ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports'])
                ->select('e.event_name','p.first_name','p.last_name','t.team_name','r.rank_position','r.result_status','pa.points_awarded','pr.points_value as rule_points')
                ->orderBy('e.event_name')->orderBy('r.rank_position')->get();
            $events = DB::table('competitions')->whereRaw('LOWER(TRIM(event_category)) = ?', ['sports'])->orderBy('event_name')->get(['event_id', 'event_name']);
            return view('admin.points', compact('rules','awards','events'));
        }
        if ($page === 'teams') {
            // Only finalized results contribute; a team with no finalized awards is not ranked.
            $standings = DB::table('competition_teams as t')
                ->leftJoin('competition_point_awards as pa', 'pa.team_id', '=', 't.team_id')
                ->leftJoin('competition_results as r', function ($join) {
                    $join->on('r.result_id', '=', 'pa.result_id')->where('r.result_status', '=', 'Finalized');
                })
                ->leftJoin('competition_entries as en', 'en.entry_id', '=', 'r.entry_id')
                ->leftJoin('competitions as e', function ($join) {
                    $join->on('e.event_id', '=', 'en.event_id')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['sports']);
                })
                ->select('t.team_name', 't.department')
                ->selectRaw('SUM(CASE WHEN e.event_id IS NOT NULL THEN pa.points_awarded ELSE 0 END) as points')
                ->selectRaw('COUNT(e.event_id) as award_count')
                ->groupBy('t.team_id','t.team_name','t.department')
                ->orderByDesc('points')->orderBy('t.team_name')->get();
            return view('admin.teams', compact('standings'));
        }
        $events = DB::table('competitions')->orderByDesc('event_id')->get();
        $participants = DB::table('competition_participants')->orderBy('last_name')->get();
        $judges = \App\Support\EventRoles::users('Judge')->orderBy('u.full_name')->get(['u.*']);
        $teams = DB::table('competition_teams')->orderBy('team_name')->get();
        $criteria = DB::table('competition_criteria')->join('competitions','competitions.event_id','=','competition_criteria.event_id')->orderBy('competitions.event_name')->orderBy('display_order')->get();
        $assignments = DB::table('competition_judges')->join('competitions','competitions.event_id','=','competition_judges.event_id')->join('users','users.user_id','=','competition_judges.judge_user_id')->select('competition_judges.*','competitions.event_name','users.full_name')->get();
        $counts = ['events'=>$events->count(), 'ongoing'=>$events->where('status','Ongoing')->count(), 'completed'=>$events->where('status','Completed')->count(), 'participants'=>$participants->count(), 'judges'=>$judges->count(), 'upcoming'=>$events->where('status','Upcoming')->count()];
        $archivesAvailable = $page === 'events' && Schema::hasTable('competition_event_archives');
        $archivedEventIds = $archivesAvailable ? DB::table('competition_event_archives')->pluck('event_id')->all() : [];
        if ($page === 'events' && Schema::hasTable('competition_event_schedules')) {
            $schedules = DB::table('competition_event_schedules')->whereIn('event_id', $events->pluck('event_id'))->get()->keyBy('event_id');
            foreach ($events as $event) {
                $schedule = $schedules->get($event->event_id);
                $event->venue = $schedule->venue ?? null;
                $event->start_time = $schedule->start_time ?? null;
                $event->end_time = $schedule->end_time ?? null;
            }
        }
        $photoStorageAvailable = $page === 'participants' && Schema::hasTable('competition_participant_photos');
        $photoParticipantIds = $photoStorageAvailable ? DB::table('competition_participant_photos')->pluck('participant_id')->all() : [];
        $photoVisibilityAvailable = $photoStorageAvailable && Schema::hasColumn('competition_participant_photos', 'is_public');
        $participantPhotos = $photoVisibilityAvailable ? DB::table('competition_participant_photos')->get()->keyBy('participant_id') : collect();
        $eligibleStudents = $page === 'participants' ? DB::table('students as s')
            ->whereExists(fn ($q) => $q->selectRaw('1')->from('enrollments as e')->whereColumn('e.student_id', 's.student_id')->where('e.enrollment_status', 'Confirmed'))
            ->whereNotExists(fn ($q) => $q->selectRaw('1')->from('competition_participants as p')->whereColumn('p.student_id', 's.student_id'))
            ->orderBy('s.last_name')->orderBy('s.first_name')->get(['s.student_id', 's.student_number', 's.first_name', 's.last_name']) : collect();
        return view('admin.'.$page, compact('events','participants','judges','teams','criteria','assignments','counts','photoStorageAvailable','photoParticipantIds','photoVisibilityAvailable','participantPhotos','eligibleStudents','archivesAvailable','archivedEventIds'));
    }

    public function store(Request $request, string $resource)
    {
        $uuid = (string) Str::uuid();
        switch ($resource) {
            case 'events':
                $data = $this->eventData($request); $data['created_by'] = $request->session()->get('admin_id') ?? $request->session()->get('staff_id');
                $schedule = $this->scheduleData($request);
                DB::transaction(function () use ($data, $uuid, $schedule) {
                    $id = DB::table('competitions')->insertGetId($data + ['record_uuid'=>$uuid]);
                    if ($schedule !== null) DB::table('competition_event_schedules')->insert(['event_id'=>$id] + $schedule);
                }); break;
            case 'participants':
                $data = $request->validate(['student_id'=>['required','integer','min:1'], 'participant_type'=>['required',Rule::in(['Individual','Team Member'])], 'status'=>['required',Rule::in(['Active','Inactive'])]]);
                $request->validate(['photo' => ParticipantPhotoController::rules(false)], [
                    'photo.image' => 'Please choose a valid image.',
                    'photo.mimes' => 'Please choose a JPG, PNG, or WebP image.',
                    'photo.max' => 'The photo must be 2 MB or smaller.',
                ]);
                if ($request->hasFile('photo') && !Schema::hasTable('competition_participant_photos')) {
                    throw ValidationException::withMessages(['photo' => 'Photo upload is not available yet. Please contact your system administrator.']);
                }
                $filename = $request->hasFile('photo') ? ParticipantPhotoController::saveFile($request->file('photo')) : null;
                try {
                    DB::transaction(function () use ($data, $uuid, $filename) {
                        $student = DB::table('students')->where('student_id', $data['student_id'])->lockForUpdate()->first();
                        $enrollment = DB::table('enrollments')->where('student_id', $data['student_id'])->where('enrollment_status', 'Confirmed')->orderByDesc('enrollment_id')->lockForUpdate()->first();
                        if (!$student || !$enrollment) throw ValidationException::withMessages(['student_id'=>'Choose a student with a confirmed enrollment.']);
                        $program = $enrollment->program_id ? DB::table('programs')->where('program_id', $enrollment->program_id)->value('program_code') : null;
                        $block = $enrollment->block_id ? DB::table('blocks')->where('block_id', $enrollment->block_id)->value('block_code') : null;
                        if (DB::table('competition_participants')->where('student_id', $student->student_id)->exists()) throw ValidationException::withMessages(['student_id'=>'This student is already a participant.']);
                        $id = DB::table('competition_participants')->insertGetId($data + ['first_name'=>$student->first_name, 'last_name'=>$student->last_name, 'student_reference'=>$student->student_number, 'program_section'=>implode(' / ', array_filter([$program, $block])), 'record_uuid'=>$uuid]);
                        if ($filename !== null) DB::table('competition_participant_photos')->insert(['participant_id'=>$id, 'filename'=>$filename, 'created_at'=>now(), 'updated_at'=>now()]);
                    });
                } catch (\Throwable $e) {
                    if ($filename !== null) { try { ParticipantPhotoController::disk()->delete($filename); } catch (\Throwable $cleanup) { report($cleanup); } }
                    if ($e instanceof UniqueConstraintViolationException) throw ValidationException::withMessages(['student_id'=>'This student or student reference is already registered as a participant.']);
                    throw $e;
                }
                break;
            case 'judges':
                return redirect()->route('admin.pageant-panel.index')->withErrors(['role'=>'Use the pageant panel to manage judges without accounts.']);
            case 'teams':
                $data=$request->validate(['team_name'=>'required|string|max:150','department'=>'nullable|string|max:150','coach_name'=>'nullable|string|max:150']);
                DB::table('competition_teams')->insert($data + ['record_uuid'=>$uuid]); break;
            case 'members':
                $data=$request->validate(['team_id'=>'required|exists:competition_teams,team_id','participant_id'=>['required','exists:competition_participants,participant_id',Rule::unique('competition_team_members','participant_id')->where('team_id',$request->input('team_id'))]]);
                DB::table('competition_team_members')->insert($data + ['record_uuid'=>$uuid]); break;
            case 'entries':
                $data=$request->validate(['event_id'=>'required|exists:competitions,event_id','participant_id'=>['required','exists:competition_participants,participant_id',Rule::unique('competition_entries','participant_id')->where('event_id',$request->input('event_id'))], 'entry_code'=>['required','string','max:30',Rule::unique('competition_entries','entry_code')->where('event_id',$request->input('event_id'))]]);
                DB::transaction(function () use ($data, $uuid) {
                    $event = DB::table('competitions')->where('event_id', $data['event_id'])->lockForUpdate()->first();
                    abort_unless($event, 404);
                    \App\Support\PageantRosterGuard::assertRegistrationAllowed($event);
                    $this->assertSportsRegistrationOpen($event->event_id);
                    DB::table('competition_entries')->insert($data + ['record_uuid'=>$uuid]);
                }); break;
            case 'team-entries':
                $data = $request->validate([
                    'event_id' => 'required|exists:competitions,event_id',
                    'team_id' => ['required', 'exists:competition_teams,team_id', Rule::unique('competition_entries', 'team_id')->where('event_id', $request->input('event_id'))],
                    'participant_id' => 'prohibited',
                    'entry_code' => ['required', 'string', 'max:30', Rule::unique('competition_entries', 'entry_code')->where('event_id', $request->input('event_id'))],
                ]);
                unset($data['participant_id']);
                try {
                    DB::transaction(function () use ($data, $uuid) {
                        $event = DB::table('competitions')->where('event_id', $data['event_id'])->lockForUpdate()->first();
                        abort_unless($event, 404);
                        \App\Support\PageantRosterGuard::assertRegistrationAllowed($event);
                        $this->assertSportsRegistrationOpen($event->event_id);
                        DB::table('competition_entries')->insert($data + ['participant_id' => null, 'record_uuid' => $uuid]);
                    });
                } catch (UniqueConstraintViolationException $e) {
                    $errors = [];
                    if (DB::table('competition_entries')->where('event_id', $data['event_id'])->where('team_id', $data['team_id'])->exists()) {
                        $errors['team_id'] = 'This team is already entered in this event.';
                    }
                    if (DB::table('competition_entries')->where('event_id', $data['event_id'])->where('entry_code', $data['entry_code'])->exists()) {
                        $errors['entry_code'] = 'This entry code is already used in this event.';
                    }
                    if (!$errors) {
                        throw $e;
                    }
                    throw ValidationException::withMessages($errors);
                }
                break;
            case 'assignments':
                $data=$request->validate(['event_id'=>'required|exists:competitions,event_id','judge_user_id'=>['required','integer',Rule::unique('competition_judges','judge_user_id')->where('event_id',$request->input('event_id'))]]);
                if (!\App\Support\EventRoles::users('Judge')->where('u.user_id', $data['judge_user_id'])->exists()) throw ValidationException::withMessages(['judge_user_id'=>'Choose an active judge with event access.']);
                DB::table('competition_judges')->insert($data + ['record_uuid'=>$uuid]); break;
            case 'criteria':
                $data=$this->criteriaData($request);
                DB::transaction(function () use ($data, $uuid, $request) {
                    if ($request->has('_pageant')) \App\Support\PageantSelection::lock((string) $request->input('_pageant'), $data['event_id']);
                    $event = DB::table('competitions')->where('event_id', $data['event_id'])->lockForUpdate()->first();
                    if ($event && strtolower(trim((string) $event->event_category)) === 'pageant' && Schema::hasTable('competition_pageant_categories') && DB::table('competition_pageant_categories')->where('event_id', $event->event_id)->exists()) throw ValidationException::withMessages(['event_id'=>'Pageant categories are already configured; new criteria cannot be added.']);
                    $this->assertCriteriaWeight($data);
                    DB::table('competition_criteria')->insert($data + ['record_uuid'=>$uuid]);
                }); break;
        }
        if ($resource === 'criteria' && $request->has('_pageant')) return redirect()->route('page', ['page'=>'criteria', 'pageant'=>$request->input('_pageant'), 'event'=>$request->input('event_id')])->with('success', 'Record saved successfully.');
        return back()->with('success', 'Record saved successfully.');
    }

    public function update(Request $request, string $resource, int $id)
    {
        $map=['events'=>['competitions','event_id'],'participants'=>['competition_participants','participant_id'],'criteria'=>['competition_criteria','criterion_id']];
        [$table, $key] = $map[$resource];
        abort_unless(DB::table($table)->where($key,$id)->exists(), 404);
        $data=match($resource) {
            'events'=>$this->eventData($request, $id),
            'participants'=>$this->participantData($request, $id),
            'criteria'=>$this->criteriaData($request, $id),
        };
        if ($resource === 'events' && Schema::hasTable('sports_result_configs') && DB::table('sports_result_configs')->where('event_id',$id)->exists() && strtolower(trim((string)$data['event_category'])) !== 'sports') throw ValidationException::withMessages(['event_category'=>'An event with sports result settings must remain categorized as Sports.']);
        if ($resource === 'criteria' && DB::table('competition_scores')->where('criterion_id',$id)->exists()) {
            throw ValidationException::withMessages(['criterion_name'=>'Criteria with recorded scores cannot be edited.']);
        }
        $schedule = $resource === 'events' ? $this->scheduleData($request) : null;
        DB::transaction(function () use ($table, $key, $id, $data, $resource, $schedule, $request) {
            if ($resource === 'criteria') {
                $original = DB::table('competition_criteria')->where('criterion_id', $id)->first();
                if ($request->has('_pageant')) {
                    $selectedEvent = \App\Support\PageantSelection::lock((string) $request->input('_pageant'), $data['event_id']);
                    if ((int) $original->event_id !== (int) $selectedEvent->event_id) throw ValidationException::withMessages(['event_id'=>'A criterion cannot be moved to another pageant.']);
                }
                $eventIds = array_unique([(int) $original->event_id, (int) $data['event_id']]); sort($eventIds);
                DB::table('competitions')->whereIn('event_id', $eventIds)->orderBy('event_id')->lockForUpdate()->get();
                if (Schema::hasTable('competition_pageant_category_weights') && DB::table('competition_pageant_category_weights')->where('criterion_id', $id)->exists()) throw ValidationException::withMessages(['criterion_name'=>'This criterion is already used by a pageant category and cannot be edited.']);
                $target = DB::table('competitions')->where('event_id', $data['event_id'])->first();
                if ($target && strtolower(trim((string) $target->event_category)) === 'pageant' && Schema::hasTable('competition_pageant_categories') && DB::table('competition_pageant_categories')->where('event_id', $target->event_id)->exists()) throw ValidationException::withMessages(['event_id'=>'Pageant categories are already configured; criteria cannot be moved into this event.']);
                $this->assertCriteriaWeight($data, $id, $original);
            }
            DB::table($table)->where($key,$id)->update($data);
            if ($resource === 'events' && $schedule !== null) DB::table('competition_event_schedules')->updateOrInsert(['event_id'=>$id], $schedule);
        });
        if ($resource === 'criteria' && $request->has('_pageant')) return redirect()->route('page', ['page'=>'criteria', 'pageant'=>$request->input('_pageant'), 'event'=>$request->input('event_id')])->with('success','Record updated successfully.');
        return back()->with('success','Record updated successfully.');
    }

    private function eventData(Request $r, ?int $id = null): array
    {
        $today = now('Asia/Manila');
        $year = $today->year;
        $minimumDate = $today->toDateString();
        $existingDate = $id === null ? null : DB::table('competitions')->where('event_id', $id)->value('event_date');
        return $r->validate([
            'event_name'=>'required|string|max:150', 'event_category'=>'required|string|max:100', 'description'=>'nullable|string',
            'event_date'=>['nullable', 'date_format:Y-m-d', function ($attribute, $value, $fail) use ($year, $minimumDate, $existingDate) {
                if ($value !== $existingDate && ($value < $minimumDate || $value > sprintf('%04d-12-31', $year + 1))) {
                    $fail('Please choose today or a later date, up to December 31, '.($year + 1).'.');
                }
            }],
            'status'=>['required',Rule::in(['Upcoming','Ongoing','Completed'])],
        ]);
    }
    private function scheduleData(Request $request): ?array
    {
        $data = $request->validate(['venue'=>'nullable|string|max:255', 'start_time'=>'nullable|date_format:H:i', 'end_time'=>'nullable|date_format:H:i']);
        if ($request->filled('end_time') && !$request->filled('start_time')) throw ValidationException::withMessages(['end_time'=>'Enter a start time before an end time.']);
        if ($request->filled('start_time') && $request->filled('end_time') && $data['end_time'] <= $data['start_time']) throw ValidationException::withMessages(['end_time'=>'The end time must be later than the start time on the same day.']);
        if (!$request->hasAny(['venue', 'start_time', 'end_time'])) return null;
        if (!Schema::hasTable('competition_event_schedules')) {
            if ($request->filled('venue') || $request->filled('start_time') || $request->filled('end_time')) throw ValidationException::withMessages(['venue'=>'Event schedule storage is not available. Contact the administrator.']);
            return null;
        }
        return ['venue'=>$data['venue'] ?? null, 'start_time'=>$data['start_time'] ?? null, 'end_time'=>$data['end_time'] ?? null];
    }
    private function participantData(Request $r, ?int $id=null): array
    {
        return $r->validate(['participant_type'=>['required',Rule::in(['Individual','Team Member'])],'status'=>['required',Rule::in(['Active','Inactive'])]]);
    }
    private function criteriaData(Request $r, ?int $id=null): array
    {
        return $r->validate(['event_id'=>'required|exists:competitions,event_id','criterion_name'=>['required','string','max:150',Rule::unique('competition_criteria','criterion_name')->where('event_id',$r->input('event_id'))->ignore($id,'criterion_id')],'description'=>'nullable|string','weight_percentage'=>['required','numeric','gt:0','max:100','regex:/^\d+(?:\.\d{1,2})?$/'],'maximum_score'=>'required|numeric|gt:0|max:99999.99','display_order'=>'required|integer|min:1']);
    }

    private function assertCriteriaWeight(array $data, ?int $id = null, $original = null): void
    {
        $weights = DB::table('competition_criteria')->where('event_id', $data['event_id'])->when($id !== null, fn ($q) => $q->where('criterion_id', '!=', $id))->pluck('weight_percentage');
        $other = $weights->sum(fn ($weight) => (int) round((float) $weight * 100));
        $proposed = $other + (int) round((float) $data['weight_percentage'] * 100);
        $old = $original && (int) $original->event_id === (int) $data['event_id'] ? $other + (int) round((float) $original->weight_percentage * 100) : null;
        if ($proposed > 10000 && !($old !== null && $old > 10000 && $proposed < $old)) {
            throw ValidationException::withMessages(['weight_percentage'=>'The total weight for this event cannot exceed 100%. Other criteria total '.number_format($other / 100, 2).'%. Reduce the weight and try again.']);
        }
    }

    private function assertSportsRegistrationOpen(int $event): void
    {
        if (Schema::hasTable('sports_result_configs') && DB::table('sports_result_configs')->where('event_id',$event)->whereNotNull('confirmed_at')->exists()) throw ValidationException::withMessages(['event_id'=>'Entries cannot be added after sports results are confirmed.']);
    }
}