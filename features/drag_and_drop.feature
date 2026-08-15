Feature: Drag and drop gesture
  As a mobile user
  I want to move an element with a touch gesture
  So that I can interact with draggable content

  Scenario: Drag the first dot to the second dot
    Given I open the drag and drop screen
    When I drag the first dot to the second dot
    Then the drag result should be "Dropped!"
