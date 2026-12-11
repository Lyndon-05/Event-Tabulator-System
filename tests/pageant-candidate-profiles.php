<?php

require __DIR__.'/pageant-categories.php';

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

// The fixture has scores; remove them only in this isolated in-memory database.
DB::table('competition_pageant_score_audit')->delete();
DB::table('competition_pageant_category_scores')->delete();
DB::table('competition_pageant_categories')->update(['closed_at'=>null]);
$controller = new App\Http\Controllers\PageantCandidateProfileController();
$profileRequest = function ($number,$name) use ($session) { $r=Request::create('/','PUT',['production_number'=>$number,'display_name'=>$name]); $r->setLaravelSession($session); return $r; };
$controller->update($profileRequest(1,'Mr. Engineering'),1);
$controller->update($profileRequest(1,'Ms. Engineering'),2);
if (DB::table('competition_pageant_candidate_profiles')->count() !== 2) throw new RuntimeException('Cross-division number sharing failed');
DB::table('competition_pageant_divisions')->where('entry_id',2)->update(['division'=>'Mr']);
try { $controller->update($profileRequest(2,'Mr. Engineering'),2); throw new RuntimeException('Duplicate Mr. & Ms. name accepted'); } catch (ValidationException $e) { if (!isset($e->errors()['display_name'])) throw $e; }
try { $controller->update($profileRequest(1,'Mr. Duplicate'),2); throw new RuntimeException('Duplicate number accepted in same division'); } catch (ValidationException $e) {}
if (DB::table('competition_participants')->where('participant_id',1)->value('first_name') !== 'Candidate') throw new RuntimeException('Student-linked name changed');
Schema::create('competition_participant_photos', function (\Illuminate\Database\Schema\Blueprint $t) { $t->integer('participant_id')->primary(); $t->string('filename'); $t->boolean('is_public')->default(false); $t->timestamps(); });
$temporaryStorage = sys_get_temp_dir().DIRECTORY_SEPARATOR.'pageant-photo-test-'.bin2hex(random_bytes(8));
app()->useStoragePath($temporaryStorage);
$imagePath = $temporaryStorage.DIRECTORY_SEPARATOR.'upload.png';
mkdir($temporaryStorage, 0777, true);
file_put_contents($imagePath, base64_decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/aN8AAAAASUVORK5CYII='));
$upload = fn () => new \Illuminate\Http\UploadedFile($imagePath, 'photo.png', 'image/png', null, true);
$withPhoto = Request::create('/', 'POST', ['production_number'=>1,'display_name'=>'Mr. Engineering'], [], ['photo'=>$upload()]); $withPhoto->setLaravelSession($session);
$controller->update($withPhoto, 1);
$photo = DB::table('competition_participant_photos')->where('participant_id',1)->first();
if (!$photo || !App\Http\Controllers\ParticipantPhotoController::disk()->exists($photo->filename)) throw new RuntimeException('Candidate photo was not saved');
DB::table('competition_participant_photos')->where('participant_id',1)->update(['is_public'=>true]);
$controller->update($withPhoto, 1);
$replacement = DB::table('competition_participant_photos')->where('participant_id',1)->first();
if ($replacement->filename === $photo->filename || $replacement->is_public || App\Http\Controllers\ParticipantPhotoController::disk()->exists($photo->filename)) throw new RuntimeException('Photo replacement or visibility reset failed');
$bad = Request::create('/', 'POST', ['production_number'=>1,'display_name'=>'Ms. Engineering'], [], ['photo'=>$upload()]); $bad->setLaravelSession($session);
try { $controller->update($bad, 1); throw new RuntimeException('Invalid profile saved with photo'); } catch (ValidationException $e) {}
if (DB::table('competition_participant_photos')->where('participant_id',1)->value('filename') !== $replacement->filename || count(App\Http\Controllers\ParticipantPhotoController::disk()->files()) !== 1) throw new RuntimeException('Failed update changed photo or leaked file');
App\Http\Controllers\ParticipantPhotoController::disk()->delete($replacement->filename);
unlink($imagePath);
DB::table('competition_pageant_category_scores')->insert(['category_id'=>$categories[0]->id,'judge_id'=>$judge->id,'entry_id'=>1,'recorded_by'=>2,'score'=>10,'created_at'=>now(),'updated_at'=>now()]);
try { $controller->update($profileRequest(2,'Changed'),1); throw new RuntimeException('Profile changed after scoring began'); } catch (ValidationException $e) {}
echo "PASS production numbers shared across divisions, duplicates rejected within division, student name unchanged\n";