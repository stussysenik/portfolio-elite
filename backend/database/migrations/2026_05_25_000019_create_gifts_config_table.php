<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('gifts_config', function (Blueprint $table) {
      $table->id();
      $table->string('title')->nullable();
      $table->text('manifesto')->nullable();
      $table->string('call_to_action')->nullable();
      $table->string('contact_email')->nullable();
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('gifts_config');
  }
};
