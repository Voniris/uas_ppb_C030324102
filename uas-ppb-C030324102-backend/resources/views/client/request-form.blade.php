@extends('layouts.app')

@section('title', 'Request Desain Website - WebCraft Studio')

@section('content')
<div class="max-w-3xl mx-auto px-6 py-12">
    <div class="text-center mb-8">
        <h1 class="text-2xl font-bold text-primary">Request Desain Website</h1>
        <p class="text-gray-400 text-sm mt-1">Data client di bawah otomatis terisi dari akun kamu yang sedang login.</p>
    </div>

    <div class="bg-white rounded-2xl shadow-lg p-8">
        <form method="POST" action="{{ route('client.request.store') }}" class="space-y-6">
            @csrf

            <div>
                <label class="block font-semibold text-sm mb-2">Client Name</label>
                <div class="grid grid-cols-2 gap-4">
                    <input type="text" value="{{ auth()->user()->first_name }}" readonly
                           class="px-4 py-3 rounded-xl bg-gray-100 text-gray-500 border border-gray-200" placeholder="First">
                    <input type="text" value="{{ auth()->user()->last_name }}" readonly
                           class="px-4 py-3 rounded-xl bg-gray-100 text-gray-500 border border-gray-200" placeholder="Last">
                </div>
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Company Name</label>
                <input type="text" value="{{ auth()->user()->company_name }}" readonly
                       class="w-full px-4 py-3 rounded-xl bg-gray-100 text-gray-500 border border-gray-200">
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Email Address</label>
                <input type="text" value="{{ auth()->user()->email }}" readonly
                       class="w-full px-4 py-3 rounded-xl bg-gray-100 text-gray-500 border border-gray-200">
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Pilih Paket Layanan</label>
                <select name="service_type_id" required
                        class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                    @foreach($services as $service)
                        <option value="{{ $service->id }}" @selected(old('service_type_id') == $service->id)>{{ $service->name }}</option>
                    @endforeach
                </select>
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Project Description and Goals</label>
                <textarea name="project_description" rows="4" required
                          class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40"
                          placeholder="Jelaskan visi dan tujuan website yang ingin Anda buat...">{{ old('project_description') }}</textarea>
                @error('project_description')
                    <p class="text-red-500 text-xs mt-1">{{ $message }}</p>
                @enderror
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Target Audience</label>
                <input type="text" name="target_audience" value="{{ old('target_audience') }}"
                       class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40"
                       placeholder="Contoh: Anak muda umur 18-25 tahun...">
            </div>

            <div>
                <label class="block font-semibold text-sm mb-2">Desired Features and Functionality</label>
                <textarea name="desired_features" rows="4"
                          class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40"
                          placeholder="Fitur yang diinginkan: Keranjang belanja, Chat WhatsApp, dll...">{{ old('desired_features') }}</textarea>
            </div>

            <button type="submit"
                    class="w-full bg-primary hover:bg-primary-deep transition text-white font-bold py-4 rounded-xl">
                Submit Request
            </button>
        </form>
    </div>
</div>
@endsection
