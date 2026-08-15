# frozen_string_literal: true

module ApplicationReady
  HOME_ELEMENT = [:accessibility_id, 'App'].freeze
  STARTUP_DIALOG_BUTTONS = [
    [:id, 'com.android.permissioncontroller:id/permission_allow_button'],
    [:id, 'com.android.permissioncontroller:id/permission_allow_foreground_only_button'],
    [:uiautomator, 'new UiSelector().resourceId("android:id/aerr_wait").packageName("android")']
  ].freeze

  def wait_for_application(environment)
    wait = Selenium::WebDriver::Wait.new(timeout: environment.element_timeout)

    wait.until do
      next true if displayed?(HOME_ELEMENT)

      dismiss_startup_dialog
      false
    end
  end

  private

  def dismiss_startup_dialog
    button = STARTUP_DIALOG_BUTTONS.filter_map { |locator| displayed_element(locator) }.first
    button&.click
  end

  def displayed?(locator)
    !displayed_element(locator).nil?
  end

  def displayed_element(locator)
    element = driver.find_element(*locator)
    element if element.displayed?
  rescue Selenium::WebDriver::Error::NoSuchElementError,
         Selenium::WebDriver::Error::StaleElementReferenceError
    nil
  end
end
