require_relative "boot"

require "active_support/core_ext/string/starts_ends_with"
require "rails"
require "action_controller/railtie"
require "action_view/railtie"
require "propshaft"
require "propshaft/railtie"

Bundler.require(*Rails.groups)

module BlogRails
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[assets tasks]) if config.respond_to?(:autoload_lib)
    config.generators.system_tests = nil
    config.secret_key_base = ENV.fetch("SECRET_KEY_BASE", "development-secret-key-base-for-blog-rails-homepage")
  end
end
