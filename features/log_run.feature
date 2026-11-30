Feature: Log a Run
  As a runner
  I want to log the distance of each run
  So that I can see my total distance

  Scenario: Record a successful 5 km run
    Given the tracker is open
    When I enter "5" as the distance
    Then the total distance should update to "5"
