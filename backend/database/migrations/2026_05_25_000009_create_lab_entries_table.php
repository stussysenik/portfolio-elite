<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('lab_entries', function (Blueprint $table) {
      $table->id();
      $table->string('title');
      $table->string('slug')->unique();
      $table->text('description')->nullable();
      $table->string('status'); // stable, beta, experimental, archived
      $table->string('date')->nullable();
      $table->string('source_url')->nullable();
      $table->string('entry_point')->nullable();
      $table->string('fallback_image')->nullable();
      $table->json('tags')->default('[]');
      $table->integer('memory_budget')->nullable();
      $table->json('required_features')->default('[]');
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('lab_entries');
  }
};
