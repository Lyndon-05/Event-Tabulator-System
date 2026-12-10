<?php

require __DIR__.'/pageant-panel.php';

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

if (App\Support\PageantSheetTheme::forEvents([1])->isNotEmpty() || App\Support\PageantSheetTheme::safe('invalid') !== 'classic') throw new RuntimeException('Missing storage fallback failed');
(require dirname(__DIR__).'/database/migrations/2026_11_20_000001_create_competition_pageant_sheet_themes.php')->up();
$controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'midnight']), 1);
if (App\Support\PageantSheetTheme::forEvents([1])->get(1) !== 'midnight' || App\Support\PageantSheetTheme::forEvents([2])->isNotEmpty()) throw new RuntimeException('Theme not scoped to event');
$controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'rose']), 1);
if (DB::table('competition_pageant_sheet_themes')->where('event_id',1)->value('theme') !== 'rose') throw new RuntimeException('Theme not updated');
try { $controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'invalid']), 1); throw new RuntimeException('Invalid theme accepted'); } catch (ValidationException $e) {}
try { $controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'classic']), 99999); throw new RuntimeException('Unknown event accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
$route = app('router')->getRoutes()->getByName('admin.pageant.sheet-theme.update');
if (!$route || !in_array(App\Http\Middleware\Administrator::class, $route->gatherMiddleware(), true)) throw new RuntimeException('Theme route lacks administrator middleware');
echo "PASS per-event score-sheet themes, validation, default and administrator route\n";
(require dirname(__DIR__).'/database/migrations/2026_11_20_000002_add_pageant_sheet_background_image.php')->up();
$background = new App\Http\Controllers\PageantSheetBackgroundController();
try { $controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'custom']), 1); throw new RuntimeException('Missing image accepted'); } catch (ValidationException $e) {}
$file = tempnam(sys_get_temp_dir(), 'bg');
file_put_contents($file, base64_decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/aXcAAAAASUVORK5CYII='));
$upload = new Illuminate\Http\UploadedFile($file, 'background.png', 'image/png', null, true);
$request = Request::create('/', 'POST', [], [], ['background'=>$upload]);
$background->store($request, 1);
$filename = DB::table('competition_pageant_sheet_themes')->where('event_id',1)->value('image_filename');
if (!$filename || !App\Http\Controllers\PageantSheetBackgroundController::disk()->exists($filename) || App\Support\PageantSheetTheme::forEvents([1])->get(1) !== 'custom') throw new RuntimeException('Custom background upload failed');
$userRequest = Request::create('/'); $userRequest->attributes->set('staffUser',(object)['role'=>'Tabulator','user_id'=>1]);
DB::table('competition_pageant_panel_judges')->where('id',$judge->id)->update(['deleted_at'=>null,'active_user_id'=>1]);
$response = $background->show($userRequest, $judge->id);
if (!str_contains($response->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Background cache policy missing');
$adminResponse = $background->showForAdmin(1);
if (!str_contains($adminResponse->headers->get('Cache-Control'), 'no-store')) throw new RuntimeException('Administrator background cache policy missing');
$adminRoute = app('router')->getRoutes()->getByName('admin.pageant.sheet-background.show');
if (!$adminRoute || !in_array(App\Http\Middleware\Administrator::class, $adminRoute->gatherMiddleware(), true)) throw new RuntimeException('Printable background route lacks administrator middleware');
try { $background->showForAdmin(99999); throw new RuntimeException('Other event background accepted'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
$otherRequest = Request::create('/'); $otherRequest->attributes->set('staffUser',(object)['role'=>'Tabulator','user_id'=>999]);
try { $background->show($otherRequest, $judge->id); throw new RuntimeException('Unassigned tabulator received background'); } catch (Symfony\Component\HttpKernel\Exception\NotFoundHttpException $e) {}
$controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'classic']), 1);
$controller->updateTheme(Request::create('/', 'PUT', ['theme'=>'custom']), 1);
if (DB::table('competition_pageant_sheet_themes')->where('event_id',1)->value('theme') !== 'custom') throw new RuntimeException('Saved custom image could not be reselected');
App\Http\Controllers\PageantSheetBackgroundController::disk()->delete($filename);
@unlink($file);
echo "PASS private custom background upload, assignment access and reselection\n";