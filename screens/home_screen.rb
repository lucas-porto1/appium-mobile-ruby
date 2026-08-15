# frozen_string_literal: true

class HomeScreen < BaseScreen
  def open_alert_dialogs
    tap([:accessibility_id, 'App'])
    tap([:accessibility_id, 'Alert Dialogs'])
    AlertDialogsScreen.new(driver, timeout)
  end

  def open_light_theme_controls
    tap([:accessibility_id, 'Views'])
    tap([:accessibility_id, 'Controls'])
    tap([:accessibility_id, '1. Light Theme'])
    ControlsScreen.new(driver, timeout)
  end

  def open_drag_and_drop
    tap([:accessibility_id, 'Views'])
    tap([:accessibility_id, 'Drag and Drop'])
    DragAndDropScreen.new(driver, timeout)
  end
end
