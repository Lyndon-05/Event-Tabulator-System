<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class EventPublicationController
{
    public function publish(Request $request, int $id)
    {
        return $this->setPublication($request, $id, true);
    }

    public function withdraw(Request $request, int $id)
    {
        return $this->setPublication($request, $id, false);
    }

    private function setPublication(Request $request, int $id, bool $published)
    {
        $version = $request->validate([
            'publication_version' => ['required', 'integer', 'min:0'],
        ])['publication_version'];

        $updated = DB::table('competitions')->where('event_id', $id)
            ->where('publication_version', $version)
            ->update([
                'is_published' => $published,
                'publication_version' => DB::raw('publication_version + 1'),
            ]);

        if (! $updated) {
            abort_unless(DB::table('competitions')->where('event_id', $id)->exists(), 404);

            return redirect()->route('page', 'events')->withErrors([
                'publication_version' => 'Someone changed whether this event is public. Check its current status and try again.',
            ]);
        }

        return redirect()->route('page', 'events')->with('success', $published ? 'Event published. Its matches, final results and eligible team points can now be seen by everyone.' : 'Event removed from public view.');
    }
}
