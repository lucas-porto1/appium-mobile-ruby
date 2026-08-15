# frozen_string_literal: true

Given('I open the alert dialogs screen') do
  @alert_dialogs = home_screen.open_alert_dialogs
end

When('I open the confirmation alert') do
  @alert_dialogs.open_confirm_dialog
end

Then('the alert message should contain {string}') do |message|
  expect(@alert_dialogs.alert_message).to include(message)
end

When('I confirm the alert') do
  @alert_dialogs.confirm_alert
end

Then('the confirmation alert should be closed') do
  expect { driver.switch_to.alert }.to raise_error(Selenium::WebDriver::Error::NoSuchAlertError)
end
