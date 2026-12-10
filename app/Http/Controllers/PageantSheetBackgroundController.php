<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\ValidationException;

class PageantSheetBackgroundController
{
    public static function disk()
    {
        return Storage::build(['driver'=>'local', 'root'=>storage_path('app/private/pageant-sheet-backgrounds'), 'throw'=>true]);
    }

    public function store(Request $request, int $event)
    {
        abort_unless(Schema::hasTable('competition_pageant_sheet_themes') && Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename'), 503, 'Background image storage is unavailable.');
        $pageant = DB::table('competitions')->where('event_id',$event)->first();
        abort_unless($pageant && strtolower(trim((string)$pageant->event_category)) === 'pageant', 404);
        $request->validate(['background'=>['required','file','image','mimes:jpg,jpeg,png,webp','max:4096']]);
        $file = $request->file('background');
        $extension = match ($file->getMimeType()) {
            'image/jpeg'=>'jpg', 'image/png'=>'png', 'image/webp'=>'webp',
            default=>throw ValidationException::withMessages(['background'=>'Choose a JPG, PNG, or WebP image.']),
        };
        $filename = bin2hex(random_bytes(16)).'.'.$extension;
        self::disk()->putFileAs('', $file, $filename);
        try {
            $old = DB::transaction(function () use ($event, $filename) {
                abort_unless(DB::table('competitions')->where('event_id',$event)->lockForUpdate()->exists(), 404);
                $old = DB::table('competition_pageant_sheet_themes')->where('event_id',$event)->value('image_filename');
                DB::table('competition_pageant_sheet_themes')->updateOrInsert(['event_id'=>$event], ['theme'=>'custom','image_filename'=>$filename]);
                return $old;
            });
        } catch (\Throwable $exception) {
            self::disk()->delete($filename);
            throw $exception;
        }
        if ($old && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $old)) {
            try { self::disk()->delete($old); } catch (\Throwable $exception) { report($exception); }
        }
        return back()->with('success', 'Custom background saved. Tabulators will see it after reloading.');
    }

    public function showForAdmin(int $event)
    {
        abort_unless(Schema::hasTable('competition_pageant_sheet_themes') && Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename'), 404);
        $filename = DB::table('competition_pageant_sheet_themes as t')->join('competitions as e', 'e.event_id', '=', 't.event_id')->where('t.event_id', $event)->where('t.theme', 'custom')->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->value('t.image_filename');
        abort_unless($filename && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $filename) && self::disk()->exists($filename), 404);
        return self::disk()->response($filename, null, ['Cache-Control'=>'private, no-store', 'X-Content-Type-Options'=>'nosniff']);
    }

    public function show(Request $request, int $judge)
    {
        $user = $request->attributes->get('staffUser');
        abort_unless($user && $user->role === 'Tabulator', 403);
        abort_unless(Schema::hasTable('competition_pageant_sheet_themes') && Schema::hasColumn('competition_pageant_sheet_themes', 'image_filename'), 404);
        $filename = DB::table('competition_pageant_panel_judges as j')
            ->join('competitions as e','e.event_id','=','j.event_id')
            ->join('competition_pageant_sheet_themes as t','t.event_id','=','j.event_id')
            ->where('j.id',$judge)->where('j.active_user_id',$user->user_id)->whereNull('j.deleted_at')
            ->whereRaw('LOWER(TRIM(e.event_category)) = ?', ['pageant'])->where('t.theme','custom')->value('t.image_filename');
        abort_unless($filename && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $filename) && self::disk()->exists($filename), 404);
        return self::disk()->response($filename, null, ['Cache-Control'=>'private, no-store', 'X-Content-Type-Options'=>'nosniff']);
    }
}