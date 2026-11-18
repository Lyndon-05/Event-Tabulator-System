<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class OrganizerEventController
{
    public function store(Request $request, AdminController $controller)
    {
        return $controller->store($request, 'events');
    }

    public function update(Request $request, int $id, AdminController $controller)
    {
        return $controller->update($request, 'events', $id);
    }
}