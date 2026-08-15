# frozen_string_literal: true

class BaseScreen
  def initialize(driver, timeout)
    @driver = driver
    @timeout = timeout
    @wait = Selenium::WebDriver::Wait.new(timeout: timeout)
  end

  private

  attr_reader :driver, :timeout, :wait

  def visible(locator)
    wait.until do
      element = driver.find_element(*locator)
      element if element.displayed?
    rescue Selenium::WebDriver::Error::NoSuchElementError,
           Selenium::WebDriver::Error::StaleElementReferenceError
      nil
    end
  end

  def tap(locator)
    element = wait.until do
      candidate = visible(locator)
      candidate if candidate.enabled?
    end

    element.click
  end

  def alert
    wait.until do
      driver.switch_to.alert
    rescue Selenium::WebDriver::Error::NoSuchAlertError
      nil
    end
  end

  def alert_present?
    driver.switch_to.alert
    true
  rescue Selenium::WebDriver::Error::NoSuchAlertError
    false
  end
end
