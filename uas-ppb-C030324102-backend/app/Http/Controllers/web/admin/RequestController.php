<?php

namespace App\Http\Controllers\Web\Admin;

use App\Http\Controllers\Controller;
use App\Models\DesignRequest;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class RequestController extends Controller
{
    public function index(Request $request)
    {
        $query = DesignRequest::with(['user', 'serviceType'])->latest();

        $status = $request->query('status', 'Semua');

        if ($status !== 'Semua') {
            $query->where('status', $status);
        }

        $requests = $query->get();

        $stats = [
            'total' => DesignRequest::count(),
            'pending' => DesignRequest::where('status', 'Pending')->count(),
            'diproses' => DesignRequest::whereIn('status', ['In Review', 'In Progress'])->count(),
            'selesai' => DesignRequest::where('status', 'Completed')->count(),
        ];

        return view('admin.requests.index', compact('requests', 'status', 'stats'));
    }

    public function updateStatus(Request $request, $id)
    {
        $designRequest = DesignRequest::findOrFail($id);

        $validated = $request->validate([
            'status' => ['required', Rule::in(['Pending', 'In Review', 'In Progress', 'Completed'])],
        ]);

        $designRequest->update($validated);

        return back()->with('success', 'Status pengerjaan berhasil diperbarui.');
    }

    public function destroy($id)
    {
        DesignRequest::findOrFail($id)->delete();

        return back()->with('success', 'Request desain berhasil dihapus.');
    }
}
