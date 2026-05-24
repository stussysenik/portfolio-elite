<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('project_showcases', function (Blueprint $table) {
      $table->id();
      $table->string('slug')->unique();
      $table->string('title');
      $table->string('tagline')->nullable();
      $table->text('description')->nullable();
      $table->string('github_url')->nullable();
      $table->string('live_url')->nullable();
      $table->json('languages')->default('[]');
      $table->json('categories')->default('[]');
      $table->integer('year')->nullable();
      $table->string('capture_type'); // terminal-recording, ios-simulator, web-embed, screen-recording, photo-gallery, mixed
      $table->json('media')->default('[]');
      $table->integer('tier')->default(2);
      $table->string('layout')->default('grid');
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('project_showcases');
  }
};
