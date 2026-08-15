# frozen_string_literal: true

module MobileWorld
  include ApplicationReady

  attr_reader :driver

  def start_mobile_session
    @environment = TestEnvironment.new
    @driver = DriverFactory.create(@environment)
    wait_for_application(@environment)
  end

  def stop_mobile_session
    driver&.quit
  ensure
    @driver = nil
    @home_screen = nil
  end

  def home_screen
    @home_screen ||= HomeScreen.new(driver, @environment.element_timeout)
  end
end
