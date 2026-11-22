<?php

require dirname(__DIR__).'/vendor/autoload.php';

use App\Support\PageantTopSix;

$candidates = [];
for ($i=1; $i<=7; $i++) $candidates[] = ['id'=>$i, 'score'=>101-$i, 'tie_breaks'=>[]];
$selected = PageantTopSix::select($candidates, 7);
if ($selected['score_based'] !== [1,2,3,4,5] || $selected['peoples_choice'] !== 7) throw new RuntimeException('Incorrect selection');
foreach ([1,99] as $invalid) {
    try { PageantTopSix::select($candidates, $invalid); throw new RuntimeException('Invalid People’s Choice accepted'); } catch (InvalidArgumentException $e) {}
}
$tied = $candidates; $tied[5]['score'] = $tied[4]['score'];
try { PageantTopSix::select($tied,7); throw new RuntimeException('Tied cutoff accepted'); } catch (InvalidArgumentException $e) {}
try { PageantTopSix::select(array_slice($candidates,0,5),5); throw new RuntimeException('Fewer than six accepted'); } catch (InvalidArgumentException $e) {}
echo "PASS five score-based candidates, eligible People's Choice, tied cutoff and insufficient candidates\n";