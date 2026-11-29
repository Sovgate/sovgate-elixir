defmodule Sovgate.MixProject do
  use Mix.Project

  def project do
    [
      app: :sovgate,
      version: "0.0.1",
      elixir: "~> 1.14",
      description:
        "Official Sovgate Elixir SDK. Coming soon. This first release reads a Sovgate API key's kind and mode.",
      package: [
        licenses: ["MIT"],
        links: %{
          "Website" => "https://sovgate.com",
          "GitHub" => "https://github.com/Sovgate/sovgate-elixir"
        }
      ],
      deps: []
    ]
  end

  def application do
    [extra_applications: []]
  end
end
