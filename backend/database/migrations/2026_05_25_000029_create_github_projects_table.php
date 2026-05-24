<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('github_projects', function (Blueprint $table) {
      $table->id();
      $table->string('repo_name')->unique();
      $table->text('description')->nullable();
      $table->string('language')->nullable();
      $table->string('url');
      $table->string('category')->nullable();
      $table->boolean('enabled')->default(true);
      $table->boolean('featured')->default(false);
      $table->integer('order')->default(0);
      $table->timestamp('last_synced')->nullable();
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('github_projects');
  }
};
