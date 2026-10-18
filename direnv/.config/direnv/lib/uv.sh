use_uv() {
  local pyver="${1:-3.11}"

  if ! command -v uv >/dev/null 2>&1; then
    echo "ERROR: uv not installed" >&2
    return 1
  fi

  # local profile_dir
  # profile_dir="$(direnv_layout_dir)"
  # local venv_path="${profile_dir}/.venv"
  # export UV_PROJECT_ENVIRONMENT="$venv_path"

  #if [ ! -d "$venv_path" ]; then
  if [ ! -d .venv ]; then
    #uv venv --python "$pyver" "$venv_path"
    uv venv --python "$pyver"
  fi

  # PATH_add "{$venv_path}/bin"
  PATH_add ".venv/bin"
  # export VIRTUAL_ENV="$venv_path"
  export VIRTUAL_ENV="$PWD/.venv"

  watch_file pyproject.toml
  watch_file uv.lock

  if [ -f uv.lock ]; then
    uv sync --frozen || uv sync
  else
    uv sync
  fi

  dotenv_if_exists
}
