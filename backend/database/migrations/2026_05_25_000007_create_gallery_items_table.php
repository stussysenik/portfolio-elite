<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('gallery_items', function (Blueprint $table) {
      $table->id();
      $table->string('title');
      $table->string('thumbnail_url')->nullable();
      $table->string('full_url')->nullable();
      $table->json('category')->default('[]');
      $table->integer('year')->nullable();
      $table->text('description')->nullable();
      $table->string('mux_playback_id')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('gallery_items');
  }
};
