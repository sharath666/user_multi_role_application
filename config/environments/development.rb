Rails.application.configure do
  # Reload code on every request.
  config.cache_classes = false

  # Do not eager load code on boot.
  config.eager_load = false

  # Show full error reports.
  config.consider_all_requests_local = true

  # Set default URL options for Devise
  config.action_mailer.default_url_options = { host: 'localhost', port: 3000 }

  # SMTP configuration for Gmail
  config.action_mailer.delivery_method = :smtp
  config.action_mailer.smtp_settings = {
    address:              'smtp.gmail.com',
    port:                 587,
    domain:               'gmail.com',
    user_name:            'sharathnagalikar@gmail.com',
    password:             'dklfygfxvdfaguwg',  # App password (not Gmail password!)
    authentication:       'plain',
    enable_starttls_auto: true
  }
  config.action_mailer.perform_deliveries = true
  config.action_mailer.raise_delivery_errors = true

  # Enable/disable caching
  if Rails.root.join('tmp', 'caching-dev.txt').exist?
    config.action_controller.perform_caching = true
    config.cache_store = :memory_store
    config.public_file_server.headers = {
      'Cache-Control' => "public, max-age=#{2.days.to_i}"
    }
  else
    config.action_controller.perform_caching = false
    config.cache_store = :null_store
  end

  # Use Redis for cache (optional but good for Sidekiq)
  config.cache_store = :redis_cache_store, { url: "redis://localhost:6379/1" }

  # Active Storage
  config.active_storage.service = :local

  # Debugging
  config.active_support.deprecation = :log
  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true
  config.assets.debug = true
  config.assets.quiet = true

  # File watcher
  config.file_watcher = ActiveSupport::EventedFileUpdateChecker
end
