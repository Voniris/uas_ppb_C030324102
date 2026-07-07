<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\DesignRequest;
use App\Models\ServiceType;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ClientController extends Controller
{
    public function dashboard()
    {
        $services = ServiceType::all();

        $recentRequests = DesignRequest::where('user_id', Auth::id())
            ->latest()
            ->take(3)
            ->get();

        return view('client.dashboard', compact('services', 'recentRequests'));
    }

    public function showRequestForm()
    {
        $services = ServiceType::all();

        return view('client.request-form', compact('services'));
    }

    /**
     * user_id diambil dari sesi login, bukan dari input form,
     * supaya client tidak bisa membuat request atas nama client lain.
     */
    public function storeRequest(Request $request)
    {
        $validated = $request->validate([
            'service_type_id'      => 'required|exists:service_types,id',
            'project_description'  => 'required|string',
            'target_audience'      => 'nullable|string',
            'desired_features'     => 'nullable|string',
        ]);

        $validated['user_id'] = Auth::id();
        $validated['status'] = 'Pending';

        DesignRequest::create($validated);

        return redirect()->route('client.status')->with('success', 'Request desain website berhasil dikirim!');
    }

    public function myStatus()
    {
        $requests = DesignRequest::with('serviceType')
            ->where('user_id', Auth::id())
            ->latest()
            ->get();

        return view('client.status', compact('requests'));
    }
}
