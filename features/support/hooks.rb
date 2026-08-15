# frozen_string_literal: true

Before do
  start_mobile_session
end

After do |scenario|
  capture_failure_artifacts(scenario) if scenario.failed? && driver
ensure
  stop_mobile_session
end
