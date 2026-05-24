<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('works_entries', function (Blueprint $table) {
      $table->id();
      $table->string('title');
      $table->string('url');
      $table->string('link_label')->nullable();
      $table->string('category')->nullable();
      $table->text('description')->nullable();
      $table->json('tools')->default('[]');
      $table->integer('year')->nullable();
      $table->integer('month')->nullable();
      $table->string('featured')->nullable();
      $table->string('preview')->nullable();
      $table->string('preview_mode')->nullable();
      $table->string('video_preview')->nullable();
      $table->float('viewport')->nullable();
      $table->string('cam')->nullable();
      $table->string('object_position')->nullable();
      $table->float('focal_x')->nullable();
      $table->float('focal_y')->nullable();
      $table->float('zoom')->nullable();
      $table->string('accent_color')->nullable();
      $table->string('http_color')->nullable();
      $table->string('secondary_highlight')->nullable();
      $table->string('badge_style')->nullable();
      $table->json('impact_metrics')->default('[]');
      $table->string('mux_playback_id')->nullable();
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('works_entries');
  }
};
