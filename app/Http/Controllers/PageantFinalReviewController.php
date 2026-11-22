<?php

namespace App\Http\Controllers;

use App\Support\PageantFinalReview;

class PageantFinalReviewController
{
    public function show(int $event)
    {
        return response()->view('admin.pageant-final-review', PageantFinalReview::calculate($event))->header('Cache-Control','no-store, private');
    }
}