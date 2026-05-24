<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('themes', function (Blueprint $table) {
      $table->id();
      $table->string('theme_id')->unique();
      $table->string('label');
      $table->string('type'); // light, dark
      $table->json('colors')->default('{}');
      $table->json('fonts')->default('{}');
      $table->json('spacing')->default('{}');
      $table->json('borders')->default('{}');
      $table->boolean('is_built_in')->default(false);
      $table->boolean('is_default')->default(false);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('themes');
  }
};
