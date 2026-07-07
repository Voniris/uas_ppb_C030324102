<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'WebCraft Studio')</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: { DEFAULT: '#531745', deep: '#150811' },
                        secondary: '#623B70',
                        accentlight: '#AAAAFF',
                        dustyrose: '#B76E79',
                        surface: '#FAF9F8',
                    },
                    fontFamily: {
                        sans: ['Poppins', 'sans-serif'],
                    },
                }
            }
        }
    </script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script defer src="https://cdn.jsdelivr.net/npm/alpinejs@3.x.x/dist/cdn.min.js"></script>
    <style>
        body { font-family: 'Poppins', sans-serif; }
    </style>
    @stack('styles')
</head>
<body class="bg-surface text-gray-800 min-h-screen flex flex-col">

    <nav class="bg-primary text-white sticky top-0 z-50 shadow-lg">
        <div class="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between flex-wrap gap-4">
            <a href="{{ route('landing') }}" class="flex items-center gap-2 font-bold text-xl">
                <img src="{{ asset('images/profile.jpg') }}" alt="WebCraft Studio" class="w-9 h-9 rounded-full object-cover">
                WebCraft Studio
            </a>
            <div class="flex items-center gap-5 text-sm font-medium flex-wrap">
                @auth
                    @if(auth()->user()->role === 'admin')
                        <a href="{{ route('admin.requests.index') }}" class="hover:text-dustyrose transition {{ request()->routeIs('admin.requests.*') ? 'text-dustyrose' : '' }}">Kelola Request</a>
                        <a href="{{ route('admin.clients.index') }}" class="hover:text-dustyrose transition {{ request()->routeIs('admin.clients.*') ? 'text-dustyrose' : '' }}">Kelola Client</a>
                    @else
                        <a href="{{ route('client.dashboard') }}" class="hover:text-dustyrose transition {{ request()->routeIs('client.dashboard') ? 'text-dustyrose' : '' }}">Dashboard</a>
                        <a href="{{ route('client.request.form') }}" class="hover:text-dustyrose transition {{ request()->routeIs('client.request.form') ? 'text-dustyrose' : '' }}">Request Baru</a>
                        <a href="{{ route('client.status') }}" class="hover:text-dustyrose transition {{ request()->routeIs('client.status') ? 'text-dustyrose' : '' }}">Status Saya</a>
                    @endif
                    <span class="text-white/40">|</span>
                    <span class="text-white/90">Hai, {{ auth()->user()->first_name }}</span>
                    <form method="POST" action="{{ route('logout') }}">
                        @csrf
                        <button class="bg-dustyrose hover:opacity-90 px-4 py-2 rounded-full transition">Logout</button>
                    </form>
                @else
                    <a href="{{ route('login') }}" class="bg-dustyrose hover:opacity-90 px-5 py-2 rounded-full transition">Login</a>
                @endauth
            </div>
        </div>
    </nav>

    @if(session('success'))
        <div class="max-w-7xl mx-auto mt-4 px-6 w-full">
            <div class="bg-green-100 border border-green-300 text-green-800 px-4 py-3 rounded-lg">
                {{ session('success') }}
            </div>
        </div>
    @endif

    <main class="flex-1">
        @yield('content')
    </main>

    <footer class="bg-primary-deep text-white/60 mt-20 py-8">
        <div class="max-w-7xl mx-auto px-6 text-center text-sm">
            &copy; {{ date('Y') }} WebCraft Studio &mdash; Tugas UAS Pemrograman Perangkat Bergerak<br>
            all arts belong to basilleafs or basilleaf.png on instagram
        </div>
    </footer>
</body>
</html>
