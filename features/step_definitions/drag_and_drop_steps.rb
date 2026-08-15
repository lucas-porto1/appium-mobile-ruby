# frozen_string_literal: true

Given('I open the drag and drop screen') do
  @drag_and_drop = home_screen.open_drag_and_drop
end

When('I drag the first dot to the second dot') do
  @drag_and_drop.drag_first_dot_to_second
end

Then('the drag result should be {string}') do |message|
  expect(@drag_and_drop.result_message).to eq(message)
end
