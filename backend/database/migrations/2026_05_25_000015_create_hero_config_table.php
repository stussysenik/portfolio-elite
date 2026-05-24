<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('hero_config', function (Blueprint $table) {
      $table->id();
      $table->boolean('show_velocity')->default(false);
      $table->boolean('show_ascii_donut')->default(true);
      $table->boolean('show_ascii_wave')->default(false);
      $table->boolean('show_pixel_art')->default(false);
      $table->string('layout')->nullable();
      $table->string('accent_color')->nullable();
      $table->float('hero_name_size')->nullable();
      $table->integer('hero_name_weight')->nullable();
      $table->float('hero_name_letter_spacing')->nullable();
      $table->float('hero_name_line_height')->nullable();
      $table->string('hero_name_text_wrap')->nullable();
      $table->boolean('archived')->default(false);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('hero_config');
  }
};
