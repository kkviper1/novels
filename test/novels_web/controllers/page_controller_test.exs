defmodule NovelsWeb.GalleryLiveTest do
  use NovelsWeb.ConnCase

  test "GET / loads the gallery", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Novel Library"
    assert html_response(conn, 200) =~ "Explore our collection of interactive visual novels"
  end
end
