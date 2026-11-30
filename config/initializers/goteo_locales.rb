# frozen_string_literal: true

# Kept from the old config/initializers/decidim.rb (removed with secrets.yml in
# the 0.32 upgrade): Goteo is published in Catalan, English and Spanish only.
# Without this Decidim would use its default list (or DECIDIM_AVAILABLE_LOCALES).
Decidim.configure do |config|
  config.available_locales = %w(ca en es)
end

Rails.application.config.i18n.available_locales = Decidim.available_locales
Rails.application.config.i18n.default_locale = Decidim.default_locale
