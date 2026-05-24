<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('admin_history', function (Blueprint $table) {
      $table->id();
      $table->string('table_name');
      $table->string('field')->nullable();
      $table->text('old_value')->nullable();
      $table->text('new_value')->nullable();
      $table->string('user')->nullable();
      $table->timestamp('timestamp')->nullable();
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('admin_history');
  }
};
