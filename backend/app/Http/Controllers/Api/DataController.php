<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\DB;

class DataController extends Controller
{
  public function siteConfig()
  {
    $config = DB::table('site_config')->first();
    return response()->json($config ? (array) $config : []);
  }

  public function cv()
  {
    $profile = DB::table('cv_profile')->first();
    $entries = DB::table('cv_entries')->where('visible', true)->orderBy('order')->get();
    $sections = DB::table('cv_sections')->orderBy('order')->get();
    $languages = DB::table('cv_languages')->orderBy('order')->get();

    return response()->json([
      'profile' => $profile ? (array) $profile : null,
      'entries' => $entries,
      'sections' => $sections,
      'languages' => $languages,
    ]);
  }

  public function works()
  {
    $works = DB::table('works_entries')->where('visible', true)->orderBy('order')->get();
    return response()->json(['works' => $works]);
  }

  public function blog()
  {
    $posts = DB::table('blog_posts')->where('visible', true)->orderByDesc('published_at')->get();
    return response()->json(['posts' => $posts]);
  }

  public function gallery()
  {
    $items = DB::table('gallery_items')->where('visible', true)->orderBy('order')->get();
    return response()->json(['items' => $items]);
  }

  public function labs()
  {
    $labs = DB::table('lab_entries')->where('visible', true)->orderBy('order')->get();
    return response()->json(['labs' => $labs]);
  }

  public function likes()
  {
    $categories = DB::table('likes_categories')->where('visible', true)->orderBy('order')->get();
    return response()->json(['categories' => $categories]);
  }

  public function talks()
  {
    $talks = DB::table('talks_entries')->where('visible', true)->orderBy('order')->get();
    return response()->json(['talks' => $talks]);
  }

  public function minor()
  {
    $items = DB::table('minor_entries')->where('visible', true)->orderBy('order')->get();
    return response()->json(['items' => $items]);
  }

  public function academia()
  {
    $entries = DB::table('academic_entries')->where('visible', true)->orderBy('order')->get();
    return response()->json(['entries' => $entries]);
  }

  public function gifts()
  {
    $config = DB::table('gifts_config')->first();
    return response()->json($config ? (array) $config : []);
  }

  public function hero()
  {
    $config = DB::table('hero_config')->first();
    $profile = DB::table('cv_profile')->first();
    $caseStudies = DB::table('hero_case_studies')->where('visible', true)->orderBy('order')->get();

    return response()->json([
      'config' => $config ? (array) $config : null,
      'profile' => $profile ? (array) $profile : null,
      'case_studies' => $caseStudies,
    ]);
  }

  public function terminal()
  {
    $config = DB::table('terminal_config')->first();
    return response()->json($config ? (array) $config : []);
  }

  public function osConfig()
  {
    $config = DB::table('os_config')->first();
    return response()->json($config ? (array) $config : []);
  }

  public function processConfig()
  {
    $config = DB::table('process_config')->first();
    return response()->json($config ? (array) $config : []);
  }

  public function nav()
  {
    $sections = DB::table('section_registry')->where('visible', true)->orderBy('order')->get();
    return response()->json(['sections' => $sections]);
  }
}
