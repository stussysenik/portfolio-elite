<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('site_config', function (Blueprint $table) {
      $table->id();
      $table->string('mode')->default('multi-page');
      $table->json('section_order')->default('[]');
      $table->float('parallax_speed')->default(0);
      $table->string('reader_mode_route')->nullable();
      $table->string('footer_edition')->nullable();
      $table->string('footer_year')->nullable();
      $table->string('nav_mode')->default('sidebar');
      $table->string('hero_visual')->nullable();
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('site_config');
  }
};
