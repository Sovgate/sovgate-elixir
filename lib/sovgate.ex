defmodule Sovgate do
  @moduledoc """
  Official Sovgate Elixir SDK. Coming soon.

  This first release reads a Sovgate API key: which kind it is and which mode
  it works in.
  """

  @typedoc "The kind of a Sovgate API key: publishable (`sov_pk_…`), secret (`sov_sk_…`) or restricted (`sov_rk_…`)."
  @type kind :: :publishable | :secret | :restricted

  @typedoc "The mode a key works in: real payments or test payments only."
  @type mode :: :live | :test

  @doc """
  Reads a key's kind and mode from its prefix, or `:error` when it isn't a
  Sovgate API key.

      iex> Sovgate.parse_key("sov_sk_test_123")
      {:ok, {:secret, :test}}

      iex> Sovgate.parse_key("not_a_key")
      :error
  """
  @spec parse_key(term()) :: {:ok, {kind(), mode()}} | :error
  def parse_key("sov_" <> rest) do
    with {:ok, kind, rest} <- kind(rest),
         {:ok, mode, value} <- mode(rest),
         true <- value != "" do
      {:ok, {kind, mode}}
    else
      _ -> :error
    end
  end

  def parse_key(_key), do: :error

  defp kind("pk_" <> rest), do: {:ok, :publishable, rest}
  defp kind("sk_" <> rest), do: {:ok, :secret, rest}
  defp kind("rk_" <> rest), do: {:ok, :restricted, rest}
  defp kind(_rest), do: :error

  defp mode("live_" <> value), do: {:ok, :live, value}
  defp mode("test_" <> value), do: {:ok, :test, value}
  defp mode(_rest), do: :error
end
