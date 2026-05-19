<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Inertia\Inertia;

class DashboardController extends Controller
{
    //index method
    public function index(){
        return Inertia::render('Dashboard');
    }
}
