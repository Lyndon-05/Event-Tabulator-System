<?php
// Generate editable draw.io diagrams without changing application or database data.
function diagram(string $filename, array $nodes, array $edges): void {
    $esc = fn($s) => htmlspecialchars((string) $s, ENT_QUOTES | ENT_XML1, 'UTF-8');
    $xml = '<mxfile host="app.diagrams.net"><diagram name="Page-1"><mxGraphModel dx="1400" dy="900" grid="1" gridSize="10" page="1" pageWidth="1654" pageHeight="1169"><root><mxCell id="0"/><mxCell id="1" parent="0"/>';
    foreach ($nodes as $id => $n) {
        [$label, $x, $y, $w, $h, $kind] = $n;
        $style = match ($kind) {
            'actor' => 'shape=umlActor;verticalLabelPosition=bottom;verticalAlign=top;html=1;outlineConnect=0;',
            'decision' => 'rhombus;whiteSpace=wrap;html=1;fillColor=#fff2cc;strokeColor=#d6b656;',
            'terminal' => 'rounded=1;arcSize=50;whiteSpace=wrap;html=1;fillColor=#d5e8d4;strokeColor=#82b366;',
            'entity' => 'rounded=0;whiteSpace=wrap;html=1;align=left;spacing=8;fillColor=#dae8fc;strokeColor=#6c8ebf;',
            'usecase' => 'ellipse;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;',
            default => 'rounded=1;whiteSpace=wrap;html=1;fillColor=#dae8fc;strokeColor=#6c8ebf;',
        };
        $xml .= '<mxCell id="'.$esc($id).'" value="'.$esc($label).'" style="'.$style.'" vertex="1" parent="1"><mxGeometry x="'.$x.'" y="'.$y.'" width="'.$w.'" height="'.$h.'" as="geometry"/></mxCell>';
    }
    foreach ($edges as $i => $e) {
        [$from, $to, $label] = array_pad($e, 3, '');
        $xml .= '<mxCell id="edge'.$i.'" value="'.$esc($label).'" style="edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;endArrow=block;" edge="1" parent="1" source="'.$esc($from).'" target="'.$esc($to).'"><mxGeometry relative="1" as="geometry"/></mxCell>';
    }
    $xml .= '</root></mxGraphModel></diagram></mxfile>';
    file_put_contents(__DIR__.DIRECTORY_SEPARATOR.$filename, $xml);
}

diagram('use-case.drawio', [
 'admin'=>['Administrator',30,50,40,80,'actor'], 'org'=>['Organizer',30,290,40,80,'actor'], 'tab'=>['Tabulator',30,500,40,80,'actor'], 'judge'=>['Judge',30,700,40,80,'actor'], 'viewer'=>['Public viewer',30,890,40,80,'actor'],
 'login'=>['Sign in',220,20,210,55,'usecase'], 'accounts'=>['Manage staff accounts and applications',220,100,210,65,'usecase'], 'events'=>['Create and edit events',220,190,210,55,'usecase'], 'publication'=>['Publish or withdraw events',220,270,210,55,'usecase'], 'participants'=>['Manage participants, teams and entries',220,350,210,65,'usecase'], 'criteria'=>['Manage criteria and judge assignments',220,440,210,65,'usecase'], 'assign'=>['Assign tabulators to events',550,20,210,55,'usecase'], 'sports'=>['Manage authorized sports matches',550,110,210,55,'usecase'], 'rules'=>['Record point rules',550,200,210,55,'usecase'], 'results'=>['Enter and finalize results',550,290,210,55,'usecase'], 'awards'=>['Record point awards',550,380,210,55,'usecase'], 'apply'=>['Submit staff application',550,490,210,55,'usecase'], 'workspace'=>['Access role workspace',550,590,210,55,'usecase'], 'browse'=>['Browse published event information',550,850,210,65,'usecase'],
], [
 ...array_map(fn($v)=>['admin',$v],['login','accounts','events','publication','participants','criteria','assign','sports','rules','results','awards']),
 ...array_map(fn($v)=>['org',$v],['login','apply','events','workspace']), ...array_map(fn($v)=>['tab',$v],['login','apply','workspace','sports']), ...array_map(fn($v)=>['judge',$v],['login','apply','workspace']), ['viewer','browse']
]);

