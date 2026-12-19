Feature: The interactive parts of a Blazor Web App

  Scenario: A click counts once the part has started
    Given I am on "/counter"
    When I wait for the page to be interactive
    And I press "Click me"
    Then I should see "Current count: 1"

  Scenario: A link changes the page without a full page load, and the page streams its content
    Given I am on "/"
    And the page should have finished loading
    When I click "Weather"
    Then the page should have changed without a full page load
    And the page should have no interactive parts
    And the page "/weather" should show "Loading..." while its content streams

  @live-connection
  Scenario: The page gets its live connection back and keeps its state
    Given I am on "/counter"
    And the page should be interactive
    When I press "Click me"
    And the live connection to the server drops
    Then I should see the reconnect dialog
    And the page should be connected again
    And I should see "Current count: 1"
