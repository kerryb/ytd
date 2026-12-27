defmodule YTD.Users.Tokens do
  @moduledoc """
  Context to handle update of expired tokens from Strava. Separated out from
  `YTD.Users` as its own boundary so we can enforce that this is the only
  access from the `YTD.Strava` context to User functions.
  """

  use Boundary, top_level?: true, deps: [Ecto, YTD.{Repo, Users}]

  alias YTD.Repo
  alias YTD.Users.UpdateTokens
  alias YTD.Users.User

  @spec update_user_tokens(
          user :: User.t(),
          client :: OAuth2.Client.t()
        ) :: :ok
  def update_user_tokens(user, client) do
    access_token = JSON.decode!(client.token.access_token)

    {:ok, _result} =
      user
      |> UpdateTokens.call(Map.fetch!(access_token, "access_token"), Map.fetch!(access_token, "refresh_token"))
      |> Repo.transaction()

    :ok
  end
end
