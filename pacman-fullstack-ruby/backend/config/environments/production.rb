Rails.application.configure do
  config.cache_classes = true
  config.eager_load = true
  config.consider_all_requests_local = false
  config.action_controller.perform_caching = true
  config.log_level = :info
  config.force_ssl = false
  config.require_master_key = false
  config.active_support.report_deprecations = false
end
