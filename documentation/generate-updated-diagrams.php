<?php
// Generates editable, uncompressed diagrams.net documents; does not access application data.
function makeDiagram(string $file, string $title, array $nodes, array $edges, int $width = 1800, int $height = 1200): void
{
    $esc = fn($s) => htmlspecialchars((string) $s, ENT_QUOTES | ENT_XML1, 'UTF-8');
    $xml = '<mxfile host="app.diagrams.net"><diagram name="'.$esc($title).'"><mxGraphModel grid="1" gridSize="10" page="1" pageWidth="'.$width.'" pageHeight="'.$height.'"><root><mxCell id="0"/><mxCell id="1" parent="0"/>';
    $styles = [
        'title'=>'text;html=1;fontSize=25;fontStyle=1;align=left;verticalAlign=middle;',
        'note'=>'rounded=1;whiteSpace=wrap;html=1;fillColor=#fff8e6;strokeColor=#d6b656;fontSize=13;align=left;spacing=10;',
        'group'=>'rounded=1;whiteSpace=wrap;html=1;fillColor=#f5f7fa;strokeColor=#cbd5e1;verticalAlign=top;align=left;spacing=12;fontSize=15;fontStyle=1;',
        'box'=>'rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;fontSize=14;spacing=8;',
        'green'=>'rounded=1;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;fontSize=14;spacing=8;',
        'purple'=>'rounded=1;whiteSpace=wrap;html=1;fillColor=#e1d5e7;strokeColor=#9673a6;fontSize=14;spacing=8;',
        'entity'=>'rounded=0;whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#6c8ebf;fontSize=13;align=left;spacing=8;',
        'actor'=>'shape=umlActor;verticalLabelPosition=bottom;verticalAlign=top;html=1;outlineConnect=0;fontSize=13;',
        'usecase'=>'ellipse;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;fontSize=13;',
        'decision'=>'rhombus;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;fontSize=13;',
        'terminal'=>'rounded=1;arcSize=50;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;fontSize=14;',
    ];
    foreach ($nodes as $id => [$label,$x,$y,$w,$h,$kind]) {
        $xml .= '<mxCell id="'.$esc($id).'" value="'.$esc(str_replace('\\n', '<br>', $label)).'" style="'.$styles[$kind].'" vertex="1" parent="1"><mxGeometry x="'.$x.'" y="'.$y.'" width="'.$w.'" height="'.$h.'" as="geometry"/></mxCell>';
    }
    foreach ($edges as $i => $edge) {
        [$from,$to,$label,$style] = array_pad($edge, 4, '');
        $xml .= '<mxCell id="e'.$i.'" value="'.$esc($label).'" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;jettySize=auto;strokeColor=#64748b;fontSize=12;labelBackgroundColor=#ffffff;'.($style ?: 'endArrow=block;endFill=1;').'" edge="1" parent="1" source="'.$esc($from).'" target="'.$esc($to).'"><mxGeometry relative="1" as="geometry"/></mxCell>';
    }
    $xml .= '</root></mxGraphModel></diagram></mxfile>';
    if (file_put_contents(__DIR__.DIRECTORY_SEPARATOR.$file, $xml) === false) throw new RuntimeException('Cannot write '.$file);
}

makeDiagram('updated-system-design.drawio', 'System design', [
 'title'=>['ADFC Event Tabulation — System Design',60,25,1200,45,'title'],
 'users'=>['USERS',50,100,1660,175,'group'], 'public'=>['Public visitor',90,155,240,65,'green'], 'admin'=>['Administrator',400,155,240,65,'green'], 'organizer'=>['Organizer',710,155,240,65,'green'], 'tab'=>['Tabulator',1020,155,240,65,'green'], 'judge'=>['Judge (direct login)',1330,155,240,65,'green'],
 'ui'=>['PRESENTATION',50,310,1660,145,'group'], 'publicui'=>['Public events and results',120,365,360,60,'box'], 'staffui'=>['Staff and administrator workspaces',650,365,400,60,'box'], 'login'=>['Login and sessions',1220,365,350,60,'box'],
 'app'=>['LARAVEL APPLICATION',50,495,1660,230,'group'], 'routes'=>['Web routes + middleware\nRole and assignment checks',120,560,320,85,'purple'], 'controllers'=>['Controllers + validation\nEvent, staff and publication',520,560,320,85,'purple'], 'domain'=>['Sports and pageant workflows\nCalculations and review',920,560,320,85,'purple'], 'output'=>['Published event output\nFinalized results + eligible awards',1320,560,320,85,'purple'],
 'data'=>['DATA AND FILES',50,765,1660,190,'group'], 'shared'=>['OneCampus shared records\nUsers, roles, students, enrollments',120,825,320,85,'box'], 'comp'=>['Competition records\nEntries, judges, results, awards',520,825,320,85,'box'], 'feature'=>['Sports and pageant tables\nAvailability depends on installed schema',920,825,320,85,'box'], 'files'=>['Participant and landing photos',1320,825,320,85,'box'],
 'note'=>['Judge is absent from the landing login chooser, but /login/judge remains. Schema and production readiness must be verified on the target server.',50,990,1660,65,'note'],
], [['public','publicui'],['admin','staffui'],['organizer','staffui'],['tab','staffui'],['judge','login'],['publicui','routes'],['staffui','routes'],['login','routes'],['routes','controllers'],['controllers','domain'],['domain','output'],['routes','shared'],['controllers','comp'],['domain','feature'],['output','files']],1800,1100);

