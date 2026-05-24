<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('pages', function (Blueprint $table) {
      $table->id();
      $table->string('page_id')->unique();
      $table->string('label');
      $table->string('route')->nullable();
      $table->string('nav_label')->nullable();
      $table->integer('nav_order')->default(0);
      $table->boolean('nav_visible')->default(true);
      $table->boolean('visible')->default(true);
      $table->boolean('archived')->default(false);
      $table->json('sections')->default('[]');
      $table->json('theme_overrides')->default('{}');
      $table->json('meta')->default('{}');
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('pages');
  }
};
