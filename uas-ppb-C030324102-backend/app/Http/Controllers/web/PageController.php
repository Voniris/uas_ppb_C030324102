<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\ServiceType;

class PageController extends Controller
{
    public function landing()
    {
        $services = ServiceType::all();

        return view('landing', compact('services'));
    }
}
