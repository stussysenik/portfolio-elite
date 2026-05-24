<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('minor_entries', function (Blueprint $table) {
      $table->id();
      $table->string('category');
      $table->text('text');
      $table->integer('year')->nullable();
      $table->string('note')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('minor_entries');
  }
};
