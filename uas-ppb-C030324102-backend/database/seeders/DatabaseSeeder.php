<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\ServiceType;
use App\Models\DesignRequest;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $admin = User::create([
            'first_name' => 'Admin',
            'last_name' => 'Studio',
            'company_name' => 'Poliban Web Studio',
            'email' => 'admin@poliban.ac.id',
            'password' => Hash::make('password123'),
            'role' => 'admin',
        ]);

        $client = User::create([
            'first_name' => 'Ahmad',
            'last_name' => 'Dani',
            'company_name' => 'PT Maju Mundur',
            'email' => 'client@gmail.com',
            'password' => Hash::make('password123'),
            'role' => 'client',
        ]);

        $landing = ServiceType::create([
            'name' => 'Landing Page / Company Profile',
            'description' => 'Website satu halaman atau profil perusahaan yang elegan.',
            'base_price' => 1500000,
        ]);

        $ecom = ServiceType::create([
            'name' => 'E-Commerce / Toko Online',
            'description' => 'Website lengkap dengan keranjang belanja dan payment gateway.',
            'base_price' => 4500000,
        ]);

        DesignRequest::create([
            'user_id' => $client->id,
            'service_type_id' => $landing->id,
            'project_description' => 'Ingin membuat website company profile untuk perusahaan travel tour.',
            'target_audience' => 'Wisatawan domestik dan keluarga umur 25-50 tahun.',
            'desired_features' => 'Galeri foto destinasi, tombol chat langsung ke WhatsApp, dan form pemesanan tour.',
            'status' => 'In Review',
        ]);
    }
}