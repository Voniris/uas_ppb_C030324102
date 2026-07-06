<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;

class UserController extends Controller
{
    /**
     * Daftar semua client (khusus admin).
     */
    public function index()
    {
        try {
            $clients = User::where('role', 'client')->latest()->get();

            return response()->json([
                'success' => true,
                'message' => 'Daftar client berhasil diambil.',
                'data' => $clients,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal mengambil data client: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Tambah client baru (khusus admin).
     */
    public function store(Request $request)
    {
        try {
            $validated = $request->validate([
                'first_name'   => 'required|string|max:255',
                'last_name'    => 'nullable|string|max:255',
                'company_name' => 'nullable|string|max:255',
                'email'        => 'required|email|unique:users,email',
                'password'     => 'required|string|min:6',
            ]);

            $validated['password'] = Hash::make($validated['password']);
            $validated['role'] = 'client';

            $client = User::create($validated);

            return response()->json([
                'success' => true,
                'message' => 'Client baru berhasil ditambahkan.',
                'data' => $client,
            ], 201);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data yang dikirim tidak valid.',
                'errors'  => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal menambahkan client: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Update data client (khusus admin).
     */
    public function update(Request $request, $id)
    {
        try {
            $client = User::where('role', 'client')->findOrFail($id);

            $validated = $request->validate([
                'first_name'   => 'sometimes|required|string|max:255',
                'last_name'    => 'nullable|string|max:255',
                'company_name' => 'nullable|string|max:255',
                'email'        => ['sometimes', 'required', 'email', Rule::unique('users', 'email')->ignore($client->id)],
                'password'     => 'nullable|string|min:6',
            ]);

            if (! empty($validated['password'])) {
                $validated['password'] = Hash::make($validated['password']);
            } else {
                unset($validated['password']);
            }

            $client->update($validated);

            return response()->json([
                'success' => true,
                'message' => 'Data client berhasil diperbarui.',
                'data' => $client->fresh(),
            ], 200);
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'message' => 'Data yang dikirim tidak valid.',
                'errors'  => $e->errors(),
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal memperbarui data client: ' . $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Hapus client (khusus admin).
     */
    public function destroy($id)
    {
        try {
            $client = User::where('role', 'client')->findOrFail($id);
            $client->delete();

            return response()->json([
                'success' => true,
                'message' => 'Client berhasil dihapus.',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Gagal menghapus client: ' . $e->getMessage(),
            ], 500);
        }
    }
}
