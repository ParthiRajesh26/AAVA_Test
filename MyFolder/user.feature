Feature: User management
  As an admin
  I want to manage users in the system
  So that I can control access and permissions

  Scenario: Create a new user
    Given I am logged in as an admin
    When I create a new user with valid details
    Then the user should be created successfully
    And the user should receive a welcome email

  Scenario: Prevent duplicate user creation
    Given a user with email "user@example.com" already exists
    When I attempt to create another user with the same email
    Then I should see an error message "User already exists"
    And the user should not be created
