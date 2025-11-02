<?php

use App\Http\Controllers\MasterController;
use App\Http\Controllers\HealthController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

Route::apiResource('masters', MasterController::class);

Route::get('/health', [HealthController::class, 'check']);
