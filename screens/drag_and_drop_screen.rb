# frozen_string_literal: true

class DragAndDropScreen < BaseScreen
  FIRST_DOT = [:id, 'io.appium.android.apis:id/drag_dot_1'].freeze
  SECOND_DOT = [:id, 'io.appium.android.apis:id/drag_dot_2'].freeze
  RESULT = [:id, 'io.appium.android.apis:id/drag_result_text'].freeze

  def drag_first_dot_to_second
    source = visible(FIRST_DOT).rect
    target = visible(SECOND_DOT).rect

    driver.execute_script('mobile: dragGesture', {
                            startX: center_x(source),
                            startY: center_y(source),
                            endX: center_x(target),
                            endY: center_y(target),
                            speed: 800
                          })
  end

  def result_message
    visible(RESULT).text
  end

  private

  def center_x(rect)
    rect.x + (rect.width / 2)
  end

  def center_y(rect)
    rect.y + (rect.height / 2)
  end
end
