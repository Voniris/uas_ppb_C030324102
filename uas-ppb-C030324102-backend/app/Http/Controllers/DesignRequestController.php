<?php

namespace App\Http\Controllers;

use App\Models\DesignRequest;
use App\Models\ServiceType;
use Illuminate\Http\Request;

class DesignRequestController extends Controller
{
    public function index()
    {
        try {
            $requests = DesignRequest::with(['user', 'serviceType'])->latest()->get();

            return response()->json([
                'success' => true,
                'message' => 'Daftar riwayat request desain web berhasil diambil.',
                'data' => $requests
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil data: ' . $e->getMessage()
            ], 500);
        }
    }

    public function store(Request $request)
    {
        try {
            $validated = $request->validate([
                'user_id'             => 'required|exists:users,id',
                'service_type_id'     => 'required|exists:service_types,id',
                'project_description' => 'required|string',
                'target_audience'     => 'nullable|string',
                'desired_features'    => 'nullable|string',
            ]);
            $validated['status'] = 'Pending';

            $designRequest = DesignRequest::create($validated);

            return response()->json([
                'success' => true,
                'message' => 'Berhasil! Request desain website kamu sudah disimpan ke database.',
                'data' => $designRequest
            ], 201);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data yang dikirim tidak valid.',
                'errors'  => $e->errors()
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal menyimpan data ke server: ' . $e->getMessage()
            ], 500);
        }
    }

    public function getServiceTypes()
    {
        try {
            $types = ServiceType::all();

            return response()->json([
                'success' => true,
                'message' => 'Daftar jenis layanan web berhasil diambil.',
                'data' => $types
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil daftar layanan: ' . $e->getMessage()
            ], 500);
        }
    }
}