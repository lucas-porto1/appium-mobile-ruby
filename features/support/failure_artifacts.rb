# frozen_string_literal: true

module FailureArtifacts
  def capture_failure_artifacts(scenario)
    directory = File.join(PROJECT_ROOT, 'reports', 'failure-artifacts')
    FileUtils.mkdir_p(directory)
    artifact_name = unique_artifact_name(scenario)

    capture_screenshot(directory, artifact_name)
    capture_page_source(directory, artifact_name)
  end

  private

  def unique_artifact_name(scenario)
    scenario_name = scenario.name.gsub(/[^0-9A-Za-z]+/, '-').downcase.gsub(/^-|-$/, '')
    scenario_name = 'failed-scenario' if scenario_name.empty?
    timestamp = Time.now.utc.strftime('%Y%m%d-%H%M%S-%L')

    "#{scenario_name}-#{timestamp}"
  end

  def capture_screenshot(directory, artifact_name)
    path = File.join(directory, "#{artifact_name}.png")
    driver.save_screenshot(path)
    attach(File.binread(path), 'image/png', File.basename(path))
  rescue StandardError => e
    warn "Unable to capture failure screenshot: #{e.message}"
  end

  def capture_page_source(directory, artifact_name)
    path = File.join(directory, "#{artifact_name}.xml")
    File.write(path, driver.page_source)
    attach(File.read(path), 'text/xml', File.basename(path))
  rescue StandardError => e
    warn "Unable to capture failure page source: #{e.message}"
  end
end
