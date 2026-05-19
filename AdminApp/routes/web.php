<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\BrandController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\SliderController;
use App\Http\Controllers\SSLCommerzCredentialController;
use Illuminate\Support\Facades\Route;
//use Inertia\Inertia;
//use Inertia\Inertia;


//Login Page
Route::get('/login', [AuthController::class, 'loginPage'])->name('login.page');
Route::post('/login', [AuthController::class, 'login'])->name('login.post');

Route::redirect('/', '/dashboard')->name('home');
Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard.page');
Route::resource('/settings', SSLCommerzCredentialController::class);
Route::resource('/brands', BrandController::class);
Route::resource('/categories', CategoryController::class);
Route::resource('/sliders', SliderController::class);
Route::resource('/products', ProductController::class);
