Feature: Todo API CRUD operations

  Scenario: Create a new todo
    When I send a POST request to "/todos" with:
      | title     | Test todo |
      | completed | false     |
    Then the response status should be 201
    And the response should contain "Test todo"

  Scenario: Get all todos
  Given a todo exists with title "Test todo"
  When I send a GET request to "/todos"
  Then the response status should be 200
  And the response should contain "Test todo"

  Scenario: Update a todo
    Given a todo exists with title "Update me"
    When I send a PATCH request to "/todos/1" with:
      | completed | true |
    Then the response status should be 200
    And the response should contain "true"

  Scenario: Delete a todo
    Given a todo exists with title "Delete me"
    When I send a DELETE request to "/todos/1"
    Then the response status should be 204
