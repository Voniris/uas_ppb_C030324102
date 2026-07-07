@extends('layouts.app')

@section('title', 'Kelola Request - Admin WebCraft Studio')

@section('content')
<div class="max-w-6xl mx-auto px-6 py-12">
    <h1 class="text-2xl font-bold text-primary mb-1">Kelola Request Desain Website</h1>
    <p class="text-gray-400 text-sm mb-8">Pantau dan kelola semua pesanan desain website dari seluruh client.</p>

    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-8">
        <div class="bg-white rounded-2xl shadow-sm p-5 text-center">
            <p class="text-2xl font-bold text-primary">{{ $stats['total'] }}</p>
            <p class="text-xs text-gray-400 mt-1">Total</p>
        </div>
        <div class="bg-white rounded-2xl shadow-sm p-5 text-center">
            <p class="text-2xl font-bold text-yellow-600">{{ $stats['pending'] }}</p>
            <p class="text-xs text-gray-400 mt-1">Pending</p>
        </div>
        <div class="bg-white rounded-2xl shadow-sm p-5 text-center">
            <p class="text-2xl font-bold text-purple-600">{{ $stats['diproses'] }}</p>
            <p class="text-xs text-gray-400 mt-1">Diproses</p>
        </div>
        <div class="bg-white rounded-2xl shadow-sm p-5 text-center">
            <p class="text-2xl font-bold text-green-600">{{ $stats['selesai'] }}</p>
            <p class="text-xs text-gray-400 mt-1">Selesai</p>
        </div>
    </div>

    <div class="flex gap-2 flex-wrap mb-6">
        @foreach(['Semua', 'Pending', 'In Review', 'In Progress', 'Completed'] as $filterOption)
            <a href="{{ route('admin.requests.index', ['status' => $filterOption]) }}"
               class="px-5 py-2 rounded-full text-sm font-semibold transition {{ $status === $filterOption ? 'bg-primary text-white' : 'bg-white text-gray-600 hover:bg-gray-100' }}">
                {{ $filterOption }}
            </a>
        @endforeach
    </div>

    @if($requests->isEmpty())
        <div class="bg-white rounded-2xl p-12 text-center shadow-sm">
            <p class="text-5xl mb-4">📭</p>
            <p class="text-gray-500">Tidak ada request pada kategori ini.</p>
        </div>
    @else
        <div class="space-y-4">
            @php
                $colors = [
                    'Pending' => 'bg-yellow-100 text-yellow-700',
                    'In Review' => 'bg-blue-100 text-blue-700',
                    'In Progress' => 'bg-purple-100 text-purple-700',
                    'Completed' => 'bg-green-100 text-green-700',
                ];
            @endphp
            @foreach($requests as $item)
                <div class="bg-white rounded-2xl shadow-sm p-6" x-data="{ open: false }">
                    <div class="flex items-start justify-between gap-4 cursor-pointer" @click="open = !open">
                        <div>
                            <h3 class="font-bold">{{ $item->serviceType->name ?? '-' }}</h3>
                            <p class="text-gray-500 text-sm">{{ $item->user->name ?? '-' }} &bull; {{ $item->user->company_name ?? '-' }}</p>
                            <p class="text-gray-400 text-xs mt-1 line-clamp-1">{{ $item->project_description }}</p>
                        </div>
                        <span class="text-xs font-bold px-3 py-1.5 rounded-full whitespace-nowrap {{ $colors[$item->status] ?? 'bg-gray-100 text-gray-600' }}">
                            {{ $item->status }}
                        </span>
                    </div>

                    <div x-show="open" x-transition class="mt-5 pt-5 border-t border-gray-100 space-y-4 text-sm">
                        <div>
                            <p class="text-gray-400 font-semibold mb-1">Project Description and Goals</p>
                            <p>{{ $item->project_description }}</p>
                        </div>
                        <div class="grid sm:grid-cols-2 gap-4">
                            <div>
                                <p class="text-gray-400 font-semibold mb-1">Target Audience</p>
                                <p>{{ $item->target_audience ?: '-' }}</p>
                            </div>
                            <div>
                                <p class="text-gray-400 font-semibold mb-1">Desired Features</p>
                                <p>{{ $item->desired_features ?: '-' }}</p>
                            </div>
                        </div>

                        <div class="flex flex-wrap gap-3 items-center pt-2">
                            <form method="POST" action="{{ route('admin.requests.updateStatus', $item->id) }}" class="flex items-center gap-2">
                                @csrf
                                @method('PATCH')
                                <select name="status" onchange="this.form.submit()"
                                        class="px-4 py-2 rounded-xl bg-surface border border-gray-200 text-sm">
                                    @foreach(['Pending', 'In Review', 'In Progress', 'Completed'] as $s)
                                        <option value="{{ $s }}" @selected($item->status === $s)>{{ $s }}</option>
                                    @endforeach
                                </select>
                            </form>

                            <form method="POST" action="{{ route('admin.requests.destroy', $item->id) }}"
                                  onsubmit="return confirm('Yakin ingin menghapus request ini?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="px-4 py-2 rounded-xl border border-red-200 text-red-500 hover:bg-red-50 transition text-sm font-semibold">
                                    Hapus
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    @endif
</div>
@endsection
