<?php

require dirname(__DIR__).'/vendor/autoload.php';

use App\Support\PageantPortionRanking;

$result = PageantPortionRanking::calculate([[1,2,3],[2,1,3],[1,3,2]]);
if (array_column($result['rows'], 'id') !== [1,2,3] || $result['rows'][0]['places'] !== [2,1,0] || $result['ties']) throw new RuntimeException('Placement counts were not compared correctly.');
$result = PageantPortionRanking::calculate([[1,2,3],[2,1,3]]);
if ($result['ties'] !== [[1,2]]) throw new RuntimeException('Equal placement counts must remain unresolved.');
if (PageantPortionRanking::resolveOverall($result, [2,1,3], 'Panel decision') !== [2,1,3]) throw new RuntimeException('Overall tie order rejected.');
try { PageantPortionRanking::resolveOverall($result, [2,1,3], ''); throw new RuntimeException('Missing overall reason accepted.'); } catch (InvalidArgumentException $e) {}
try { PageantPortionRanking::resolveOverall($result, [3,2,1], 'Panel decision'); throw new RuntimeException('Unequal placement counts reordered.'); } catch (InvalidArgumentException $e) {}
try { PageantPortionRanking::calculate([[1,2],[1,1]]); throw new RuntimeException('Invalid roster accepted.'); } catch (InvalidArgumentException $e) {}
if (PageantPortionRanking::resolvePortion([['id'=>1,'score'=>90],['id'=>2,'score'=>90],['id'=>3,'score'=>80]], [2,1,3], 'Judges decision') !== [2,1,3]) throw new RuntimeException('Tie order rejected.');
try { PageantPortionRanking::resolvePortion([['id'=>1,'score'=>90],['id'=>2,'score'=>90]], [1,2], ''); throw new RuntimeException('Missing tie reason accepted.'); } catch (InvalidArgumentException $e) {}
try { PageantPortionRanking::resolvePortion([['id'=>1,'score'=>90],['id'=>2,'score'=>80]], [2,1], 'Reason'); throw new RuntimeException('Unequal scores reordered.'); } catch (InvalidArgumentException $e) {}
echo "PASS portion placement counts, unresolved ties and roster validation\n";