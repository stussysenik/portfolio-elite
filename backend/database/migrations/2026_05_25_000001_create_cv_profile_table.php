<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('cv_profile', function (Blueprint $table) {
      $table->id();
      $table->string('name');
      $table->string('job_title')->nullable();
      $table->string('url')->nullable();
      $table->text('summary')->nullable();
      $table->text('short_bio')->nullable();
      $table->string('location')->nullable();
      $table->boolean('available')->default(false);
      $table->string('email')->nullable();
      $table->string('edition')->nullable();
      $table->string('created_date')->nullable();
      $table->json('same_as')->default('[]');
      $table->json('knows_about')->default('[]');
      $table->json('taglines')->default('[]');
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('cv_profile');
  }
};
