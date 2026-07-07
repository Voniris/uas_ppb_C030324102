@extends('layouts.app')

@section('title', 'Dashboard - WebCraft Studio')

@section('content')
<div class="max-w-6xl mx-auto px-6 py-12">
    <div class="bg-gradient-to-br from-primary to-primary-deep text-white rounded-3xl p-10 mb-10">
        <h1 class="text-3xl font-bold mb-2">Halo, {{ auth()->user()->first_name }}! 👋</h1>
        <p class="text-white/70 mb-6">Selamat datang kembali di WebCraft Studio. Mau bikin website apa hari ini?</p>
        <a href="{{ route('client.request.form') }}" class="inline-block bg-dustyrose hover:opacity-90 transition px-8 py-3 rounded-full font-semibold">
            + Request Desain Baru
        </a>
    </div>

    <div class="flex items-center justify-between mb-6">
        <h2 class="text-xl font-bold text-primary">Pesanan Terbaru Kamu</h2>
        <a href="{{ route('client.status') }}" class="text-dustyrose font-semibold text-sm hover:underline">Lihat Semua &rarr;</a>
    </div>

    @if($recentRequests->isEmpty())
        <div class="bg-white rounded-2xl p-10 text-center shadow-sm">
            <p class="text-5xl mb-4">📭</p>
            <p class="text-gray-500">Kamu belum punya pesanan desain website. Yuk mulai request pertamamu!</p>
        </div>
    @else
        <div class="grid md:grid-cols-3 gap-6 mb-12">
            @foreach($recentRequests as $item)
                @php
                    $colors = [
                        'Pending' => 'bg-yellow-100 text-yellow-700',
                        'In Review' => 'bg-blue-100 text-blue-700',
                        'In Progress' => 'bg-purple-100 text-purple-700',
                        'Completed' => 'bg-green-100 text-green-700',
                    ];
                @endphp
                <div class="bg-white rounded-2xl p-6 shadow-sm">
                    <span class="text-xs font-bold px-3 py-1 rounded-full {{ $colors[$item->status] ?? 'bg-gray-100 text-gray-600' }}">
                        {{ $item->status }}
                    </span>
                    <p class="mt-3 text-sm text-gray-600 line-clamp-2">{{ $item->project_description }}</p>
                </div>
            @endforeach
        </div>
    @endif

    <h2 class="text-xl font-bold text-primary mb-6">Paket Layanan</h2>
    <div class="grid md:grid-cols-3 gap-6">
        @foreach($services as $service)
            <div class="bg-white rounded-2xl shadow-sm p-6 border border-gray-100">
                <h3 class="font-bold mb-1">{{ $service->name }}</h3>
                <p class="text-gray-500 text-sm mb-3">{{ $service->description }}</p>
                <p class="text-primary font-bold">Rp {{ number_format($service->base_price, 0, ',', '.') }}</p>
            </div>
        @endforeach
    </div>
</div>
@endsection
