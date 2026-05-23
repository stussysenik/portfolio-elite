defmodule Portfolio.Media.GithubProject do
  use Ecto.Schema
  import Ecto.Changeset

  schema "github_projects" do
    field :repo_name, :string
    field :description, :string
    field :language, :string
    field :url, :string
    field :category, :string
    field :enabled, :boolean, default: true
    field :featured, :boolean, default: false
    field :order, :integer, default: 0
    field :last_synced, :utc_datetime

    timestamps()
  end

  def changeset(project, attrs) do
    project
    |> cast(attrs, [
      :repo_name, :description, :language, :url,
      :category, :enabled, :featured, :order, :last_synced
    ])
    |> validate_required([:repo_name, :url])
    |> unique_constraint(:repo_name)
  end
end
