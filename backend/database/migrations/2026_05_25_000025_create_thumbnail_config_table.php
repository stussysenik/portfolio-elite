<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('thumbnail_config', function (Blueprint $table) {
      $table->id();
      $table->string('section')->unique();
      $table->string('display_mode')->default('grid');
      $table->integer('columns')->default(2);
      $table->boolean('show_preview')->default(true);
      $table->boolean('preview_on_hover')->default(true);
      $table->string('aspect_ratio')->nullable();
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('thumbnail_config');
  }
};
