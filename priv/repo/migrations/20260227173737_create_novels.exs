defmodule Novels.Repo.Migrations.CreateNovels do
  use Ecto.Migration

  def change do
    create table(:novels) do
      add :title, :string, null: false
      add :slug, :string, null: false
      add :description, :text
      add :author, :string
      add :thumbnail, :string
      add :directory, :string, null: false, comment: "Subdirectory path under public/novels"
      add :genre, :string
      add :release_date, :date
      add :is_active, :boolean, default: true, null: false
      add :display_order, :integer, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:novels, [:slug])
    create index(:novels, [:is_active])
    create index(:novels, [:display_order])
  end
end
