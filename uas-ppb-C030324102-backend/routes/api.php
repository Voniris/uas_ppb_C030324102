<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\DesignRequestController;
use App\Http\Controllers\UserController;
use Illuminate\Support\Facades\Route;

// ==== Auth (publik) ====
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);

    Route::get('/service-types', [DesignRequestController::class, 'getServiceTypes']);

    // ==== Client ====
    Route::get('/my-design-requests', [DesignRequestController::class, 'myRequests']);
    Route::post('/design-requests', [DesignRequestController::class, 'store']);

    // ==== Admin only ====
    Route::middleware('admin')->group(function () {
        Route::get('/design-requests', [DesignRequestController::class, 'index']);
        Route::patch('/design-requests/{id}/status', [DesignRequestController::class, 'updateStatus']);
        Route::delete('/design-requests/{id}', [DesignRequestController::class, 'destroy']);

        Route::get('/clients', [UserController::class, 'index']);
        Route::post('/clients', [UserController::class, 'store']);
        Route::put('/clients/{id}', [UserController::class, 'update']);
        Route::delete('/clients/{id}', [UserController::class, 'destroy']);
    });
});
