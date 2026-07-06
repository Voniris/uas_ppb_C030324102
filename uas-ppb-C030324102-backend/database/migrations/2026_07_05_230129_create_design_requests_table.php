<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
{
    Schema::create('design_requests', function (Blueprint $table) {
        $table->id();
        $table->foreignId('user_id')->constrained('users')->onDelete('cascade');
        $table->foreignId('service_type_id')->constrained('service_types')->onDelete('cascade');
        
        $table->text('project_description');
        $table->string('target_audience')->nullable();
        $table->text('desired_features')->nullable();
        
        $table->enum('status', ['Pending', 'In Review', 'In Progress', 'Completed'])->default('Pending');
        $table->timestamps();
    });
}

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('design_requests');
    }
};