makeDiagram('updated-use-case.drawio', 'Use cases', [
 'title'=>['ADFC Event Tabulation — Use Case Diagram',50,20,1200,45,'title'],
 'boundary'=>['EVENT TABULATION SYSTEM',300,95,1130,890,'group'],
 'visitor'=>['Public visitor',80,190,55,95,'actor'], 'admin'=>['Administrator',80,375,55,95,'actor'], 'org'=>['Organizer',80,565,55,95,'actor'], 'tab'=>['Tabulator',1510,375,55,95,'actor'], 'judge'=>['Judge',1510,665,55,95,'actor'],
 'browse'=>['Browse published events',360,150,250,65,'usecase'], 'view'=>['View public results and points',730,150,250,65,'usecase'], 'signin'=>['Sign in / change password',1100,150,250,65,'usecase'],
 'event'=>['Manage events and publication',360,300,250,65,'usecase'], 'people'=>['Manage participants, teams and entries',730,300,250,65,'usecase'], 'staff'=>['Manage staff and assignments',1100,300,250,65,'usecase'],
 'setup'=>['Manage permitted pageant setup',360,465,250,65,'usecase'], 'sports'=>['Manage assigned sports matches',730,465,250,65,'usecase'], 'score'=>['Record authorized pageant scores',1100,465,250,65,'usecase'],
 'result'=>['Review and confirm sports results',360,630,250,65,'usecase'], 'points'=>['Manage point rules and awards',730,630,250,65,'usecase'], 'workspace'=>['Open authorized workspace',1100,630,250,65,'usecase'],
 'note'=>['Connections show high-level participation, not unrestricted permissions. Publication is administrator-controlled; pageant and sports actions depend on role, assignment and installed schema. Judge login remains directly accessible but is hidden from the landing chooser.',320,810,1080,115,'note'],
], [['visitor','browse','','endArrow=none;'],['visitor','view','','endArrow=none;'],['admin','event','','endArrow=none;'],['admin','people','','endArrow=none;'],['admin','staff','','endArrow=none;'],['admin','result','','endArrow=none;'],['admin','points','','endArrow=none;'],['org','setup','','endArrow=none;'],['org','event','','endArrow=none;'],['tab','sports','','endArrow=none;'],['tab','score','','endArrow=none;'],['judge','workspace','','endArrow=none;'],['judge','signin','','endArrow=none;dashed=1;'],['workspace','signin','','endArrow=none;dashed=1;']],1650,1050);

