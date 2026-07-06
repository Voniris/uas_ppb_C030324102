<?php

use App\Http\Controllers\DesignRequestController;

Route::get('/service-types', [DesignRequestController::class, 'getServiceTypes']);
Route::get('/design-requests', [DesignRequestController::class, 'index']);
Route::post('/design-requests', [DesignRequestController::class, 'store']);
