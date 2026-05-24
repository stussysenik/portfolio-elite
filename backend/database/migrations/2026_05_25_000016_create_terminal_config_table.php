<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('terminal_config', function (Blueprint $table) {
      $table->id();
      $table->json('fortunes')->default('[]');
      $table->text('ascii_logo')->nullable();
      $table->json('neofetch_fields')->default('[]');
      $table->text('whoami_output')->nullable();
      $table->json('project_urls')->default('[]');
      $table->json('skills')->default('[]');
      $table->json('packages')->default('[]');
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('terminal_config');
  }
};
