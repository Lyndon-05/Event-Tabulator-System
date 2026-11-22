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
try { $controller->update($profileRequest(1,'Mr. Duplicate'),2); throw new RuntimeException('Duplicate number accepted in same division'); } catch (ValidationException $e) {}
if (DB::table('competition_participants')->where('participant_id',1)->value('first_name') !== 'Candidate') throw new RuntimeException('Student-linked name changed');
DB::table('competition_pageant_category_scores')->insert(['category_id'=>$categories[0]->id,'judge_id'=>$judge->id,'entry_id'=>1,'recorded_by'=>2,'score'=>10,'created_at'=>now(),'updated_at'=>now()]);
try { $controller->update($profileRequest(2,'Changed'),1); throw new RuntimeException('Profile changed after scoring began'); } catch (ValidationException $e) {}
echo "PASS production numbers shared across divisions, duplicates rejected within division, student name unchanged\n";