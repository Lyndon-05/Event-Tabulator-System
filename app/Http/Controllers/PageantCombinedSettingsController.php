<?php

namespace App\Http\Controllers;

use App\Support\PageantAdvancementSettings;
use App\Support\PageantCombinedSettings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

class PageantCombinedSettingsController
{
    public function update(Request $request, int $event)
    {
        $data = $request->validate(['method'=>'required|in:points,ranking']);
        if (!Schema::hasTable('competition_pageant_combined_methods')) throw ValidationException::withMessages(['method'=>'Scoring system storage is unavailable. Contact the administrator.']);
        DB::transaction(function () use ($request, $event, $data) {
            $pageant = DB::table('competitions')->where('event_id', $event)->lockForUpdate()->first();
            abort_unless($pageant && strtolower(trim((string) $pageant->event_category)) === 'pageant' && PageantCombinedSettings::applies($pageant), 404);
            if (PageantAdvancementSettings::started($event)) throw ValidationException::withMessages(['method'=>'The scoring system is locked because scoring has started.']);
            $admin = $request->session()->get('admin_id');
            abort_unless($admin, 403);
            DB::table('competition_pageant_combined_methods')->updateOrInsert(['event_id'=>$event], ['method'=>$data['method'], 'updated_by'=>$admin, 'updated_at'=>now()]);
        });
        return back()->with('success', 'Scoring system saved.')->with('combinedSettingsEvent', $event);
    }
}