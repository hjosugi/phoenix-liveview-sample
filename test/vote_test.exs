defmodule Poll.VoteTest do
  use ExUnit.Case, async: true
  import Phoenix.ConnTest

  @endpoint Poll.Endpoint

  test "the route renders the empty poll and the interactive button" do
    response = build_conn() |> get("/") |> html_response(200)
    assert response =~ "0 票"
    assert response =~ ~s(phx-click="vote")
  end
end
