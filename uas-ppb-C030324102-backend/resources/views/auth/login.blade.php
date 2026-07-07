@extends('layouts.app')

@section('title', 'Login - WebCraft Studio')

@section('content')
<div class="min-h-[80vh] flex items-center justify-center px-6 py-16">
    <div class="w-full max-w-md">
        <div class="text-center mb-8">
            <div class="w-20 h-20 rounded-full bg-primary text-white flex items-center justify-center text-4xl mx-auto mb-4">
                🌐
            </div>
            <h1 class="text-2xl font-bold text-primary">WebCraft Studio</h1>
            <p class="text-gray-500 text-sm mt-1">Masuk untuk mengelola pesanan desain web</p>
        </div>

        <div class="bg-white rounded-2xl shadow-xl p-8">
            @if ($errors->any())
                <div class="bg-red-50 border border-red-200 text-red-600 text-sm px-4 py-3 rounded-lg mb-5">
                    {{ $errors->first() }}
                </div>
            @endif

            <form method="POST" action="{{ route('login.submit') }}" class="space-y-5">
                @csrf
                <div>
                    <label class="block font-semibold text-sm mb-2">Email Address</label>
                    <input type="email" name="email" value="{{ old('email') }}" required autofocus
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40"
                           placeholder="Masukkan email">
                </div>
                <div>
                    <label class="block font-semibold text-sm mb-2">Password</label>
                    <input type="password" name="password" required
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40"
                           placeholder="Masukkan password">
                </div>
                <button type="submit"
                        class="w-full bg-primary hover:bg-primary-deep transition text-white font-bold py-3 rounded-xl">
                    Login Now
                </button>
                <p class="text-xs text-gray-400 text-center pt-2">
                    Role akun (Client / Admin Studio) ditentukan otomatis oleh sistem berdasarkan akunmu.
                </p>
            </form>
        </div>
    </div>
</div>
@endsection