diagram('entity-relationship.drawio', [
 'users'=>["users\nPK user_id\nusername, full_name, status",30,20,220,85,'entity'], 'roles'=>["access_roles\nPK role_id\nrole_name, is_active",300,20,220,85,'entity'], 'userroles'=>["user_access_roles\nFK user_id, role_id\nmodule_code",565,20,220,85,'entity'],
 'students'=>["students\nPK student_id\nstudent_number",30,170,220,85,'entity'], 'enrollments'=>["enrollments\nPK enrollment_id\nFK student_id\nenrollment_status",300,170,220,95,'entity'], 'participants'=>["competition_participants\nPK participant_id\nFK student_id (nullable)\nfirst_name, last_name",565,170,220,100,'entity'],
 'events'=>["competitions\nPK event_id\nFK created_by\nevent_name, status, is_published",850,20,240,100,'entity'], 'teams'=>["competition_teams\nPK team_id\nteam_name",30,340,220,85,'entity'], 'members'=>["competition_team_members\nPK team_member_id\nFK team_id, participant_id",300,340,220,95,'entity'], 'entries'=>["competition_entries\nPK entry_id\nFK event_id\nFK participant_id / team_id",565,340,220,100,'entity'],
 'judges'=>["competition_judges\nPK assignment_id\nFK event_id, judge_user_id",850,170,240,95,'entity'], 'criteria'=>["competition_criteria\nPK criterion_id\nFK event_id\nweight_percentage, maximum_score",1140,170,260,100,'entity'], 'scores'=>["competition_scores\nPK score_id\nFK entry_id, assignment_id, criterion_id\nscore_value, status",850,340,240,105,'entity'],
 'results'=>["competition_results\nPK result_id\nFK entry_id\ntotal_score, rank_position, status",565,520,220,100,'entity'], 'awards'=>["competition_point_awards\nPK point_award_id\nFK result_id, participant_id, team_id\npoints_awarded",850,520,240,100,'entity'], 'rules'=>["competition_point_rules\nPK point_rule_id\nFK event_id\nrank_position, points_value",1140,340,260,100,'entity'], 'assign'=>["competition_tabulator_assignments\nFK event_id, user_id\nPK (event_id, user_id)",1140,20,260,85,'entity'], 'matches'=>["sports_matches\nPK match_id\nFK event_id, entry_a_id, entry_b_id\nscore_a, score_b, status",300,520,220,105,'entity'],
], [
 ['users','userroles','1 : many'],['roles','userroles','1 : many'],['students','enrollments','1 : many'],['students','participants','0..1 : 0..1'],['users','events','creates'],['teams','members','1 : many'],['participants','members','1 : many'],['participants','entries','0..1 : many'],['teams','entries','0..1 : many'],['events','entries','1 : many'],['events','judges','1 : many'],['users','judges','1 : many'],['events','criteria','1 : many'],['entries','scores','1 : many'],['judges','scores','1 : many'],['criteria','scores','1 : many'],['entries','results','1 : 0..1'],['results','awards','1 : 0..1'],['events','rules','1 : many'],['events','assign','1 : many'],['users','assign','1 : many'],['events','matches','1 : many'],['entries','matches','entry A / B']
]);

diagram('system-flowchart.drawio', [
 'start'=>['Start',600,20,150,50,'terminal'], 'open'=>['Open system',600,100,150,55,'process'], 'type'=>['Public or staff?',590,190,170,90,'decision'], 'browse'=>['Browse published events',270,210,200,55,'process'], 'login'=>['Sign in',600,330,150,55,'process'], 'valid'=>['Credentials and role valid?',590,420,170,100,'decision'], 'error'=>['Display error',300,440,180,55,'process'], 'role'=>['Role?',590,570,170,90,'decision'], 'admin'=>['Manage event and staff data; enter and finalize results; optionally award points and publish',50,730,260,105,'process'], 'organizer'=>['Authorized organizer functions',350,730,220,70,'process'], 'tab'=>['Authorized sports matches',640,730,220,70,'process'], 'judge'=>['Judge workspace',940,730,200,70,'process'], 'logout'=>['Sign out',590,930,170,55,'process'], 'end'=>['End',600,1030,150,50,'terminal'],
], [['start','open'],['open','type'],['type','browse','Public'],['browse','end'],['type','login','Staff'],['login','valid'],['valid','error','No'],['error','login'],['valid','role','Yes'],['role','admin','Administrator'],['role','organizer','Organizer'],['role','tab','Tabulator'],['role','judge','Judge'],['admin','logout'],['organizer','logout'],['tab','logout'],['judge','logout'],['logout','end']]);

diagram('program-flowchart.drawio', [
 'start'=>['Start',550,20,160,50,'terminal'], 'open'=>['Administrator opens Rankings',520,100,220,55,'process'], 'entry'=>['Select registered entry and enter official score and placement',500,190,260,75,'process'], 'valid'=>['Valid and no existing result?',540,300,180,100,'decision'], 'error'=>['Show validation error',220,320,210,55,'process'], 'save'=>['Save provisional result',520,440,220,55,'process'], 'review'=>['Review result',520,530,220,55,'process'], 'confirm'=>['Confirm finalization?',540,620,180,90,'decision'], 'keep'=>['Keep provisional',220,635,210,55,'process'], 'final'=>['Mark result finalized',520,750,220,55,'process'], 'award'=>['Award approved points?',540,840,180,90,'decision'], 'points'=>['Enter approved point amount',850,850,230,55,'process'], 'check'=>['Valid and not already awarded?',850,950,230,90,'decision'], 'awarderror'=>['Show validation error',1140,970,200,55,'process'], 'saveaward'=>['Save point award',850,1090,230,55,'process'], 'end'=>['End',540,1100,180,50,'terminal'],
], [['start','open'],['open','entry'],['entry','valid'],['valid','error','No'],['error','entry'],['valid','save','Yes'],['save','review'],['review','confirm'],['confirm','keep','No'],['keep','end'],['confirm','final','Yes'],['final','award'],['award','end','No'],['award','points','Yes'],['points','check'],['check','awarderror','No'],['awarderror','points'],['check','saveaward','Yes'],['saveaward','end']]);

echo "Generated four editable draw.io files.\n";