@extends('layouts.app')

@section('title', 'WebCraft Studio - Wujudkan Website Impianmu')

@section('content')

    {{-- HERO --}}
    <section class="bg-gradient-to-br from-primary to-primary-deep text-white">
        <div class="max-w-7xl mx-auto px-6 py-24 grid md:grid-cols-2 gap-10 items-center">
            <div>
                <p class="inline-block bg-white/10 border border-white/20 px-4 py-1 rounded-full text-sm mb-6">
                    Studio Desain Website Kepercayaan Bisnismu
                </p>
                <h1 class="text-4xl md:text-5xl font-bold leading-tight mb-6">
                    Wujudkan Website Impianmu Bersama <span class="text-dustyrose">WebCraft Studio</span>
                </h1>
                <p class="text-white/70 text-lg mb-8">
                    Dari landing page elegan, toko online lengkap, hingga sistem aplikasi web custom &mdash;
                    kami bantu bisnismu tampil profesional secara online.
                </p>
                <div class="flex gap-4 flex-wrap">
                    @auth
                        <a href="{{ auth()->user()->role === 'admin' ? route('admin.requests.index') : route('client.dashboard') }}"
                           class="bg-dustyrose hover:opacity-90 transition px-8 py-3 rounded-full font-semibold">
                            Buka Dashboard
                        </a>
                    @else
                        <a href="{{ route('login') }}" class="bg-dustyrose hover:opacity-90 transition px-8 py-3 rounded-full font-semibold">
                            Mulai Pesan Sekarang
                        </a>
                    @endauth
                    <a href="#layanan" class="border border-white/30 hover:bg-white/10 transition px-8 py-3 rounded-full font-semibold">
                        Lihat Layanan
                    </a>
                </div>
            </div>
            <div class="hidden md:flex justify-center">
                <img src="{{ asset('images/halaman_depan.jpg') }}" alt="WebCraft Studio" class="w-full max-w-sm aspect-square rounded-3xl object-cover">
            </div>
        </div>
    </section>

    {{-- LAYANAN --}}
    <section id="layanan" class="max-w-7xl mx-auto px-6 py-20">
        <div class="text-center mb-12">
            <p class="text-dustyrose font-semibold mb-2">Paket Layanan</p>
            <h2 class="text-3xl font-bold text-primary">Pilih Layanan Sesuai Kebutuhanmu</h2>
        </div>
        <div class="grid md:grid-cols-3 gap-8">
            @php
                // GANTI nama file di sini kalau mau tukar foto tiap layanan.
                // Ini cuma dicocokin berdasarkan potongan nama layanannya.
                $serviceImages = [
                    'Landing'    => 'eppy.jpg',
                    'E-Commerce' => 'flowah.jpg',
                ];
            @endphp
            @forelse($services as $service)
                @php
                    $imageFile = 'bussines.jpg'; // foto default kalau nama layanan gak ketemu
                    foreach ($serviceImages as $keyword => $file) {
                        if (str_contains($service->name, $keyword)) {
                            $imageFile = $file;
                            break;
                        }
                    }
                @endphp
                <div class="bg-white rounded-2xl shadow-lg overflow-hidden border border-gray-100 hover:-translate-y-1 transition">
                    <div class="h-40">
                        <img src="{{ asset('images/' . $imageFile) }}" alt="{{ $service->name }}" class="w-full h-full object-cover">
                    </div>
                    <div class="p-8">
                        <h3 class="text-xl font-bold mb-2">{{ $service->name }}</h3>
                        <p class="text-gray-500 text-sm mb-6">{{ $service->description }}</p>
                        <p class="text-2xl font-bold text-primary mb-6">
                            Rp {{ number_format($service->base_price, 0, ',', '.') }}
                        </p>
                        <a href="{{ route('login') }}" class="block text-center bg-primary hover:bg-primary-deep transition text-white py-3 rounded-full font-semibold">
                            Pesan Layanan Ini
                        </a>
                    </div>
                </div>
            @empty
                <p class="text-gray-400 col-span-3 text-center">Belum ada layanan tersedia.</p>
            @endforelse
        </div>
    </section>

    {{-- PORTOFOLIO --}}
    <section class="bg-white py-20">
        <div class="max-w-7xl mx-auto px-6">
            <div class="text-center mb-12">
                <p class="text-dustyrose font-semibold mb-2">Portofolio</p>
                <h2 class="text-3xl font-bold text-primary">Karya yang Pernah Kami Buat</h2>
            </div>
            <div class="grid md:grid-cols-3 gap-6">
                @php
                    // GANTI nilai 'image' di sini kapan aja sesuai foto yang kamu mau pakai.
                    $portfolios = [
                        ['title' => 'Web Toko Baju Olahraga', 'cat' => 'E-Commerce', 'desc' => 'Desain modern dengan keranjang belanja & payment gateway otomatis.', 'image' => 'fighting.jpg'],
                        ['title' => 'Sistem Informasi Cafe & Kasir', 'cat' => 'Custom App', 'desc' => 'Manajemen stok, kasir POS, dan laporan keuangan.', 'image' => 'moneymoney.jpg'],
                        ['title' => 'Company Profile Tour Travel', 'cat' => 'Landing Page', 'desc' => 'Website elegan dengan galeri foto & tombol WhatsApp.', 'image' => 'job.jpg'],
                    ];
                @endphp
                @foreach($portfolios as $item)
                    <div class="rounded-2xl overflow-hidden border border-gray-100 shadow-sm hover:shadow-lg transition">
                        <div class="h-40">
                            <img src="{{ asset('images/' . $item['image']) }}" alt="{{ $item['title'] }}" class="w-full h-full object-cover">
                        </div>
                        <div class="p-6">
                            <span class="text-xs font-semibold bg-accentlight/30 text-primary px-3 py-1 rounded-full">{{ $item['cat'] }}</span>
                            <h3 class="font-bold text-lg mt-3 mb-2">{{ $item['title'] }}</h3>
                            <p class="text-gray-500 text-sm">{{ $item['desc'] }}</p>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>
    </section>

    {{-- CTA --}}
    <section class="max-w-5xl mx-auto px-6 py-20 text-center">
        <h2 class="text-3xl font-bold text-primary mb-4">Siap Punya Website Sendiri?</h2>
        <p class="text-gray-500 mb-8">Login sekarang dan mulai request desain website impianmu bersama tim WebCraft Studio.</p>
        @auth
            <a href="{{ auth()->user()->role === 'admin' ? route('admin.requests.index') : route('client.dashboard') }}"
               class="inline-block bg-primary hover:bg-primary-deep transition text-white px-10 py-4 rounded-full font-semibold">
                Buka Dashboard
            </a>
        @else
            <a href="{{ route('login') }}" class="inline-block bg-primary hover:bg-primary-deep transition text-white px-10 py-4 rounded-full font-semibold">
                Login Sekarang
            </a>
        @endauth
    </section>

@endsection