<?php
// Illustrative data only. Scores, standings and totals are not calculated by the application.
return [
    'events' => [
        ['name'=>'Battle of the Bands', 'category'=>'Performing Arts', 'date'=>'Nov 18, 2026', 'venue'=>'ADFC Gymnasium', 'participants'=>12, 'status'=>'Ongoing'],
        ['name'=>'Mr. & Ms. ADFC', 'category'=>'Pageant', 'date'=>'Nov 20, 2026', 'venue'=>'ADFC Gymnasium', 'participants'=>16, 'status'=>'Upcoming'],
        ['name'=>'Dance Revolution', 'category'=>'Performing Arts', 'date'=>'Nov 21, 2026', 'venue'=>'College Auditorium', 'participants'=>8, 'status'=>'Upcoming'],
        ['name'=>'Quiz Bowl', 'category'=>'Academic', 'date'=>'Nov 12, 2026', 'venue'=>'AVR Hall', 'participants'=>20, 'status'=>'Completed'],
        ['name'=>'Vocal Solo', 'category'=>'Performing Arts', 'date'=>'Nov 19, 2026', 'venue'=>'College Auditorium', 'participants'=>10, 'status'=>'Ongoing'],
    ],
    'participants' => [
        ['name'=>'Alexandra Reyes','initials'=>'AR','team'=>'College of Business','event'=>'Battle of the Bands','score'=>'94.50','rank'=>1,'points'=>10],
        ['name'=>'Miguel Santos','initials'=>'MS','team'=>'College of Education','event'=>'Battle of the Bands','score'=>'91.75','rank'=>2,'points'=>7],
        ['name'=>'Sofia Dela Cruz','initials'=>'SC','team'=>'College of Computing','event'=>'Battle of the Bands','score'=>'89.25','rank'=>3,'points'=>5],
        ['name'=>'Daniel Flores','initials'=>'DF','team'=>'College of Hospitality','event'=>'Battle of the Bands','score'=>'86.50','rank'=>4,'points'=>3],
        ['name'=>'Isabella Garcia','initials'=>'IG','team'=>'College of Business','event'=>'Battle of the Bands','score'=>'84.00','rank'=>5,'points'=>1],
    ],
    'judges' => [
        ['name'=>'Dr. Maria Villanueva','role'=>'Head Judge','event'=>'Battle of the Bands','status'=>'Submitted'],
        ['name'=>'Prof. Rafael Mendoza','role'=>'Judge','event'=>'Battle of the Bands','status'=>'Submitted'],
        ['name'=>'Ms. Patricia Ramos','role'=>'Judge','event'=>'Battle of the Bands','status'=>'Pending'],
    ],
    'criteria' => [ ['name'=>'Musicality & Technique','weight'=>40], ['name'=>'Stage Presence','weight'=>25], ['name'=>'Creativity & Originality','weight'=>20], ['name'=>'Overall Impact','weight'=>15] ],
    'teams' => [ ['name'=>'College of Business','short'=>'CB','points'=>38,'wins'=>3], ['name'=>'College of Education','short'=>'CE','points'=>32,'wins'=>2], ['name'=>'College of Computing','short'=>'CC','points'=>27,'wins'=>2], ['name'=>'College of Hospitality','short'=>'CH','points'=>19,'wins'=>1] ],
];