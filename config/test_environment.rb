# frozen_string_literal: true

require 'dotenv/load'

class TestEnvironment
  ROOT = Pathname.new(__dir__).join('..').expand_path

  attr_reader :app_activity, :app_package, :app_path, :appium_server_url, :device_name,
              :device_udid, :element_timeout, :new_command_timeout

  def initialize
    @appium_server_url = ENV.fetch('APPIUM_SERVER_URL', 'http://127.0.0.1:4723')
    @device_name = ENV.fetch('ANDROID_DEVICE_NAME', 'Android Emulator')
    @device_udid = ENV.fetch('ANDROID_UDID', nil)
    @app_path = resolve_app_path(ENV.fetch('APP_PATH', 'apps/ApiDemos-debug.apk'))
    @app_package = ENV.fetch('ANDROID_APP_PACKAGE', 'io.appium.android.apis')
    @app_activity = ENV.fetch('ANDROID_APP_ACTIVITY', 'io.appium.android.apis.ApiDemos')
    @element_timeout = positive_integer('ELEMENT_TIMEOUT_SECONDS', 15)
    @new_command_timeout = positive_integer('NEW_COMMAND_TIMEOUT_SECONDS', 120)
  end

  def validate!
    return if app_path.file?

    raise "Application not found at #{app_path}. Run `npm run setup:app` first."
  end

  private

  def resolve_app_path(path)
    candidate = Pathname.new(path)
    candidate.absolute? ? candidate : ROOT.join(candidate).expand_path
  end

  def positive_integer(name, default)
    value = Integer(ENV.fetch(name, default.to_s), 10)
    return value if value.positive?

    raise ArgumentError, "#{name} must be a positive integer."
  rescue ArgumentError
    raise ArgumentError, "#{name} must be a positive integer."
  end
end
