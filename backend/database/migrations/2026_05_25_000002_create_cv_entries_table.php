<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('cv_entries', function (Blueprint $table) {
      $table->id();
      $table->string('type'); // work, education, award, publication, project
      $table->string('title');
      $table->string('organization')->nullable();
      $table->string('location')->nullable();
      $table->string('start_date')->nullable();
      $table->string('end_date')->nullable();
      $table->text('description')->nullable();
      $table->json('highlights')->default('[]');
      $table->json('tools')->default('[]');
      $table->json('collaborators')->default('[]');
      $table->string('url')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('cv_entries');
  }
};
