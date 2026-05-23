defmodule PortfolioWeb.DataController do
  use PortfolioWeb, :controller

  import Ecto.Query
  alias Portfolio.{Repo, Content, Config, Meta}

  # ── Site-wide config ──

  def site_config(conn, _params) do
    config = Repo.one(Config.SiteConfig) || %Config.SiteConfig{}
    json(conn, serialize_site_config(config))
  end

  # ── CV ──

  def cv(conn, _params) do
    profile = Repo.one(from p in Content.CvProfile, limit: 1)
    entries = Repo.all(from e in Content.CvEntry, where: e.visible, order_by: [asc: e.order])
    sections = Repo.all(from s in Meta.CvSection, order_by: [asc: s.order])
    languages = Repo.all(from l in Content.CvLanguage, order_by: [asc: l.order])

    json(conn, %{
      profile: serialize_struct(profile),
      entries: Enum.map(entries, &serialize_struct/1),
      sections: Enum.map(sections, &serialize_struct/1),
      languages: Enum.map(languages, &serialize_struct/1)
    })
  end

  # ── Works ──

  def works(conn, _params) do
    entries = Repo.all(from e in Content.WorksEntry, where: e.visible, order_by: [asc: e.order])
    json(conn, %{works: Enum.map(entries, &serialize_struct/1)})
  end

  # ── Blog ──

  def blog(conn, _params) do
    posts = Repo.all(from p in Content.BlogPost, where: p.visible, order_by: [desc: p.published_at])
    json(conn, %{posts: Enum.map(posts, &serialize_struct/1)})
  end

  # ── Gallery ──

  def gallery(conn, _params) do
    items = Repo.all(from i in Content.GalleryItem, where: i.visible, order_by: [asc: i.order])
    json(conn, %{items: Enum.map(items, &serialize_struct/1)})
  end

  # ── Labs ──

  def labs(conn, _params) do
    labs = Repo.all(from l in Content.LabEntry, where: l.visible, order_by: [asc: l.order])
    json(conn, %{labs: Enum.map(labs, &serialize_struct/1)})
  end

  # ── Likes ──

  def likes(conn, _params) do
    categories = Repo.all(from c in Content.LikesCategory, where: c.visible, order_by: [asc: c.order])
    json(conn, %{categories: Enum.map(categories, &serialize_struct/1)})
  end

  # ── Talks ──

  def talks(conn, _params) do
    entries = Repo.all(from t in Content.TalksEntry, where: t.visible, order_by: [asc: t.order])
    json(conn, %{talks: Enum.map(entries, &serialize_struct/1)})
  end

  # ── Minor ──

  def minor(conn, _params) do
    entries = Repo.all(from m in Content.MinorEntry, where: m.visible, order_by: [asc: m.order])
    json(conn, %{items: Enum.map(entries, &serialize_struct/1)})
  end

  # ── Academia ──

  def academia(conn, _params) do
    entries = Repo.all(from a in Content.AcademicEntry, where: a.visible, order_by: [asc: a.order])
    json(conn, %{entries: Enum.map(entries, &serialize_struct/1)})
  end

  # ── Gifts config ──

  def gifts(conn, _params) do
    config = Repo.one(Config.GiftsConfig) || %Config.GiftsConfig{}
    json(conn, serialize_struct(config))
  end

  # ── Hero config ──

  def hero(conn, _params) do
    config = Repo.one(Config.HeroConfig) || %Config.HeroConfig{}
    profile = Repo.one(from p in Content.CvProfile, limit: 1)
    case_studies = Repo.all(from c in Content.HeroCaseStudy, where: c.visible, order_by: [asc: c.order])

    json(conn, %{
      config: serialize_struct(config),
      profile: serialize_struct(profile),
      case_studies: Enum.map(case_studies, &serialize_struct/1)
    })
  end

  # ── Terminal config ──

  def terminal(conn, _params) do
    config = Repo.one(Config.TerminalConfig) || %Config.TerminalConfig{}
    json(conn, serialize_struct(config))
  end

  # ── OS config ──

  def os_config(conn, _params) do
    config = Repo.one(Config.OsConfig) || %Config.OsConfig{}
    json(conn, serialize_struct(config))
  end

  # ── Process config ──

  def process_config(conn, _params) do
    config = Repo.one(Config.ProcessConfig) || %Config.ProcessConfig{}
    json(conn, serialize_struct(config))
  end

  # ── Section registry / nav ──

  def nav(conn, _params) do
    sections = Repo.all(from s in Meta.SectionRegistry, where: s.visible, order_by: [asc: s.order])
    json(conn, %{sections: Enum.map(sections, &serialize_struct/1)})
  end

  # ── Helpers ──

  defp serialize_struct(nil), do: nil

  defp serialize_struct(struct) do
    struct
    |> Map.from_struct()
    |> Map.delete(:__meta__)
    |> drop_ecto_internals()
  end

  defp drop_ecto_internals(map) do
    Map.drop(map, [:__struct__, :__meta__])
  end

  defp serialize_site_config(config) do
    config
    |> Map.from_struct()
    |> Map.delete(:__meta__)
    |> Map.delete(:__struct__)
  end
end
