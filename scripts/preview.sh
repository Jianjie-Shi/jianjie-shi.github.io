#!/usr/bin/env bash
set -euo pipefail
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
export BUNDLE_GEMFILE="$project_dir/Gemfile.preview"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
if [ -f "$project_dir/local/gems/bin/bundle" ]; then
  export GEM_HOME="$project_dir/local/gems"
  export GEM_PATH="$project_dir/local/gems"
  export GEM_SPEC_CACHE="$project_dir/local/gem-cache"
  export BUNDLE_USER_HOME="$project_dir/local/bundle-user"
  export BUNDLE_APP_CONFIG="$project_dir/local/bundle-config"
  bundle_command=(ruby "$project_dir/local/gems/bin/bundle")
else
  bundle_command=(bundle)
fi
if [ "${1:-serve}" = "build" ]; then
  exec "${bundle_command[@]}" exec jekyll build --safe
fi
mkdir -p local
cat > local/preview.yml <<'YAML'
url: "http://127.0.0.1:4000"
baseurl: ""
YAML
exec "${bundle_command[@]}" exec jekyll serve --safe --force_polling --config _config.yml,local/preview.yml --host 127.0.0.1 --port 4000
