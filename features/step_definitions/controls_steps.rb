# frozen_string_literal: true

Given('I open the light theme controls screen') do
  @controls = home_screen.open_light_theme_controls
end

When('I enter {string} in the text field') do |text|
  @controls.enter_text(text)
end

Then('the text field should display {string}') do |text|
  expect(@controls.entered_text).to eq(text)
end

Then('the first checkbox should not be selected') do
  expect(@controls.first_checkbox_checked?).to be(false)
end

When('I select the first checkbox') do
  @controls.toggle_first_checkbox
end

Then('the first checkbox should be selected') do
  expect(@controls.first_checkbox_checked?).to be(true)
end
