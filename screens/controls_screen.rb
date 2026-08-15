# frozen_string_literal: true

class ControlsScreen < BaseScreen
  TEXT_FIELD = [:id, 'io.appium.android.apis:id/edit'].freeze
  FIRST_CHECKBOX = [:id, 'io.appium.android.apis:id/check1'].freeze

  def enter_text(text)
    text_field = visible(TEXT_FIELD)
    text_field.clear
    text_field.send_keys(text)
  end

  def entered_text
    visible(TEXT_FIELD).text
  end

  def toggle_first_checkbox
    tap(FIRST_CHECKBOX)
  end

  def first_checkbox_checked?
    visible(FIRST_CHECKBOX).attribute('checked') == 'true'
  end
end
