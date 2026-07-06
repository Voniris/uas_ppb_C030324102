<?php

namespace App\Http\Controllers;

use App\Models\DesignRequest;
use App\Models\ServiceType;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class DesignRequestController extends Controller
{
    /**
     * Admin: daftar SEMUA request desain dari semua client.
     */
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

    /**
     * Client: daftar status pengerjaan milik akun yang sedang login.
     * Dipakai untuk mengisi bagian "Status Pengerjaan" di halaman Profile.
     */
    public function myRequests(Request $request)
    {
        try {
            $requests = DesignRequest::with('serviceType')
                ->where('user_id', $request->user()->id)
                ->latest()
                ->get();

            return response()->json([
                'success' => true,
                'message' => 'Daftar status pengerjaan kamu berhasil diambil.',
                'data' => $requests
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil data: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Client: kirim request desain baru. user_id diambil dari akun yang
     * sedang login (bukan dari input), supaya client tidak bisa membuat
     * request atas nama client lain.
     */
    public function store(Request $request)
    {
        try {
            $validated = $request->validate([
                'service_type_id'     => 'required|exists:service_types,id',
                'project_description' => 'required|string',
                'target_audience'     => 'nullable|string',
                'desired_features'    => 'nullable|string',
            ]);

            $validated['user_id'] = $request->user()->id;
            $validated['status'] = 'Pending';

            $designRequest = DesignRequest::create($validated);

            return response()->json([
                'success' => true,
                'message' => 'Berhasil! Request desain website kamu sudah disimpan ke database.',
                'data' => $designRequest
            ], 201);

        } catch (ValidationException $e) {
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

    /**
     * Admin: ubah status pengerjaan (Pending / In Review / In Progress / Completed).
     */
    public function updateStatus(Request $request, $id)
    {
        try {
            $designRequest = DesignRequest::findOrFail($id);

            $validated = $request->validate([
                'status' => ['required', Rule::in(['Pending', 'In Review', 'In Progress', 'Completed'])],
            ]);

            $designRequest->update($validated);

            return response()->json([
                'success' => true,
                'message' => 'Status pengerjaan berhasil diperbarui.',
                'data' => $designRequest->fresh(['user', 'serviceType']),
            ], 200);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data yang dikirim tidak valid.',
                'errors' => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal memperbarui status: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Admin: hapus request desain.
     */
    public function destroy($id)
    {
        try {
            $designRequest = DesignRequest::findOrFail($id);
            $designRequest->delete();

            return response()->json([
                'success' => true,
                'message' => 'Request desain berhasil dihapus.',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal menghapus request: ' . $e->getMessage()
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
