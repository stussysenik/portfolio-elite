<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
  public function up(): void
  {
    Schema::create('media_assets', function (Blueprint $table) {
      $table->id();
      $table->string('asset_type'); // photo, video, gif, lottie, embed
      $table->string('title');
      $table->string('url')->nullable();
      $table->json('srcset')->default('[]');
      $table->text('blur_placeholder')->nullable();
      $table->string('color_profile')->default('srgb');
      $table->json('exif')->default('{}');
      $table->string('mux_playback_id')->nullable();
      $table->float('duration')->nullable();
      $table->json('chapters')->default('[]');
      $table->string('device_frame')->default('none');
      $table->string('poster_url')->nullable();
      $table->boolean('loop')->default(true);
      $table->json('dimensions')->default('{}');
      $table->float('aspect_ratio')->nullable();
      $table->bigInteger('file_size_bytes')->nullable();
      $table->json('tags')->default('[]');
      $table->integer('order')->default(0);
      $table->boolean('visible')->default(true);
      $table->timestamps();
    });
  }

  public function down(): void
  {
    Schema::dropIfExists('media_assets');
  }
};
