# frozen_string_literal: true

Before do
  start_mobile_session
end

After do |scenario|
  if scenario.failed? && driver
    artifacts_directory = File.join(PROJECT_ROOT, 'reports', 'failure-artifacts')
    FileUtils.mkdir_p(artifacts_directory)
    name = scenario.name.gsub(/[^0-9A-Za-z]+/, '-').downcase.gsub(/^-|-$/, '')

    screenshot_path = File.join(artifacts_directory, "#{name}.png")
    source_path = File.join(artifacts_directory, "#{name}.xml")

    driver.save_screenshot(screenshot_path)
    File.write(source_path, driver.page_source)
    attach(File.binread(screenshot_path), 'image/png', File.basename(screenshot_path))
    attach(File.read(source_path), 'text/xml', File.basename(source_path))
  end
ensure
  stop_mobile_session
end