makeDiagram('updated-entity-relationship.drawio', 'Conceptual ERD', [
 'title'=>['ADFC Event Tabulation — Conceptual Entity Relationship Diagram',40,15,1500,45,'title'],
 'g1'=>['SHARED IDENTITY AND STUDENTS',35,80,510,400,'group'], 'g2'=>['COMPETITION AND PARTICIPATION',590,80,550,400,'group'], 'g3'=>['SCORING AND RESULTS',1185,80,550,400,'group'], 'g4'=>['SPORTS AND PAGEANTS — SCHEMA DEPENDENT',35,525,1700,360,'group'],
 'users'=>['users\nPK user_id',65,140,195,65,'entity'], 'roles'=>['access_roles\nPK role_id',320,140,195,65,'entity'], 'ur'=>['user_access_roles\nFK user_id, role_id',190,260,200,70,'entity'], 'students'=>['students\nPK student_id',65,380,195,65,'entity'], 'enroll'=>['enrollments\nFK student_id',320,380,195,65,'entity'],
 'events'=>['competitions\nPK event_id',620,140,210,65,'entity'], 'entries'=>['competition_entries\nPK entry_id; FK event_id\nparticipant OR team',880,270,220,85,'entity'], 'participants'=>['competition_participants\nPK participant_id; FK student_id',620,270,210,85,'entity'], 'teams'=>['competition_teams\nPK team_id',620,390,210,65,'entity'], 'members'=>['competition_team_members\nFK team_id, participant_id',880,390,220,65,'entity'],
 'judges'=>['competition_judges\nPK assignment_id; FK event_id',1210,140,220,70,'entity'], 'criteria'=>['competition_criteria\nFK event_id',1470,140,220,70,'entity'], 'scores'=>['competition_scores\nFK entry, judge, criterion',1210,270,220,75,'entity'], 'results'=>['competition_results\nPK result_id; FK entry_id',1470,270,220,75,'entity'], 'awards'=>['competition_point_awards\nFK result_id; recipient',1470,390,220,65,'entity'],
 'matches'=>['sports_matches\nFK event_id; entries A and B',75,590,265,80,'entity'], 'configs'=>['sports_result_configs\nFK event_id',390,590,250,80,'entity'], 'placements'=>['sports_placement_matches\nFK event_id, match_id',690,590,265,80,'entity'], 'rounds'=>['competition_pageant_rounds\nFK event_id',1005,590,265,80,'entity'], 'roundcriteria'=>['competition_pageant_round_criteria\nFK round_id',1320,590,325,80,'entity'], 'roundscores'=>['competition_pageant_round_scores\nFK criterion, judge, entry',1320,740,325,80,'entity'],
 'note'=>['Conceptual overview: connectors describe associations, not verified database cardinalities. Additional pageant tables, point rules, assignments and photos are omitted. Verify the installed schema before implementation; migration files do not prove tables exist.',70,925,1650,80,'note'],
], [['users','ur','','endArrow=none;'],['roles','ur','','endArrow=none;'],['students','enroll','','endArrow=none;'],['students','participants','','endArrow=none;'],['events','entries','','endArrow=none;'],['participants','entries','','endArrow=none;'],['teams','entries','','endArrow=none;'],['teams','members','','endArrow=none;'],['participants','members','','endArrow=none;'],['events','judges','','endArrow=none;'],['events','criteria','','endArrow=none;'],['judges','scores','','endArrow=none;'],['criteria','scores','','endArrow=none;'],['entries','results','','endArrow=none;'],['results','awards','','endArrow=none;'],['matches','placements','','endArrow=none;'],['configs','placements','','endArrow=none;'],['rounds','roundcriteria','','endArrow=none;'],['roundcriteria','roundscores','','endArrow=none;']],1800,1060);

makeDiagram('updated-program-flowchart.drawio', 'Program flow', [
 'title'=>['ADFC Event Tabulation — Program Flowchart',50,20,1200,45,'title'], 'start'=>['Start',720,90,180,55,'terminal'], 'home'=>['Open landing page',700,185,220,60,'box'], 'choice'=>['Browse or sign in?',715,285,190,95,'decision'],
 'browse'=>['Browse published events',100,300,230,65,'box'], 'visible'=>['Show eligible details, finalized results and public points',100,435,230,95,'green'], 'endpublic'=>['End public visit',125,590,180,55,'terminal'],
 'login'=>['Enter credentials',700,430,220,60,'box'], 'valid'=>['Valid account and role?',715,530,190,95,'decision'], 'error'=>['Show login error',1040,545,200,60,'box'], 'password'=>['Password change required?',715,680,190,95,'decision'], 'change'=>['Change password',1040,695,200,60,'box'], 'role'=>['Open authorized workspace',700,835,220,65,'box'],
 'admin'=>['Administrator: manage events, entries, staff and publication',80,980,300,100,'purple'], 'organizer'=>['Organizer: permitted event and pageant setup',460,980,300,100,'purple'], 'tab'=>['Tabulator: assigned sports and permitted pageant scoring',840,980,300,100,'purple'], 'judge'=>['Judge: authorized workspace via direct login',1220,980,300,100,'purple'],
 'manual'=>['Manual sports: provisional result → finalize → optional award',80,1150,300,110,'box'], 'auto'=>['Configured sports: set format and rules → review → confirm results and awards',460,1150,300,110,'box'], 'pageant'=>['Pageant: configure, record permitted scores and review',840,1150,300,110,'box'], 'logout'=>['Sign out',1220,1175,300,60,'terminal'],
 'note'=>['Publication and finalization are separate. Sports automation and pageant features require their tables and authorization. Round robin requires all pairs to play; knockout placements are assigned explicitly.',80,1330,1440,80,'note'],
], [['start','home'],['home','choice'],['choice','browse','Browse'],['browse','visible'],['visible','endpublic'],['choice','login','Sign in'],['login','valid'],['valid','error','No'],['error','login','Retry'],['valid','password','Yes'],['password','change','Yes'],['change','login'],['password','role','No'],['role','admin'],['role','organizer'],['role','tab'],['role','judge'],['admin','manual'],['admin','auto'],['organizer','pageant'],['tab','pageant'],['judge','logout']],1650,1480);
echo "Generated four editable updated diagrams.\n";