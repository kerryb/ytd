defmodule YTD.Repo.Migrations.AddSelectedActivityTypeAndSelectedUnitToUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :selected_activity_type, :text, null: false, default: "Run"
      add :selected_unit, :text, null: false, default: "miles"
    end
  end
end
