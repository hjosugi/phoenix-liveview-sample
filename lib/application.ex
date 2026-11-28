defmodule Poll.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [{Phoenix.PubSub, name: Poll.PubSub}, Poll.Endpoint]
    Supervisor.start_link(children, strategy: :one_for_one)
  end
end
