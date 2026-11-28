defmodule Poll.MixProject do
  use Mix.Project

  def project do
    [app: :poll, version: "0.1.0", elixir: "~> 1.20", deps: deps()]
  end

  def application do
    [extra_applications: [:logger, :crypto], mod: {Poll.Application, []}]
  end

  defp deps do
    [
      {:phoenix, "~> 1.8.17"},
      {:phoenix_live_view, "~> 1.2.15"},
      {:bandit, "~> 1.15"},
      {:jason, "~> 1.4"}
    ]
  end
end
