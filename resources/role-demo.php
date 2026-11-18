<?php
// Entirely fictional data, used only by the isolated role previews.
return [
    'labels' => ['organizer'=>'Event Organizer','judge'=>'Judge','tabulator'=>'Tabulator','viewer'=>'Viewer'],
    'navigation' => [
        'organizer'=>['dashboard'=>['Dashboard','layout-dashboard'],'events'=>['My Events','calendar-days'],'participants'=>['Participants','users-round'],'teams'=>['Teams','users'],'judges'=>['Judges','gavel'],'criteria'=>['Judging Criteria','list-checks'],'progress'=>['Event Progress','activity'],'results'=>['Results','award'],'profile'=>['Profile','user-round']],
        'judge'=>['dashboard'=>['Dashboard','layout-dashboard'],'events'=>['Assigned Events','calendar-days'],'scoring'=>['Score Participants','clipboard-pen'],'submitted'=>['Submitted Scores','circle-check'],'history'=>['Scoring History','history'],'profile'=>['Profile','user-round']],
        'tabulator'=>['dashboard'=>['Dashboard','layout-dashboard'],'events'=>['Active Competitions','calendar-days'],'match'=>['Competition examples','trophy'],'monitoring'=>['Score Monitoring','activity'],'summary'=>['Score Summary','table-2'],'rankings'=>['Ranking System','trophy'],'points'=>['Point System','badge-plus'],'teams'=>['Team Standings','users'],'results'=>['Competition Results','award'],'profile'=>['Profile','user-round']],
        'viewer'=>['dashboard'=>['Dashboard','layout-dashboard'],'events'=>['Events','calendar-days'],'sports'=>['Sports Scoreboards','monitor'],'rankings'=>['Rankings','trophy'],'points'=>['Point Standings','chart-no-axes-combined'],'results'=>['Competition Results','award']],
    ],
    'events'=>[
        ['name'=>'ADFC Talent Showcase','category'=>'Performing Arts','date'=>'Nov 18, 2026','venue'=>'College Auditorium','participants'=>5,'status'=>'Completed'],
        ['name'=>'Intercollege Quiz Bowl','category'=>'Academic','date'=>'Nov 25, 2026','venue'=>'AVR Hall','participants'=>12,'status'=>'Ongoing'],
        ['name'=>'Dance Revolution','category'=>'Performing Arts','date'=>'Dec 2, 2026','venue'=>'ADFC Gymnasium','participants'=>8,'status'=>'Upcoming'],
    ],
    'participants'=>[
        ['name'=>'Alexandra Reyes','initials'=>'AR','team'=>'College of Business','number'=>'01','scores'=>[94,95,94.5],'score'=>94.50,'points'=>10],
        ['name'=>'Miguel Santos','initials'=>'MS','team'=>'College of Education','number'=>'02','scores'=>[91,92,92.25],'score'=>91.75,'points'=>7],
        ['name'=>'Sofia Dela Cruz','initials'=>'SC','team'=>'College of Computing','number'=>'03','scores'=>[89,89.5,89.25],'score'=>89.25,'points'=>5],
        ['name'=>'Daniel Flores','initials'=>'DF','team'=>'College of Hospitality','number'=>'04','scores'=>[86,87,86.5],'score'=>86.50,'points'=>3],
        ['name'=>'Isabella Garcia','initials'=>'IG','team'=>'College of Business','number'=>'05','scores'=>[84,84.5,83.5],'score'=>84.00,'points'=>1],
    ],
    'judges'=>[['name'=>'Dr. Maria Villanueva','status'=>'Submitted'],['name'=>'Prof. Rafael Mendoza','status'=>'Submitted'],['name'=>'Ms. Patricia Ramos','status'=>'Submitted']],
    'criteria'=>[['name'=>'Stage Presence','weight'=>30],['name'=>'Confidence','weight'=>25],['name'=>'Talent','weight'=>25],['name'=>'Audience Impact','weight'=>20]],
    // Team totals are the sum of the listed placements in the Talent Showcase only.
    'teams'=>[['name'=>'College of Business','points'=>11,'entries'=>2],['name'=>'College of Education','points'=>7,'entries'=>1],['name'=>'College of Computing','points'=>5,'entries'=>1],['name'=>'College of Hospitality','points'=>3,'entries'=>1]],
];