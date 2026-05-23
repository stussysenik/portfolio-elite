defmodule Portfolio.Repo.Migrations.CreateAllTables do
  use Ecto.Migration

  def up do
    # Content tables
    create_cv_profile()
    create_cv_entries()
    create_cv_languages()
    create_cv_sections()
    create_works_entries()
    create_academic_entries()
    create_talks_entries()
    create_blog_posts()
    create_gallery_items()
    create_minor_entries()
    create_lab_entries()
    create_hero_case_studies()
    create_likes_categories()

    # Config tables
    create_site_config()
    create_hero_config()
    create_process_config()
    create_gifts_config()
    create_os_config()
    create_terminal_config()
    create_feature_flags()
    create_themes()

    # Meta tables
    create_section_registry()
    create_pages()
    create_admin_history()
    create_display_config()
    create_thumbnail_config()

    # Media tables
    create_media_assets()
    create_project_showcases()
    create_photo_collections()
    create_github_projects()
  end

  def down do
    Enum.each([
      :github_projects, :photo_collections, :project_showcases,
      :media_assets, :thumbnail_config, :display_config,
      :admin_history, :pages, :section_registry,
      :themes, :feature_flags, :terminal_config, :os_config,
      :gifts_config, :process_config, :hero_config, :site_config,
      :likes_categories, :hero_case_studies, :lab_entries,
      :minor_entries, :gallery_items, :blog_posts,
      :talks_entries, :academic_entries, :works_entries,
      :cv_sections, :cv_languages, :cv_entries, :cv_profile
    ], &drop(table(&1))
    )
  end

  defp create_cv_profile do
    create table(:cv_profile) do
      add :name, :string
      add :job_title, :string
      add :url, :string
      add :summary, :text
      add :short_bio, :text
      add :location, :string
      add :available, :boolean, default: false
      add :email, :string
      add :edition, :string
      add :created_date, :string
      add :same_as, :jsonb, default: fragment("'[]'::jsonb")
      add :knows_about, :jsonb, default: fragment("'[]'::jsonb")
      add :taglines, :jsonb, default: fragment("'[]'::jsonb")
      timestamps()
    end
  end

  defp create_cv_entries do
    create table(:cv_entries) do
      add :type, :string, null: false
      add :title, :string, null: false
      add :organization, :string
      add :location, :string
      add :start_date, :string
      add :end_date, :string
      add :description, :text
      add :highlights, {:array, :string}, default: []
      add :tools, {:array, :string}, default: []
      add :collaborators, {:array, :string}, default: []
      add :url, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_cv_languages do
    create table(:cv_languages) do
      add :name, :string, null: false
      add :level, :string
      add :order, :integer, default: 0
      timestamps()
    end
  end

  defp create_cv_sections do
    create table(:cv_sections) do
      add :name, :string, null: false
      add :type, :string, null: false
      add :order, :integer, default: 0
      timestamps()
    end
  end

  defp create_works_entries do
    create table(:works_entries) do
      add :title, :string, null: false
      add :url, :string, null: false
      add :link_label, :string
      add :category, :string
      add :description, :text
      add :tools, {:array, :string}, default: []
      add :year, :integer
      add :month, :integer
      add :featured, :string
      add :preview, :string
      add :preview_mode, :string
      add :video_preview, :string
      add :viewport, :float
      add :cam, :string
      add :object_position, :string
      add :focal_x, :float
      add :focal_y, :float
      add :zoom, :float
      add :accent_color, :string
      add :http_color, :string
      add :secondary_highlight, :string
      add :badge_style, :string
      add :impact_metrics, :jsonb, default: fragment("'[]'::jsonb")
      add :mux_playback_id, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_academic_entries do
    create table(:academic_entries) do
      add :title, :string, null: false
      add :authors, :string
      add :venue, :string
      add :year, :integer
      add :description, :text
      add :thumbnail_url, :string
      add :paper_url, :string
      add :code_url, :string
      add :demo_url, :string
      add :mux_playback_id, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_talks_entries do
    create table(:talks_entries) do
      add :entry_type, :string, null: false
      add :title, :string, null: false
      add :year, :integer
      add :month, :integer
      add :description, :text
      add :links, :jsonb, default: fragment("'[]'::jsonb")
      add :featured, :string
      add :category, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_blog_posts do
    create table(:blog_posts) do
      add :title, :string, null: false
      add :slug, :string, null: false
      add :content, :text
      add :excerpt, :text
      add :tags, {:array, :string}, default: []
      add :published_at, :string
      add :cover_image, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
    create unique_index(:blog_posts, [:slug])
  end

  defp create_gallery_items do
    create table(:gallery_items) do
      add :title, :string, null: false
      add :thumbnail_url, :string
      add :full_url, :string
      add :category, {:array, :string}, default: []
      add :year, :integer
      add :description, :text
      add :mux_playback_id, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_minor_entries do
    create table(:minor_entries) do
      add :category, :string, null: false
      add :text, :string, null: false
      add :year, :integer
      add :note, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_lab_entries do
    create table(:lab_entries) do
      add :title, :string, null: false
      add :slug, :string, null: false
      add :description, :text
      add :status, :string
      add :date, :string
      add :source_url, :string
      add :entry_point, :string
      add :fallback_image, :string
      add :tags, {:array, :string}, default: []
      add :memory_budget, :integer
      add :required_features, {:array, :string}, default: []
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
    create unique_index(:lab_entries, [:slug])
  end

  defp create_hero_case_studies do
    create table(:hero_case_studies) do
      add :title, :string, null: false
      add :role, :string
      add :time_to_ship, :string
      add :framework, :string
      add :problem, :text
      add :constraint, :text
      add :result, :text
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_likes_categories do
    create table(:likes_categories) do
      add :title, :string, null: false
      add :items, {:array, :string}, default: []
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  # Config tables
  defp create_site_config do
    create table(:site_config) do
      add :mode, :string, default: "multi-page"
      add :section_order, {:array, :string}, default: []
      add :parallax_speed, :float, default: 0.0
      add :reader_mode_route, :string
      add :footer_edition, :string
      add :footer_year, :string
      add :nav_mode, :string, default: "sidebar"
      add :hero_visual, :string
      timestamps()
    end
  end

  defp create_hero_config do
    create table(:hero_config) do
      add :show_velocity, :boolean, default: false
      add :show_ascii_donut, :boolean, default: true
      add :show_ascii_wave, :boolean, default: false
      add :show_pixel_art, :boolean, default: false
      add :layout, :string
      add :accent_color, :string
      add :hero_name_size, :float
      add :hero_name_weight, :integer
      add :hero_name_letter_spacing, :float
      add :hero_name_line_height, :float
      add :hero_name_text_wrap, :string
      add :archived, :boolean, default: false
      timestamps()
    end
  end

  defp create_process_config do
    create table(:process_config) do
      add :phases, :jsonb, default: fragment("'[]'::jsonb")
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_gifts_config do
    create table(:gifts_config) do
      add :title, :string
      add :manifesto, :text
      add :call_to_action, :string
      add :contact_email, :string
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_os_config do
    create table(:os_config) do
      add :icons, :jsonb, default: fragment("'[]'::jsonb")
      add :initial_windows, :jsonb, default: fragment("'[]'::jsonb")
      add :desktop_color, :string
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_terminal_config do
    create table(:terminal_config) do
      add :fortunes, {:array, :string}, default: []
      add :ascii_logo, :text
      add :neofetch_fields, :jsonb, default: fragment("'[]'::jsonb")
      add :whoami_output, :text
      add :project_urls, :jsonb, default: fragment("'[]'::jsonb")
      add :skills, :jsonb, default: fragment("'[]'::jsonb")
      add :packages, :jsonb, default: fragment("'[]'::jsonb")
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_feature_flags do
    create table(:feature_flags) do
      add :key, :string, null: false
      add :enabled, :boolean, default: false
      add :category, :string
      timestamps()
    end
    create unique_index(:feature_flags, [:key])
  end

  defp create_themes do
    create table(:themes) do
      add :theme_id, :string, null: false
      add :label, :string, null: false
      add :type, :string, null: false
      add :colors, :jsonb, default: fragment("'{}'::jsonb")
      add :fonts, :jsonb, default: fragment("'{}'::jsonb")
      add :spacing, :jsonb, default: fragment("'{}'::jsonb")
      add :borders, :jsonb, default: fragment("'{}'::jsonb")
      add :is_built_in, :boolean, default: false
      add :is_default, :boolean, default: false
      timestamps()
    end
    create unique_index(:themes, [:theme_id])
  end

  # Meta tables
  defp create_section_registry do
    create table(:section_registry) do
      add :section_id, :string, null: false
      add :label, :string, null: false
      add :route, :string
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      add :admin_visible, :boolean, default: true
      add :view_mode, :string
      add :animation_bg, :string, default: "none"
      add :animation_speed, :float, default: 1.0
      add :animation_opacity, :float, default: 1.0
      add :immune, :boolean, default: false
      add :cell_span, :integer
      add :cell_aspect, :string
      add :preview_type, :string
      add :data_table, :string
      add :accent_color, :string
      timestamps()
    end
    create unique_index(:section_registry, [:section_id])
  end

  defp create_pages do
    create table(:pages) do
      add :page_id, :string, null: false
      add :label, :string, null: false
      add :route, :string, null: false
      add :nav_label, :string
      add :nav_order, :integer, default: 0
      add :nav_visible, :boolean, default: true
      add :visible, :boolean, default: true
      add :archived, :boolean, default: false
      add :sections, :jsonb, default: fragment("'[]'::jsonb")
      add :theme_overrides, :jsonb, default: fragment("'{}'::jsonb")
      add :meta, :jsonb, default: fragment("'{}'::jsonb")
      timestamps()
    end
    create unique_index(:pages, [:page_id])
  end

  defp create_admin_history do
    create table(:admin_history) do
      add :table_name, :string, null: false
      add :field, :string, null: false
      add :old_value, :text
      add :new_value, :text
      add :user, :string
      add :timestamp, :utc_datetime
      timestamps()
    end
  end

  defp create_display_config do
    create table(:display_config) do
      add :section, :string, null: false
      add :view_mode, :string
      add :animation_bg, :string, default: "none"
      add :animation_speed, :float, default: 1.0
      add :animation_opacity, :float, default: 1.0
      add :immune, :boolean, default: false
      timestamps()
    end
    create unique_index(:display_config, [:section])
  end

  defp create_thumbnail_config do
    create table(:thumbnail_config) do
      add :section, :string, null: false
      add :display_mode, :string, default: "grid"
      add :columns, :integer, default: 2
      add :show_preview, :boolean, default: true
      add :preview_on_hover, :boolean, default: true
      add :aspect_ratio, :string
      timestamps()
    end
    create unique_index(:thumbnail_config, [:section])
  end

  # Media tables
  defp create_media_assets do
    create table(:media_assets) do
      add :asset_type, :string, null: false
      add :title, :string, null: false
      add :url, :string
      add :srcset, :jsonb, default: fragment("'[]'::jsonb")
      add :blur_placeholder, :text
      add :color_profile, :string, default: "srgb"
      add :exif, :jsonb, default: fragment("'{}'::jsonb")
      add :mux_playback_id, :string
      add :duration, :float
      add :chapters, :jsonb, default: fragment("'[]'::jsonb")
      add :device_frame, :string, default: "none"
      add :poster_url, :string
      add :loop, :boolean, default: true
      add :dimensions, :jsonb, default: fragment("'{}'::jsonb")
      add :aspect_ratio, :float
      add :file_size_bytes, :integer
      add :tags, {:array, :string}, default: []
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
  end

  defp create_project_showcases do
    create table(:project_showcases) do
      add :slug, :string, null: false
      add :title, :string, null: false
      add :tagline, :string
      add :description, :text
      add :github_url, :string
      add :live_url, :string
      add :languages, {:array, :string}, default: []
      add :categories, {:array, :string}, default: []
      add :year, :integer
      add :capture_type, :string
      add :media, :jsonb, default: fragment("'[]'::jsonb")
      add :tier, :integer, default: 2
      add :layout, :string, default: "grid"
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
    create unique_index(:project_showcases, [:slug])
  end

  defp create_photo_collections do
    create table(:photo_collections) do
      add :slug, :string, null: false
      add :title, :string, null: false
      add :description, :text
      add :cover_asset_id, :integer
      add :asset_ids, {:array, :integer}, default: []
      add :layout, :string, default: "masonry"
      add :order, :integer, default: 0
      add :visible, :boolean, default: true
      timestamps()
    end
    create unique_index(:photo_collections, [:slug])
  end

  defp create_github_projects do
    create table(:github_projects) do
      add :repo_name, :string, null: false
      add :description, :text
      add :language, :string
      add :url, :string, null: false
      add :category, :string
      add :enabled, :boolean, default: true
      add :featured, :boolean, default: false
      add :order, :integer, default: 0
      add :last_synced, :utc_datetime
      timestamps()
    end
    create unique_index(:github_projects, [:repo_name])
  end
end
