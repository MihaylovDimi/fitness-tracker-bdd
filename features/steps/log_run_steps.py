"""Step definitions for the Log a Run feature."""
from behave import given, when, then


@given("the tracker is open")
def step_tracker_open(context):
    context.total_distance = 0.0


@when('I enter "{distance}" as the distance')
def step_enter_distance(context, distance):
    context.total_distance += float(distance)


@then('the total distance should update to "{expected}"')
def step_check_total(context, expected):
    assert context.total_distance == float(expected), (
        f"Expected {expected}, got {context.total_distance}"
    )
