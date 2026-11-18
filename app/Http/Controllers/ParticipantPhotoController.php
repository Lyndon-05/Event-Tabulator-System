<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

class ParticipantPhotoController
{
    public static function disk()
    {
        return Storage::build(['driver' => 'local', 'root' => storage_path('app/private/participant-photos'), 'throw' => true]);
    }

    public static function rules(bool $required = true): array
    {
        return [$required ? 'required' : 'nullable', 'file', 'image', 'mimes:jpg,jpeg,png,webp', 'max:2048'];
    }

    public static function saveFile(\Illuminate\Http\UploadedFile $file): string
    {
        $extension = match ($file->getMimeType()) {
            'image/jpeg' => 'jpg', 'image/png' => 'png', 'image/webp' => 'webp',
            default => throw ValidationException::withMessages(['photo' => 'Please choose a JPG, PNG, or WebP image.']),
        };
        $filename = bin2hex(random_bytes(16)).'.'.$extension;
        self::disk()->putFileAs('', $file, $filename);
        return $filename;
    }

    public function show(int $participant)
    {
        $photo = DB::table('competition_participant_photos')->where('participant_id', $participant)->first();
        abort_unless($photo && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $photo->filename) && $this->disk()->exists($photo->filename), 404);
        return response()->file($this->disk()->path($photo->filename), ['Cache-Control' => 'private, no-store', 'X-Content-Type-Options' => 'nosniff']);
    }

    public function store(Request $request, int $participant)
    {
        $request->validate(['photo' => self::rules()], [
            'photo.required' => 'Please choose a photo.',
            'photo.image' => 'Please choose a valid image.',
            'photo.mimes' => 'Please choose a JPG, PNG, or WebP image.',
            'photo.max' => 'The photo must be 2 MB or smaller.',
        ]);
        $filename = self::saveFile($request->file('photo'));
        try {
            $old = DB::transaction(function () use ($participant, $filename) {
                abort_unless(DB::table('competition_participants')->where('participant_id', $participant)->lockForUpdate()->exists(), 404);
                $old = DB::table('competition_participant_photos')->where('participant_id', $participant)->value('filename');
                $values = ['filename' => $filename, 'updated_at' => now(), 'created_at' => now()];
                if (Schema::hasColumn('competition_participant_photos', 'is_public')) $values['is_public'] = false;
                DB::table('competition_participant_photos')->updateOrInsert(['participant_id' => $participant], $values);
                return $old;
            });
        } catch (\Throwable $e) {
            $this->disk()->delete($filename);
            throw $e;
        }
        if ($old && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $old)) {
            try { $this->disk()->delete($old); } catch (\Throwable $e) { report($e); }
        }
        return back()->with('success', 'Participant photo saved.');
    }

    public function visibility(Request $request, int $participant)
    {
        $data = $request->validate(['is_public' => ['required', 'boolean'], 'filename' => ['required', 'string', 'max:80']]);
        $updated = DB::table('competition_participant_photos')->where('participant_id', $participant)->where('filename', $data['filename'])->update(['is_public' => $data['is_public'], 'updated_at' => now()]);
        if (!$updated && !DB::table('competition_participant_photos')->where('participant_id', $participant)->where('filename', $data['filename'])->exists()) {
            return back()->withErrors(['photo_visibility' => 'The photo has changed. Please review it before changing its visibility.']);
        }
        return back()->with('success', $data['is_public'] ? 'Photo approved for public events.' : 'Photo removed from public events.');
    }

    public function destroy(int $participant)
    {
        $old = DB::transaction(function () use ($participant) {
            abort_unless(DB::table('competition_participants')->where('participant_id', $participant)->lockForUpdate()->exists(), 404);
            $old = DB::table('competition_participant_photos')->where('participant_id', $participant)->value('filename');
            DB::table('competition_participant_photos')->where('participant_id', $participant)->delete();
            return $old;
        });
        if ($old && preg_match('/\A[a-f0-9]{32}\.(jpg|png|webp)\z/', $old)) {
            try { $this->disk()->delete($old); } catch (\Throwable $e) { report($e); }
        }
        return back()->with('success', 'Participant photo removed.');
    }
}