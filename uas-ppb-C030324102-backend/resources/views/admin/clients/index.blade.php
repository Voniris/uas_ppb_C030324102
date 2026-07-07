@extends('layouts.app')

@section('title', 'Kelola Client - Admin WebCraft Studio')

@section('content')
<div class="max-w-6xl mx-auto px-6 py-12" x-data="{
    modalOpen: false,
    mode: 'create',
    form: { id: null, first_name: '', last_name: '', company_name: '', email: '', password: '' },
    openCreate() {
        this.mode = 'create';
        this.form = { id: null, first_name: '', last_name: '', company_name: '', email: '', password: '' };
        this.modalOpen = true;
    },
    openEdit(client) {
        this.mode = 'edit';
        this.form = { id: client.id, first_name: client.first_name, last_name: client.last_name, company_name: client.company_name, email: client.email, password: '' };
        this.modalOpen = true;
    }
}">
    <div class="flex items-center justify-between mb-8 flex-wrap gap-4">
        <div>
            <h1 class="text-2xl font-bold text-primary mb-1">Kelola Data Client</h1>
            <p class="text-gray-400 text-sm">Tambah, ubah, atau hapus akun client WebCraft Studio.</p>
        </div>
        <button @click="openCreate()" class="bg-primary hover:bg-primary-deep transition text-white px-6 py-3 rounded-full font-semibold">
            + Tambah Client
        </button>
    </div>

    @if($clients->isEmpty())
        <div class="bg-white rounded-2xl p-12 text-center shadow-sm">
            <p class="text-5xl mb-4">👤</p>
            <p class="text-gray-500">Belum ada client terdaftar.</p>
        </div>
    @else
        <div class="bg-white rounded-2xl shadow-sm overflow-hidden">
            <table class="w-full text-sm">
                <thead class="bg-surface text-gray-500 text-left">
                    <tr>
                        <th class="px-6 py-4">Nama</th>
                        <th class="px-6 py-4">Email</th>
                        <th class="px-6 py-4">Perusahaan</th>
                        <th class="px-6 py-4 text-right">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-100">
                    @foreach($clients as $client)
                        <tr>
                            <td class="px-6 py-4 font-semibold">{{ $client->name }}</td>
                            <td class="px-6 py-4 text-gray-500">{{ $client->email }}</td>
                            <td class="px-6 py-4 text-gray-500">{{ $client->company_name ?: '-' }}</td>
                            <td class="px-6 py-4">
                                <div class="flex justify-end gap-2">
                                    <button
                                        @click="openEdit(@js([
                                            'id' => $client->id,
                                            'first_name' => $client->first_name,
                                            'last_name' => $client->last_name,
                                            'company_name' => $client->company_name,
                                            'email' => $client->email,
                                        ]))"
                                        class="px-4 py-2 rounded-xl border border-gray-200 hover:bg-gray-50 transition text-xs font-semibold">
                                        Edit
                                    </button>
                                    <form method="POST" action="{{ route('admin.clients.destroy', $client->id) }}"
                                          onsubmit="return confirm('Yakin ingin menghapus client {{ $client->name }}?')">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="px-4 py-2 rounded-xl border border-red-200 text-red-500 hover:bg-red-50 transition text-xs font-semibold">
                                            Hapus
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @endif

    {{-- MODAL Tambah / Edit Client --}}
    <div x-show="modalOpen" x-cloak class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-6" style="display: none;">
        <div @click.outside="modalOpen = false" class="bg-white rounded-2xl p-8 w-full max-w-md">
            <h2 class="text-xl font-bold text-primary mb-6" x-text="mode === 'create' ? 'Tambah Client Baru' : 'Edit Data Client'"></h2>

            <form :action="mode === 'create' ? '{{ route('admin.clients.store') }}' : '/admin/clients/' + form.id" method="POST" class="space-y-4">
                @csrf
                <template x-if="mode === 'edit'">
                    <input type="hidden" name="_method" value="PUT">
                </template>

                <div>
                    <label class="block font-semibold text-sm mb-2">Nama Depan</label>
                    <input type="text" name="first_name" x-model="form.first_name" required
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                </div>
                <div>
                    <label class="block font-semibold text-sm mb-2">Nama Belakang</label>
                    <input type="text" name="last_name" x-model="form.last_name"
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                </div>
                <div>
                    <label class="block font-semibold text-sm mb-2">Nama Perusahaan</label>
                    <input type="text" name="company_name" x-model="form.company_name"
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                </div>
                <div>
                    <label class="block font-semibold text-sm mb-2">Email</label>
                    <input type="email" name="email" x-model="form.email" required
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                </div>
                <div>
                    <label class="block font-semibold text-sm mb-2" x-text="mode === 'create' ? 'Password' : 'Password Baru (kosongkan jika tidak diubah)'"></label>
                    <input type="password" name="password" x-model="form.password" :required="mode === 'create'"
                           class="w-full px-4 py-3 rounded-xl bg-surface border border-gray-200 focus:outline-none focus:ring-2 focus:ring-primary/40">
                </div>

                <div class="flex gap-3 pt-2">
                    <button type="button" @click="modalOpen = false"
                            class="flex-1 border border-gray-200 hover:bg-gray-50 transition py-3 rounded-xl font-semibold">
                        Batal
                    </button>
                    <button type="submit"
                            class="flex-1 bg-primary hover:bg-primary-deep transition text-white py-3 rounded-xl font-semibold">
                        Simpan
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<style>[x-cloak] { display: none !important; }</style>
@endsection
