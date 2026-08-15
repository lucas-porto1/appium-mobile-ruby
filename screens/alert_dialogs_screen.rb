# frozen_string_literal: true

class AlertDialogsScreen < BaseScreen
  def open_confirm_dialog
    tap([:accessibility_id, 'OK Cancel dialog with a message'])
  end

  def alert_message
    alert.text
  end

  def confirm_alert
    alert.accept
  end

  def wait_until_alert_is_closed
    wait.until { !alert_present? }
  end
end
