<?php

namespace App\Http\Controllers;

use App\Support\PageantAdvancementSettings;
use App\Support\PageantNames;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

class PageantAdvancementSettingsController
{
    public function show(Request $request, int $event)
    {
        $pageant = DB::table('competitions')->where('event_id', $event)->first();
        abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant' && PageantNames::is($pageant->event_name, 'mr-ms-adfc'), 404);
        $user = $request->attributes->get('pageantManager');
        return response()->view('staff.pageant-advancement-settings', ['pageant'=>$pageant, 'user'=>$user, 'method'=>PageantAdvancementSettings::method($event), 'started'=>PageantAdvancementSettings::started($event), 'available'=>Schema::hasTable('competition_pageant_top_six_methods')])->header('Cache-Control', 'no-store, private');
    }

    public function update(Request $request, int $event)
    {
        $data = $request->validate(['method'=>'required|in:percentage,ranking']);
        foreach (['competition_pageant_top_six_methods','competition_pageant_top_six_order','competition_pageant_top_six_tie_decisions'] as $table) if (!Schema::hasTable($table)) throw ValidationException::withMessages(['method'=>'Top 6 configuration storage is unavailable.']);
        DB::transaction(function () use ($request, $event, $data) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim($pageant->event_category)) === 'pageant' && PageantNames::is($pageant->event_name, 'mr-ms-adfc'), 404);
            if (PageantAdvancementSettings::started($event) || DB::table('competition_pageant_advancements')->where('event_id', $event)->exists()) throw ValidationException::withMessages(['method'=>'The Top 6 method is locked because scoring has started or finalists are confirmed.']);
            $user = $request->attributes->get('pageantManager');
            abort_unless($user, 403);
            DB::table('competition_pageant_top_six_methods')->updateOrInsert(['event_id'=>$event], ['method'=>$data['method'], 'updated_by'=>$user->user_id, 'updated_at'=>now()]);
        });
        return back()->with('success', 'Top 6 method saved.')->with('topSixSettingsEvent', $event);
    }
}