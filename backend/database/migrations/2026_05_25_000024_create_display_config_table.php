<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('display_config', function (Blueprint $table) {
      $table->id();
      $table->string('section')->unique();
      $table->string('view_mode')->nullable();
      $table->string('animation_bg')->default('none');
      $table->float('animation_speed')->default(1.0);
      $table->float('animation_opacity')->default(1.0);
      $table->boolean('immune')->default(false);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('display_config');
  }
};
