require_relative "boot"

require "rails"
require "action_controller/railtie"

Bundler.require(*Rails.groups)

module PacmanBackend
  class Application < Rails::Application
    config.load_defaults 7.1
    config.api_only = true
    config.eager_load = ENV["RAILS_ENV"] == "production"
    config.logger = ActiveSupport::Logger.new($stdout)
    config.log_level = :info
  end
end
