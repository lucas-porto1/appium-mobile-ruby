# frozen_string_literal: true

require 'appium_lib_core'

module DriverFactory
  module_function

  def create(environment)
    environment.validate!

    Appium::Core.for(
      capabilities: capabilities(environment),
      appium_lib: {
        server_url: environment.appium_server_url,
        direct_connect: false,
        wait: environment.element_timeout
      }
    ).start_driver
  end

  def capabilities(environment)
    {
      platformName: 'Android',
      automationName: 'UiAutomator2',
      deviceName: environment.device_name,
      udid: environment.device_udid,
      app: environment.app_path.to_s,
      appPackage: environment.app_package,
      appActivity: environment.app_activity,
      appWaitActivity: environment.app_activity,
      autoGrantPermissions: true,
      noReset: false,
      newCommandTimeout: environment.new_command_timeout
    }.compact
  end
end
