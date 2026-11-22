<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

class EventArchiveController
{
    public function destroy(Request $request, int $event)
    {
        $data = $request->validate(['confirmation'=>'required|string|max:150']);
        \App\Support\EventDeletion::delete($event, $data['confirmation']);
        return redirect()->route('page','events')->with('success','Event and its event-owned records were permanently deleted.');
    }
    public function archive(Request $request, int $event)
    {
        if (!Schema::hasTable('competition_event_archives')) throw ValidationException::withMessages(['event'=>'Archive storage is unavailable.']);
        DB::transaction(function () use ($request,$event) {
            $record = DB::table('competitions')->where('event_id',$event)->lockForUpdate()->first();
            abort_unless($record,404);
            if (DB::table('competition_event_archives')->where('event_id',$event)->exists()) throw ValidationException::withMessages(['event'=>'This event is already archived.']);
            DB::table('competitions')->where('event_id',$event)->update(['is_published'=>false, 'publication_version'=>DB::raw('publication_version + 1')]);
            DB::table('competition_event_archives')->insert(['event_id'=>$event,'archived_by'=>$request->session()->get('admin_id'),'archived_at'=>now()]);
        });
        return back()->with('success','Event archived and removed from public view.');
    }

    public function restore(int $event)
    {
        if (!Schema::hasTable('competition_event_archives')) throw ValidationException::withMessages(['event'=>'Archive storage is unavailable.']);
        DB::transaction(function () use ($event) {
            abort_unless(DB::table('competitions')->where('event_id',$event)->lockForUpdate()->first(),404);
            if (!DB::table('competition_event_archives')->where('event_id',$event)->delete()) throw ValidationException::withMessages(['event'=>'This event is not archived.']);
        });
        return back()->with('success','Event restored as unpublished.');
    }
}