<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('hero_case_studies', function (Blueprint $table) {
      $table->id();
      $table->string('title');
      $table->string('role')->nullable();
      $table->string('time_to_ship')->nullable();
      $table->string('framework')->nullable();
      $table->text('problem')->nullable();
      $table->text('constraint')->nullable();
      $table->text('result')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('hero_case_studies');
  }
};
