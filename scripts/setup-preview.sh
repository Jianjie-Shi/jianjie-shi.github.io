#!/usr/bin/env bash
set -euo pipefail
project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export GEM_HOME="$project_dir/local/gems"
export GEM_PATH="$GEM_HOME"
export GEM_SPEC_CACHE="$project_dir/local/gem-cache"
export BUNDLE_USER_HOME="$project_dir/local/bundle-user"
export BUNDLE_APP_CONFIG="$project_dir/local/bundle-config"
export BUNDLE_GEMFILE="$project_dir/Gemfile.preview"
export BUNDLE_TIMEOUT=15
mkdir -p "$GEM_HOME" "$GEM_SPEC_CACHE" "$BUNDLE_APP_CONFIG"

# Apple's Ruby may point to a newer SDK whose architecture headers do not match.
# Select an installed matching SDK for this process without changing system settings.
ruby_arch_headers="$(ruby -rrbconfig -e 'print RbConfig::CONFIG["rubyarchhdrdir"]')"
if [[ "$ruby_arch_headers" == */System/Library/Frameworks/Ruby.framework/* ]] && [ ! -f "$ruby_arch_headers/ruby/config.h" ]; then
  for sdk_dir in /Library/Developer/CommandLineTools/SDKs/MacOSX*.sdk; do
    if [ -f "$sdk_dir/System/${ruby_arch_headers#*/System/}/ruby/config.h" ]; then
      export SDKROOT="$sdk_dir"
      break
    fi
  done
fi

mirror_url="${PREVIEW_GEM_MIRROR:-https://mirrors.ustc.edu.cn/rubygems/}"
if [ ! -f "$GEM_HOME/bin/bundle" ]; then
  curl --fail --location --connect-timeout 10 --max-time 120 "${mirror_url%/}/gems/bundler-2.4.22.gem" -o local/bundler-2.4.22.gem
  gem install --local local/bundler-2.4.22.gem --no-document
fi
ruby "$GEM_HOME/bin/bundle" config set --local mirror.https://rubygems.org "$mirror_url"
# This mirror's compact index redirects to RubyGems; use its cached full index.
ruby "$GEM_HOME/bin/bundle" install --full-index --jobs 4 --retry 1
