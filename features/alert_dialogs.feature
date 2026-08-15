Feature: Native alert dialogs
  As a mobile user
  I want to interact with native alerts
  So that I can confirm important actions

  Scenario: Confirm a native Android alert
    Given I open the alert dialogs screen
    When I open the confirmation alert
    Then the alert message should contain "Lorem ipsum"
    When I confirm the alert
    Then the confirmation alert should be closed
