<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\DataController;
use App\Http\Controllers\Api\HealthController;

Route::get('/site-config', [DataController::class, 'siteConfig']);
Route::get('/cv', [DataController::class, 'cv']);
Route::get('/works', [DataController::class, 'works']);
Route::get('/blog', [DataController::class, 'blog']);
Route::get('/gallery', [DataController::class, 'gallery']);
Route::get('/labs', [DataController::class, 'labs']);
Route::get('/likes', [DataController::class, 'likes']);
Route::get('/talks', [DataController::class, 'talks']);
Route::get('/minor', [DataController::class, 'minor']);
Route::get('/academia', [DataController::class, 'academia']);
Route::get('/gifts', [DataController::class, 'gifts']);
Route::get('/hero', [DataController::class, 'hero']);
Route::get('/terminal', [DataController::class, 'terminal']);
Route::get('/os-config', [DataController::class, 'osConfig']);
Route::get('/process-config', [DataController::class, 'processConfig']);
Route::get('/nav', [DataController::class, 'nav']);

Route::get('/health', [HealthController::class, 'index']);
