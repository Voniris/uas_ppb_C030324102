@extends('layouts.app')

@section('title', 'Status Pengerjaan - WebCraft Studio')

@section('content')
<div class="max-w-4xl mx-auto px-6 py-12">
    <h1 class="text-2xl font-bold text-primary mb-1">Status Pengerjaan Pesanan Saya</h1>
    <p class="text-gray-400 text-sm mb-8">Berikut daftar semua pesanan desain website yang pernah kamu ajukan.</p>

    @if($requests->isEmpty())
        <div class="bg-white rounded-2xl p-12 text-center shadow-sm">
            <p class="text-5xl mb-4">📭</p>
            <p class="text-gray-500 mb-6">Belum ada pesanan desain website.</p>
            <a href="{{ route('client.request.form') }}" class="inline-block bg-primary hover:bg-primary-deep transition text-white px-8 py-3 rounded-full font-semibold">
                Buat Request Pertama
            </a>
        </div>
    @else
        @php
            $colors = [
                'Pending' => 'bg-yellow-100 text-yellow-700',
                'In Review' => 'bg-blue-100 text-blue-700',
                'In Progress' => 'bg-purple-100 text-purple-700',
                'Completed' => 'bg-green-100 text-green-700',
            ];
            $steps = ['Pending', 'In Review', 'In Progress', 'Completed'];
        @endphp
        <div class="space-y-5">
            @foreach($requests as $item)
                <div class="bg-white rounded-2xl shadow-sm p-6" x-data="{ open: false }">
                    <div class="flex items-start justify-between gap-4 cursor-pointer" @click="open = !open">
                        <div>
                            <h3 class="font-bold text-lg">{{ $item->serviceType->name ?? '-' }}</h3>
                            <p class="text-gray-500 text-sm mt-1 line-clamp-1">{{ $item->project_description }}</p>
                        </div>
                        <span class="text-xs font-bold px-3 py-1.5 rounded-full whitespace-nowrap {{ $colors[$item->status] ?? 'bg-gray-100 text-gray-600' }}">
                            {{ $item->status }}
                        </span>
                    </div>

                    <div x-show="open" x-transition class="mt-5 pt-5 border-t border-gray-100">
                        <div class="grid sm:grid-cols-2 gap-4 text-sm mb-5">
                            <div>
                                <p class="text-gray-400 font-semibold mb-1">Target Audience</p>
                                <p>{{ $item->target_audience ?: '-' }}</p>
                            </div>
                            <div>
                                <p class="text-gray-400 font-semibold mb-1">Desired Features</p>
                                <p>{{ $item->desired_features ?: '-' }}</p>
                            </div>
                        </div>

                        <p class="text-gray-400 font-semibold mb-3 text-sm">Progres Pengerjaan</p>
                        <div class="flex items-center">
                            @foreach($steps as $index => $step)
                                @php $done = array_search($item->status, $steps) >= $index; @endphp
                                <div class="flex flex-col items-center flex-1">
                                    <div class="w-7 h-7 rounded-full flex items-center justify-center text-xs font-bold {{ $done ? 'bg-primary text-white' : 'bg-gray-200 text-gray-400' }}">
                                        {{ $index + 1 }}
                                    </div>
                                    <p class="text-[11px] mt-2 text-center {{ $done ? 'text-primary font-semibold' : 'text-gray-400' }}">{{ $step }}</p>
                                </div>
                                @if(!$loop->last)
                                    <div class="h-0.5 flex-1 -mt-6 {{ $done ? 'bg-primary' : 'bg-gray-200' }}"></div>
                                @endif
                            @endforeach
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    @endif
</div>
@endsection
