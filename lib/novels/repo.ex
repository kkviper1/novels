defmodule Novels.Repo do
  use Ecto.Repo,
    otp_app: :novels,
    adapter: Ecto.Adapters.SQLite3
end
