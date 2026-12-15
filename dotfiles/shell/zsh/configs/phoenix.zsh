command -v elixir >/dev/null 2>&1 || return 0

# Phoenix Development Aliases and Configuration

# docker compose for the aliases below. Plain `docker compose` unless you
# name a dev env file: set MACLIFT_COMPOSE_ENV_FILE (in ~/.zshrc.local) to a
# path relative to the project, e.g. config/.env.dev, and in each project
# that has that file the aliases pass `--env-file <it>`. Projects without
# it, and anyone who doesn't set the variable, get plain `docker compose`.
# Compose's own COMPOSE_ENV_FILES, when set, takes precedence.
px_compose() {
  local env_file=${MACLIFT_COMPOSE_ENV_FILE:-}
  if [[ -z ${COMPOSE_ENV_FILES:-} && -n $env_file && -f $env_file ]]; then
    docker compose --env-file "$env_file" "$@"
  else
    docker compose "$@"
  fi
}

# Docker-based development aliases
alias docker.up="px_compose up -d"
alias docker.down="px_compose down"
alias docker.restart="px_compose restart"
alias docker.logs="px_compose logs -f"
alias docker.psql="px_compose exec postgres psql -U postgres"

# Database management (with Docker)
alias db.setup="px_compose up -d && mix ecto.setup"
alias db.reset="mix ecto.reset"
alias db.migrate="mix ecto.migrate"
alias db.rollback="mix ecto.rollback"
alias db.shell="px_compose exec postgres psql -U postgres"

# Phoenix server shortcuts
alias pxs="px_compose up -d && mix phx.server"
alias pxsd="px_compose up -d && iex -S mix phx.server"

# Mix shortcuts
alias mc="mix compile"
alias mcredo="mix credo --strict"
alias mf="mix format"
alias mt="mix test"
alias mtw="mix test.watch"

# IEx helpers
alias iex="iex -S mix"

# Phoenix generators shortcuts
alias mg="mix phx.gen"
alias mgs="mix phx.gen.schema"
alias mgc="mix phx.gen.context"
alias mgh="mix phx.gen.html"
alias mgj="mix phx.gen.json"
alias mgl="mix phx.gen.live"

# Deployment helpers
alias deploy.check="mix format --check-formatted && mix credo --strict && mix test"
alias deploy.assets="mix assets.deploy"
