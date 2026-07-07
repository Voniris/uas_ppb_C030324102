<?php

use App\Http\Controllers\Web\AuthController;
use App\Http\Controllers\Web\ClientController;
use App\Http\Controllers\Web\PageController;
use App\Http\Controllers\Web\Admin\ClientController as AdminClientController;
use App\Http\Controllers\Web\Admin\RequestController as AdminRequestController;
use Illuminate\Support\Facades\Route;

// ==== Halaman Publik ====
Route::get('/', [PageController::class, 'landing'])->name('landing');

// ==== Auth ====
Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
    Route::post('/login', [AuthController::class, 'login'])->name('login.submit');
});

Route::post('/logout', [AuthController::class, 'logout'])->name('logout')->middleware('auth');

// ==== Area Client ====
Route::middleware(['auth', 'client'])->prefix('client')->name('client.')->group(function () {
    Route::get('/dashboard', [ClientController::class, 'dashboard'])->name('dashboard');
    Route::get('/request', [ClientController::class, 'showRequestForm'])->name('request.form');
    Route::post('/request', [ClientController::class, 'storeRequest'])->name('request.store');
    Route::get('/status', [ClientController::class, 'myStatus'])->name('status');
});

// ==== Area Admin ====
Route::middleware(['auth', 'admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/requests', [AdminRequestController::class, 'index'])->name('requests.index');
    Route::patch('/requests/{id}/status', [AdminRequestController::class, 'updateStatus'])->name('requests.updateStatus');
    Route::delete('/requests/{id}', [AdminRequestController::class, 'destroy'])->name('requests.destroy');

    Route::get('/clients', [AdminClientController::class, 'index'])->name('clients.index');
    Route::post('/clients', [AdminClientController::class, 'store'])->name('clients.store');
    Route::put('/clients/{id}', [AdminClientController::class, 'update'])->name('clients.update');
    Route::delete('/clients/{id}', [AdminClientController::class, 'destroy'])->name('clients.destroy');
});
