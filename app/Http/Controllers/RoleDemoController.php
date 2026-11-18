<?php
namespace App\Http\Controllers;

class RoleDemoController
{
    public function show(string $role, string $section = 'dashboard')
    {
        if ($role === 'viewer') {
            // Only redirect to known public sections; never use the URL segment as a target.
            $anchors = [
                'events' => 'upcoming',
                'sports' => 'sports',
                'rankings' => 'rankings',
                'points' => 'points',
                'results' => 'results',
            ];

            return redirect('/'.(isset($anchors[$section]) ? '#'.$anchors[$section] : ''));
        }

        $roles = require resource_path('role-demo.php');
        abort_unless(isset($roles['navigation'][$role][$section]), 404);
        return view('demo.page', $roles + compact('role', 'section'));
    }
}