Feature: Native form controls
  As a mobile user
  I want to interact with form controls
  So that I can provide information and select options

  Scenario: Fill a text field and select a checkbox
    Given I open the light theme controls screen
    When I enter "Lucas Porto" in the text field
    Then the text field should display "Lucas Porto"
    And the first checkbox should not be selected
    When I select the first checkbox
    Then the first checkbox should be selected
