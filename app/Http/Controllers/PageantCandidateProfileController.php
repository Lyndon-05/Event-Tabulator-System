<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

class PageantCandidateProfileController
{
    public function update(Request $request, int $entry)
    {
        $data = $request->validate(['production_number'=>'required|integer|min:1|max:4294967295','display_name'=>'required|string|max:150', 'photo'=>ParticipantPhotoController::rules(false)]);
        $data['display_name'] = trim($data['display_name']);
        if ($data['display_name'] === '') throw ValidationException::withMessages(['display_name'=>'Enter a display name.']);
        if ($request->hasFile('photo') && !$request->session()->get('admin_id')) abort(403);
        if ($request->hasFile('photo') && !Schema::hasTable('competition_participant_photos')) throw ValidationException::withMessages(['photo'=>'Photo storage is unavailable. Contact the administrator.']);
        $filename = $request->hasFile('photo') ? ParticipantPhotoController::saveFile($request->file('photo')) : null;
        try {
            $old = DB::transaction(function () use ($request, $entry, $data, $filename) {
                $candidate = DB::table('competition_entries')->where('entry_id',$entry)->first();
                abort_unless($candidate,404);
                $event = DB::table('competitions')->where('event_id',$candidate->event_id)->lockForUpdate()->first();
                abort_unless($event && strtolower(trim((string)$event->event_category)) === 'pageant' && (\App\Support\PageantNames::is($event->event_name,'mr-ms-adfc') || \App\Support\PageantCombinedSettings::applies($event)),404);
                $candidate = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->where('e.entry_id',$entry)->where('e.event_id',$event->event_id)->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->lockForUpdate()->first(['e.entry_id', 'e.participant_id']);
                abort_unless($candidate,404);
                $isMrMs = \App\Support\PageantNames::is($event->event_name,'mr-ms-adfc');
                $division = $isMrMs ? DB::table('competition_pageant_divisions')->where('entry_id',$entry)->lockForUpdate()->value('division') : '--';
                if ($isMrMs && !in_array($division,['Mr','Ms'],true)) throw ValidationException::withMessages(['production_number'=>'Assign the candidate to Mr. or Ms. before setting a production number.']);
                $departments = ['Hospitality Management', 'Computer Studies', 'Tourism Management', 'Engineering', 'AB', 'Criminology', 'Basic Education', 'Accountancy'];
                $isMissSports = \App\Support\PageantNames::is($event->event_name, 'miss-sports');
                $options = array_map(fn ($department) => ($isMissSports ? 'Ms' : $division).'. '.$department, $departments);
                $currentName = DB::table('competition_pageant_candidate_profiles')->where('entry_id', $entry)->value('display_name');
                if (($isMrMs || $isMissSports) && !in_array($data['display_name'], $options, true) && $data['display_name'] !== $currentName) throw ValidationException::withMessages(['display_name'=>'Choose a display name from the list.']);
                $nameKey = \App\Support\PageantDisplayName::key($data['display_name']);
                $otherNames = DB::table('competition_pageant_candidate_profiles')->where('event_id', $event->event_id)->where('entry_id', '<>', $entry)->pluck('display_name');
                if ($otherNames->contains(fn ($name) => \App\Support\PageantDisplayName::key((string) $name) === $nameKey)) throw ValidationException::withMessages(['display_name'=>'This display name is already used by another candidate in this event.']);
                if (!$isMrMs && DB::table('competition_pageant_candidate_profiles')->where('event_id',$event->event_id)->where('production_number',$data['production_number'])->where('entry_id','<>',$entry)->exists()) throw ValidationException::withMessages(['production_number'=>'This production number is already used in this event.']);
                if (DB::table('competition_pageant_category_scores as s')->join('competition_pageant_categories as c','c.id','=','s.category_id')->where('c.event_id',$event->event_id)->exists() || DB::table('competition_pageant_categories')->where('event_id',$event->event_id)->whereNotNull('closed_at')->exists()) throw ValidationException::withMessages(['production_number'=>'Candidate display details cannot be changed after scoring has started.']);
                DB::table('competition_pageant_candidate_profiles')->updateOrInsert(['entry_id'=>$entry], ['event_id'=>$event->event_id,'division'=>$division,'production_number'=>$data['production_number'],'display_name'=>trim($data['display_name']),'updated_by'=>$request->session()->get('admin_id') ?: $request->session()->get('staff_id'),'updated_at'=>now()]);
                if (!$filename) return null;
                DB::table('competition_participants')->where('participant_id', $candidate->participant_id)->lockForUpdate()->first();
                $old = DB::table('competition_participant_photos')->where('participant_id', $candidate->participant_id)->value('filename');
                $values = ['filename'=>$filename, 'updated_at'=>now(), 'created_at'=>now()];
                if (Schema::hasColumn('competition_participant_photos', 'is_public')) $values['is_public'] = false;
                DB::table('competition_participant_photos')->updateOrInsert(['participant_id'=>$candidate->participant_id], $values);
                return $old;
            });
        } catch (\Throwable $exception) {
            if ($filename) { try { ParticipantPhotoController::disk()->delete($filename); } catch (\Throwable $cleanup) { report($cleanup); } }
            if ($exception instanceof UniqueConstraintViolationException) throw ValidationException::withMessages(['production_number'=>'This production number is already used in this event or division.']);
            throw $exception;
        }
        if ($old && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $old)) { try { ParticipantPhotoController::disk()->delete($old); } catch (\Throwable $exception) { report($exception); } }
        return back()->with('success', $filename ? 'Candidate details and photo saved.' : 'Candidate display details saved.');
    }
}