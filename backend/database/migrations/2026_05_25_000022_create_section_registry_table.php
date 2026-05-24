<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('section_registry', function (Blueprint $table) {
      $table->id();
      $table->string('section_id')->unique();
      $table->string('label');
      $table->string('route')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->boolean('admin_visible')->default(true);
      $table->string('view_mode')->nullable();
      $table->string('animation_bg')->default('none');
      $table->float('animation_speed')->default(1.0);
      $table->float('animation_opacity')->default(1.0);
      $table->boolean('immune')->default(false);
      $table->integer('cell_span')->nullable();
      $table->string('cell_aspect')->nullable();
      $table->string('preview_type')->nullable();
      $table->string('data_table')->nullable();
      $table->string('accent_color')->nullable();
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('section_registry');
  }
};
