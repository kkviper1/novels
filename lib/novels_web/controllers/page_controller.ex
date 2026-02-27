defmodule NovelsWeb.PageController do
  use NovelsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
