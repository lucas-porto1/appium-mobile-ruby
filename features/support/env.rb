# frozen_string_literal: true

require 'fileutils'
require 'rspec/expectations'

PROJECT_ROOT = File.expand_path('../..', __dir__)
$LOAD_PATH.unshift(PROJECT_ROOT) unless $LOAD_PATH.include?(PROJECT_ROOT)

require 'config/test_environment'
require 'driver/driver_factory'
require 'screens/base_screen'
require 'screens/alert_dialogs_screen'
require 'screens/controls_screen'
require 'screens/drag_and_drop_screen'
require 'screens/home_screen'

require_relative 'application_ready'
require_relative 'failure_artifacts'
require_relative 'mobile_world'

World(MobileWorld)
World(FailureArtifacts)
World(RSpec::Matchers)
