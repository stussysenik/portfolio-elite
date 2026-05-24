<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('academic_entries', function (Blueprint $table) {
      $table->id();
      $table->string('title');
      $table->string('authors')->nullable();
      $table->string('venue')->nullable();
      $table->integer('year')->nullable();
      $table->text('description')->nullable();
      $table->string('thumbnail_url')->nullable();
      $table->string('paper_url')->nullable();
      $table->string('code_url')->nullable();
      $table->string('demo_url')->nullable();
      $table->string('mux_playback_id')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('academic_entries');
  }
};
