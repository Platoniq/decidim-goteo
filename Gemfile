# frozen_string_literal: true

source "https://rubygems.org"

DECIDIM_VERSION = "0.31.9"

ruby RUBY_VERSION

gem "decidim", DECIDIM_VERSION
# gem "decidim-conferences", DECIDIM_VERSION
# gem "decidim-consultations", DECIDIM_VERSION
# gem "decidim-initiatives", DECIDIM_VERSION
# gem "decidim-templates", DECIDIM_VERSION

# Platoniq modules on their tested Decidim 0.31.9 branches (switch to
# release/0.31-stable once those branches exist)
gem "decidim-alternative_landing", git: "https://github.com/Platoniq/decidim-module-alternative_landing", branch: "deps/decidim-0.31"
gem "decidim-decidim_awesome", git: "https://github.com/decidim-ice/decidim-module-decidim_awesome", branch: "release/0.31-stable"
gem "decidim-goteo_oauth", git: "https://github.com/Platoniq/decidim-module-goteo_oauth", branch: "deps/decidim-0.31"
gem "decidim-social_crowdfunding", git: "https://github.com/Platoniq/decidim-module-social_crowdfunding", branch: "deps/decidim-0.31"
# Platoniq's fork of gencat/decidim-module-stratified_sortitions, Decidim 0.31.9 line
gem "decidim-stratified_sortitions", git: "https://github.com/Platoniq/decidim-module-stratified_sortitions", branch: "deps/decidim-0.31.9"
gem "decidim-term_customizer", github: "openpoke/decidim-module-term_customizer", branch: "release/0.31-stable"

# ⚠️ MODULES UNDER DEVELOPMENT
# gem "decidim-peertube", git: "https://github.com/Platoniq/decidim-module-peertube", branch: "main"

gem "appsignal"

gem "bootsnap", "~> 1.3"

gem "puma", ">= 5.0.0"
gem "rack-attack", "~> 6.7"

gem "faker"

gem "wicked_pdf", "~> 2.1"

gem "sidekiq"

group :development, :test do
  gem "byebug", "~> 11.0", platform: :mri
  gem "rubocop-faker"

  gem "brakeman"
  gem "decidim-dev", DECIDIM_VERSION
end

group :development do
  gem "letter_opener_web", "~> 2.0"
  gem "listen", "~> 3.1"
  gem "web-console", "~> 4.2"

  gem "capistrano", "~> 3.14"
  gem "capistrano-bundler"
  gem "capistrano-passenger"
  gem "capistrano-rails"
  gem "capistrano-rails-console"
  gem "capistrano-rbenv"
  gem "capistrano-sidekiq"

  # Capistrano talks SSH through net-ssh, which cannot read ed25519 keys without
  # these. ed25519 is the default key type for modern ssh-keygen, so without them
  # `cap production deploy` aborts at rbenv:validate with
  # "unsupported key type `ssh-ed25519'" before it connects.
  gem "bcrypt_pbkdf", ">= 1.0", "< 2.0"
  gem "ed25519", ">= 1.2", "< 2.0"
end

group :production do
  gem "aws-sdk-s3", require: false
  gem "figaro", "~> 1.2"
  gem "whenever"
end
