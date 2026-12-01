<?php

namespace App\Http\Controllers;

use Illuminate\Database\UniqueConstraintViolationException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class PageantCandidateProfileController
{
    public function update(Request $request, int $entry)
    {
        $data = $request->validate(['production_number'=>'required|integer|min:1|max:4294967295','display_name'=>'required|string|max:150']);
        $data['display_name'] = trim($data['display_name']);
        if ($data['display_name'] === '') throw ValidationException::withMessages(['display_name'=>'Enter a display name.']);
        try {
            DB::transaction(function () use ($request, $entry, $data) {
                $candidate = DB::table('competition_entries')->where('entry_id',$entry)->first();
                abort_unless($candidate,404);
                $event = DB::table('competitions')->where('event_id',$candidate->event_id)->lockForUpdate()->first();
                abort_unless($event && strtolower(trim((string)$event->event_category)) === 'pageant' && \App\Support\PageantNames::is($event->event_name,'mr-ms-adfc'),404);
                $candidate = DB::table('competition_entries as e')->join('competition_participants as p','p.participant_id','=','e.participant_id')->where('e.entry_id',$entry)->where('e.event_id',$event->event_id)->where('e.status','Registered')->whereNull('e.team_id')->whereNotNull('p.student_id')->lockForUpdate()->first(['e.entry_id']);
                abort_unless($candidate,404);
                $division = DB::table('competition_pageant_divisions')->where('entry_id',$entry)->lockForUpdate()->value('division');
                if (!in_array($division,['Mr','Ms'],true)) throw ValidationException::withMessages(['production_number'=>'Assign the candidate to Mr. or Ms. before setting a production number.']);
                $departments = ['Hospitality Management', 'Computer Studies', 'Tourism Management', 'Engineering', 'AB', 'Criminology', 'Basic Education', 'Accountancy'];
                $options = array_map(fn ($department) => $division.'. '.$department, $departments);
                $currentName = DB::table('competition_pageant_candidate_profiles')->where('entry_id', $entry)->value('display_name');
                if (!in_array($data['display_name'], $options, true) && $data['display_name'] !== $currentName) throw ValidationException::withMessages(['display_name'=>'Choose a display name from the list.']);
                if (DB::table('competition_pageant_category_scores as s')->join('competition_pageant_categories as c','c.id','=','s.category_id')->where('c.event_id',$event->event_id)->exists() || DB::table('competition_pageant_categories')->where('event_id',$event->event_id)->whereNotNull('closed_at')->exists()) throw ValidationException::withMessages(['production_number'=>'Candidate display details cannot be changed after scoring has started.']);
                DB::table('competition_pageant_candidate_profiles')->updateOrInsert(['entry_id'=>$entry], ['event_id'=>$event->event_id,'division'=>$division,'production_number'=>$data['production_number'],'display_name'=>trim($data['display_name']),'updated_by'=>$request->session()->get('admin_id') ?: $request->session()->get('staff_id'),'updated_at'=>now()]);
            });
        } catch (UniqueConstraintViolationException $exception) {
            throw ValidationException::withMessages(['production_number'=>'This production number is already used in this division.']);
        }
        return back()->with('success','Candidate display details saved.');
    }
}