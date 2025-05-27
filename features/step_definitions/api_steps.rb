include Rack::Test::Methods

def app
  Rails.application
end

# Store the last response
$response = nil

Given("a todo exists with title {string}") do |title|
  Todo.create!(title: title, completed: false)
end

When("I send a POST request to {string} with:") do |path, table|
  todo_data = table.rows_hash.transform_values { |v| v == "true" ? true : v == "false" ? false : v }
  payload = { todo: todo_data }
  $response = post(path, payload)
end

When("I send a PATCH request to {string} with:") do |path, table|
  todo_data = table.rows_hash.transform_values { |v| v == "true" ? true : v == "false" ? false : v }
  payload = { todo: todo_data }
  $response = patch(path, payload)
end

When("I send a GET request to {string}") do |path|
  $response = get(path)
end

When("I send a DELETE request to {string}") do |path|
  $response = delete(path)
end

Then("the response status should be {int}") do |status_code|
  expect($response.status).to eq(status_code)
end

Then("the response should contain {string}") do |text|
  expect($response.body).to include(text)
end
