Feature: The interactive parts of the app and its page handling
  As the owner of the app
  I want its interactive parts to answer, its links and forms to change the page in place and its streamed pages to end
  So that a build whose interactive parts do not start is caught

  # Placed by the workspace's testing setup in a Blazor Web App built with --install: it is yours to change.
  # /counter and /weather are the template's pages; /order (an interactive form) and /contact (a form rendered on the
  # server only) are the pages --install adds.

  @critical
  Scenario: A click on an interactive part counts once the part has started
    Given I am on "/counter"
    When I wait for the page to be interactive
    And I press "Click me"
    Then I should see "Current count: 1"

  Scenario: The links of the app change the page without a full page load, and a streamed page ends
    Given I am on "/"
    And the page should have finished loading
    When I click "Weather"
    Then the page should have changed without a full page load
    And the page should have no interactive parts
    And I should see "Summary"
    And the page "/weather" should stream its content

  Scenario: A form rendered on the server is sent without a full page load
    Given I am on "/contact"
    And the page should have finished loading
    When I fill in "Name" with "Ada"
    And I fill in "Message" with "A message from the test suite."
    And I press "Send"
    Then the page should have changed without a full page load
    And I should see "Thank you, Ada. Your message was sent."

  Scenario: An interactive form checks its fields and is sent when they are valid
    Given I am on "/order"
    And the page should be interactive
    When I fill in "Name" with "Al"
    And I press "Place order"
    Then the "Name" field should be marked as invalid
    When I fill in "Name" with "Ada"
    And I fill in "Quantity" with "3"
    And I select "Large" from "Size"
    And I press "Place order"
    Then I should see "Order placed: 3 x Large for Ada."
    And I should not see the unhandled error notice
