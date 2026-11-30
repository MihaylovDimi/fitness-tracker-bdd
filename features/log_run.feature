Feature: Log a Run
  As a runner
  I want to log the distance of each run
  So that I can see my total distance

  Scenario Outline: Record a run of <distance> km
    Given the tracker is open
    When I enter "<distance>" as the distance
    Then the total distance should update to "<total>"

    Examples:
      | distance | total |
      | 5        | 5     |
      | 10       | 10    |
      | 42.2     | 42.2  |
      | 0        | 0     |
