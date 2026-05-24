<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('talks_entries', function (Blueprint $table) {
      $table->id();
      $table->string('entry_type'); // talk, interview
      $table->string('title');
      $table->integer('year')->nullable();
      $table->integer('month')->nullable();
      $table->text('description')->nullable();
      $table->json('links')->default('[]');
      $table->string('featured')->nullable();
      $table->string('category')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('talks_entries');
  }
};
