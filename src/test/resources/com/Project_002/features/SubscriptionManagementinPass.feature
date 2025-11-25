
Feature: SubscriptionManagementinPass @feature_subscription_management

Background: 
  Given the user is logged into the Passenger Application

@view_subscription_plans
Scenario Outline: Validate that a logged-in passenger can view all available subscription plans
  When I navigate to the Subscription Management screen
  Then the Subscription Management screen is displayed
  And both Weekly and Monthly plans are visible
  And each plan has a functional Buy button
  When I click on the Buy button for the Weekly plan
  Then the system redirects to the Payment Method screen
  And the correct plan details are shown
  And promotional messages are displayed if applicable
  And the UI is responsive and meets accessibility standards
  Then no errors are present in the UI

  Examples:
    |   |
    |   |

@buy-button-navigation
Scenario Outline: Validate clicking the "Buy" button redirects to Payment Method screen
  When the user clicks on the "Buy" button for the Monthly plan
  Then the user should be redirected to the Payment Method screen
  And the Payment Method screen should be displayed
  And saved card(s) should be listed
  And the "Done" button should be visible
  And the UI elements should be accessible
  And no error messages should be shown

Examples:
  | title                                           |
  | Subscription Management in Passenger Application |

@validate_payment_with_saved_card
Scenario Outline: Validate that a passenger can proceed with payment using a saved card by clicking the "Done" button
  When the user selects a saved card for payment
  And the user clicks the "Done" button
  Then the confirmation popup appears
  And the selected card is highlighted
  And the popup displays correct payment details
  And the message about not navigating back is visible
  And the payment process initiates successfully
  And the UI remains responsive throughout

  Examples:
    | No input data required |

@confirmation_popup
Scenario Outline: Validate Confirmation Popup Before Purchase
  When the user selects a saved card
  And the user clicks the "Done" button
  Then the confirmation popup appears
  And the options Yes and No are visible
  And the message prompts the user for confirmation
  And the popup prevents interaction with the background
  And the UI is accessible and usable

Examples:
  | <saved_card> |
  | Card 1      |

@validate_no_confirmation
Scenario Outline: Validate that selecting "No" cancels the purchase
  When the user selects a saved card
  And the user clicks the "Done" button
  And the user selects "No" in the confirmation popup
  Then the system cancels the purchase
  And the user is redirected back to the Subscription Management screen
  Then no purchase is processed
  And the UI remains responsive
  Then no errors are present

  Examples:
    | <saved_card> |
    | valid_card   |

@validate_payment_process
Scenario Outline: Validate payment process initiation after confirmation 
  When the user selects a saved card
  And the user clicks the "Done" button
  And the confirmation popup appears
  When the user selects "Yes"
  Then the payment process should initiate
  And the message about not navigating back should be visible
  And the UI should remain responsive

Examples:
  | No input data required |

@warning_displayed
Scenario Outline: Validate Warning is Displayed During Payment Process
  When the user selects a saved card
  And the user clicks the "Done" button
  And the user selects "Yes" in the confirmation popup
  And the user attempts to navigate back to the Subscription Management screen
  Then the warning message should be displayed
  And the payment process should not be interrupted
  And the UI should remain responsive

Examples:
  | <saved_card> |
  | Card 1       |

@successful_payment
Scenario Outline: Validate Subscription Activation Message
  When the user selects a saved card
  And the user clicks the "Done" button
  And the user selects "Yes" in the confirmation popup
  And the user completes the payment process
  Then the user should see a "Congratulations" message displayed
  And the message should confirm successful activation of the subscription
  And the UI should remain responsive

Examples:
  | placeholder |
  | valid_card  |

@active-plan-validation
Scenario Outline: Validate Active Plan Display and Button States
  And the user observes the Active Plan section
  Then the user should see the activated plan displayed
  And the user should find that other Buy buttons are disabled
  And the user confirms that the UI is responsive
  And the user validates that the plan details are correct
  And the user ensures that no error messages are shown

Examples:
  | <activated_plan> |
  | Active Plan 1    |

@free-ride-validation
Scenario Outline: Validate that a passenger receives two free rides per day with an active subscription
  When I complete the payment process successfully
  And I navigate to the ride booking screen
  And I attempt to book a ride
  Then two free rides should be available
  When I book one ride using the free ride option
  Then one free ride should remain after booking
  When I attempt to book another ride
  Then the UI should remain responsive

Examples:
  |  |
  |  |

@validate_cancelled_free_rides
Scenario Outline: Validate that cancelled free rides remain available for the same day
  When the user books two rides using the free ride option
  And the user cancels one of the booked rides
  Then the availability of free rides should remain unchanged
  When the user attempts to book another ride
  Then the user should be able to book another ride successfully
  And the cancelled ride should still be available for booking
  And the UI should remain responsive

Examples:
  | <step>                                      |
  | Complete the payment process successfully     |
  | Navigate to the ride booking screen          |
  | Book two rides using the free ride option    |
  | Cancel one of the booked rides               |
  | Check the availability of free rides         |
  | Attempt to book another ride                  |
  | Verify that the cancelled ride is still available |
  | Validate that the UI is responsive           |

@validate_email_receipt
Scenario Outline: Validate that a passenger receives an email receipt after a successful purchase of a subscription
  When the user checks the email inbox associated with the account
  Then the user should find an email receipt from the application
  When the user opens the email receipt
  Then the user should verify the details in the receipt (subscription type, amount, date)
  And the user should confirm that the email is formatted correctly
  And the user should check for any promotional messages in the email
  Then the user should validate that the UI is responsive

  Examples:
    | action              |
    | Check email inbox   |
    | Open email receipt   |
    | Verify receipt details|
    | Confirm email format  |
    | Check promotional messages|
    | Validate UI response  |

@validate_accessibility
Scenario Outline: Validate Accessibility of Subscription Management Screen
  When the user uses a screen reader to read the page content
  Then the screen reader should read the content correctly
  When the user verifies that all UI elements are labeled correctly
  Then all UI elements should be labeled appropriately
  When the user checks keyboard navigation through the screen
  Then keyboard navigation should be smooth and functional
  When the user ensures that all buttons and links are reachable via keyboard
  Then all buttons and links should be accessible via keyboard
  When the user validates that tooltips are available for all interactive elements
  Then tooltips should be available for interactive elements
  When the user confirms that the page structure is logical and easy to follow
  Then the page structure should be logical and easy to navigate
  When the user validates that the UI is responsive
  Then the UI should remain responsive

Examples:
  |  |

@validate_subscription_management_screen
Scenario Outline: Validate Subscription Management Screen Usability on Mobile
  When I open the application on a mobile device
  And I navigate to the Subscription Management screen
  Then all subscription plans should be displayed correctly
  And the Buy buttons should be functional
  And the layout should adapt to the screen size
  And the text should be readable without zooming
  And all interactive elements should be easily tappable
  Then the UI should be responsive

  Examples:
    |   |
    |   |

@invalid_payment_method
Scenario Outline: Validate Error Message for Invalid Payment Method
  When the user selects an "<card>"
  And the user clicks the "Done" button
  Then the system should process the payment attempt
  And an error message should be displayed
  And the error message indicates the issue with the payment method
  And the user should remain on the Payment Method screen
  And the UI should remain responsive
  And the error message should be clear and actionable

  Examples:
    | card                          |
    | invalid or expired saved card |

@network_failure_error
Scenario Outline: Validate Error Message During Payment Process
  When the user selects a valid saved card
  And the user clicks the "Done" button
  And a network failure is simulated during the payment process
  Then an error message is displayed indicating the network issue
  And the user remains on the Payment Method screen
  And the UI remains responsive

Examples:
  | <saved_card> |
  | valid_card   |

@server-error
Scenario Outline: Validate Error Message During Payment Process
  Given the user selects a valid saved card
  When the user clicks the "Done" button
  And a server error is simulated during the payment process
  Then an error message should be displayed indicating the server issue
  And the user should remain on the Payment Method screen
  And the UI should remain responsive
  And the error message should be clear and actionable

  Examples:
    |   |
    |   |

@invalid_card_details
Scenario Outline: Validate Error Message for Invalid Card Details
  Given the user selects a saved card
  When the user edits the card details to "<card_number>", "<expiration_date>", "<cvv>", "<cardholder_name>"
  And the user clicks the "Done" button
  Then the system should display an error message indicating the invalid card details
  And the user remains on the Payment Method screen
  And the UI remains responsive

  Examples:
    | card_number        | expiration_date | cvv | cardholder_name |
    | 1234 5678 9012 3456 | 12/20           | 123 | John Doe       |

@expired_card_error
Scenario Outline: Validate that an appropriate error message is displayed if the user selects an expired card for payment
  When the user selects an expired saved card
  And the user clicks the "Done" button
  Then the system should process the payment attempt
  And the user should observe an error message indicating the card is expired
  And the user should remain on the Payment Method screen
  And the UI should remain responsive
  And the error message should be clear and actionable

  Examples:
    | <expired_card> |
    | expired_card_1 |

  @active_subscription_error
  Scenario Outline: Validate Active Subscription Error
    When the user navigates to the Subscription Management screen
    And the user clicks the "Buy" button for the same subscription plan
    Then an error message should be displayed indicating the subscription is already active
    And the user remains on the Subscription Management screen
    And the UI remains responsive
    And the error message is clear and actionable

  Examples:
    | title                                           |
    | Subscription Management in Passenger Application |

  @invalid-email-format
  Scenario Outline: Validate error message for invalid email format
    When the user navigates to the user profile settings
    And the user changes the email to "<email>"
    And the user saves the changes
    Then the user should observe the system response
    And the user should verify the error message displayed
    And the user should check that the user remains on the profile settings screen
    And the user should validate that the UI is responsive

    Examples:
      | email  |
      | abc@   |

@error_message_validation
Scenario Outline: Validate Error Message for Unselected Card
  Given the user ensures no card is selected
  When the user clicks the "Done" button
  Then the system processes the payment attempt
  And the user should see an error message indicating a card must be selected
  And the user remains on the Payment Method screen
  And the UI remains responsive
  And the error message is clear and actionable

  Examples:
    |  |
    |  |

  @feature_subscription_management
  @concurrent_purchase_attempt
  Scenario Outline: Validate Multiple Concurrent Purchase Attempts
    Given the payment process is completed successfully for a subscription
    When the user opens a second instance of the application
    And the user attempts to purchase the same subscription in the second instance
    Then the system should display an error message indicating the subscription is already active
    And the user should remain on the Subscription Management screen in the first instance
    And the UI should remain responsive in both instances
    And the error message should be clear and actionable in the second instance

  Examples:
    | subscription_status |
    | active              |

  @session-timeout
  Scenario Outline: Validate Session Timeout During Payment Process
    When the user selects a valid saved card
    And the user clicks the "Done" button
    And a session timeout is simulated during the payment process
    Then an error message is displayed indicating the session has expired
    And the user is redirected to the login screen
    And the UI remains responsive

  Examples:
    | <valid_saved_card> |
    | valid_card_1       |

@invalid-subscription-plan
Scenario Outline: Validate error message for invalid subscription plan
  When the user attempts to select an invalid subscription plan
  And the user clicks the "Buy" button
  Then an error message should be displayed indicating the plan is invalid
  And the user should remain on the Subscription Management screen
  And the UI should be responsive
  And the error message should be clear and actionable

Examples:
  | subscription_plan       |
  | NonExistentPlan         |

@invalid_payment_method
Scenario Outline: Validate error message for invalid payment method
  When the user selects "<payment_method>"
  And the user clicks the "Done" button
  Then the system should process the payment attempt
  And an error message should be displayed
  And the user should remain on the Payment Method screen
  And the UI should be responsive
  And the error message should be clear and actionable

  Examples:
    | payment_method               |
    | invalid or expired saved card |

@network_failure_error
Scenario Outline: Validate Error Message During Payment Process When Network Fails
  Given the user selects a valid saved card
  When the user clicks the "Done" button
  And a network failure is simulated during the payment process
  Then an error message is displayed indicating the network issue
  And the user remains on the Payment Method screen
  And the UI remains responsive
  And the error message is clear and actionable

  Examples:
    | <saved_card> |
    | valid_card    |

  @feature_subscription_management
  @server-error-handling
  Scenario Outline: Validate error message during server error in payment process
    When the user selects a valid saved card
    And the user clicks the "Done" button
    And a server error is simulated during the payment process
    Then the user should observe an error message indicating the server issue
    And the user should remain on the Payment Method screen
    And the UI should remain responsive

  Examples:
    | <saved_card> |
    | valid_card    |

@invalid_card_details
Scenario Outline: Validate Error Message for Invalid Card Details
  Given the user selects a saved card
  When the user edits the card details to invalid values
  And the user clicks the Done button
  Then an error message is displayed indicating the invalid card details
  And the user remains on the Payment Method screen
  And the UI remains responsive

  Examples:
    | card_number        | expiration_date | CVV | cardholder_name |
    | 1234 5678 9012 3456 | 12/20           | 123 | John Doe        |

@expired-card-error
Scenario Outline: Validate Error Message for Expired Card
  When the user selects an expired saved card
  And the user clicks the "Done" button
  Then the system processes the payment attempt
  And an error message is displayed indicating the card is expired
  And the user remains on the Payment Method screen
  And the UI remains responsive
  And the error message is clear and actionable

Examples:
  | <expired_card> |
  | expired_card   |

  @duplicate_subscription_purchase
  Scenario Outline: Validate error message for active subscription purchase
    Given the user navigates to the Subscription Management screen
    When the user clicks the "Buy" button for the same subscription plan
    Then an error message is displayed indicating the subscription is already active
    And the user remains on the Subscription Management screen
    And the UI is responsive
    And the error message is clear and actionable

  Examples:
    |  |
    |  |

@invalid_email_format
Scenario Outline: Validate Error Message for Invalid Email Format
  When the user navigates to the user profile settings
  And the user changes the email to "<email>"
  And the user saves the changes
  Then the user observes the system response
  And the user verifies the error message displayed
  And the user checks that they remain on the profile settings screen
  And the user validates that the UI is responsive

  Examples:
    | email  |
    | abc@   |

@error_message_display
Scenario Outline: Validate error message for unselected card
  Given the user ensures no card is selected
  When the user clicks the "Done" button
  Then the system processes the payment attempt
  And the user observes the system response
  And the error message is displayed indicating a card must be selected
  And the user remains on the Payment Method screen
  And the UI is responsive
  And the error message is clear and actionable

Examples:
  |  |
  |  |

  @feature_subscription_management
  @concurrent_purchase_attempt
  Scenario Outline: Validate Multiple Concurrent Purchase Attempts
    Given the user completes the payment process successfully for a subscription
    When the user opens a second instance of the application
    And the user attempts to purchase the same subscription in the second instance
    Then the user observes the system response
    And the user verifies the error message displayed in the second instance
    And the user checks that they remain on the Subscription Management screen in the first instance
    And the user validates that the UI is responsive in both instances
    And the user confirms that the error message is clear and actionable in the second instance

    Examples:
      | No input data required |

@session-timeout-error
Scenario Outline: Validate Error Message on Session Timeout during Payment Process
  When the user selects a valid saved card
  And the user clicks the "Done" button
  And a session timeout occurs
  Then an error message should be displayed indicating the session has expired
  And the user should be redirected to the login screen
  And the UI should remain responsive

Examples:
  | <title> | <description> |
  | Subscription Management in Passenger Application | Validate that an appropriate error message is displayed if the session times out during the payment process. |

@invalid-subscription-plan
Scenario Outline: Validate error message for invalid subscription plan
  When the user attempts to select an invalid subscription plan
  And the user clicks the "Buy" button
  Then an error message should be displayed indicating the plan is invalid
  And the user should remain on the Subscription Management screen
  And the UI should remain responsive
  And the error message should be clear and actionable

Examples: 
  | invalid_subscription_plan |
  | Non-existent Plan         |

  @subscription-buy-error
  Scenario Outline: Validate Error Message Without Subscription Selection
    When the user clicks the "Buy" button
    Then the system processes the purchase attempt
    And an error message is displayed indicating a subscription must be selected
    And the user remains on the Subscription Management screen
    And the UI remains responsive
    And the error message is clear and actionable

  Examples:
    | title                                           |
    | Subscription Management in Passenger Application |

@invalid-payment-amount
Scenario Outline: Validate Error Message for Invalid Payment Amount
  Given the user selects a valid saved card
  When the user edits the payment amount to "<payment_amount>"
  And the user clicks the "Done" button
  Then the system should display an error message indicating the payment amount is invalid
  And the user remains on the Payment Method screen
  And the UI is responsive

  Examples:
    | payment_amount |
    | abc            |

  @feature_subscription_management
  @payment_method_not_found
  Scenario Outline: Validate Error Message for Deleted Payment Method
    When the user selects a payment method that has been deleted or is no longer available
    And the user clicks the "Done" button
    Then the user should observe the system response
    And the user should see an error message indicating the payment method is not found
    And the user should remain on the Payment Method screen
    And the user should validate that the UI is responsive
    And the user should confirm that the error message is clear and actionable

  Examples:
    | payment_method |
    | DeletedCard    |

  @feature_subscription_management
  @payment_timeout_error
  Scenario Outline: Validate error message for payment method timeout
    Given the user selects a valid saved card
    When the payment processing times out
    And the user clicks the "Done" button
    Then an error message is displayed indicating the payment method timed out
    And the user remains on the Payment Method screen
    And the UI remains responsive

  Examples:
    | <valid_saved_card> |
    | Valid Card 1       |

@payment-authorization-error
Scenario Outline: Validate Error Message for Unauthorized Payment Method
  When the user selects a valid saved card
  And an authorization failure is simulated during payment processing
  And the user clicks the "Done" button
  Then the error message should be displayed indicating the payment method is not authorized
  And the user should remain on the Payment Method screen
  And the UI should remain responsive

Examples:
  | <saved_card> |
  | Valid Card    |

@payment_method_decline
Scenario Outline: Validate that an appropriate error message is displayed if the payment method is declined
  When the user selects a valid saved card
  And a decline is simulated during payment processing
  And the user clicks the "Done" button
  Then the user should observe the system response
  And the error message indicating the payment method was declined should be displayed
  And the user should remain on the Payment Method screen
  And the UI should remain responsive

  Examples:
    | <valid_saved_card> |
    | valid_card_1       |

@unsupported-payment-method
Scenario Outline: Validate Error Message for Unsupported Payment Method
  When the user selects a payment method that is not supported
  And the user clicks the "Done" button
  Then an error message is displayed indicating the payment method is not supported
  And the user remains on the Payment Method screen
  And the UI remains responsive
  And the error message is clear and actionable

Examples:
  | payment_method         |
  | unsupported_method_1   |

@validate_unavailable_payment_method
Scenario Outline: Validate Display of Error Message for Unavailable Payment Method
  When the user selects a payment method that is not available
  And the user clicks the "Done" button
  Then the system processes the payment attempt
  And an error message is displayed indicating the payment method is not available
  And the user remains on the Payment Method screen
  And the UI remains responsive
  And the error message is clear and actionable

  Examples:
    | payment_method      |
    | UnavailableMethod1  |
    | UnavailableMethod2  |

@payment-method-error
Scenario Outline: Validate Payment Method Not Configured Error
  When the user selects a payment method that is not configured
  And the user clicks the "Done" button
  Then the system should display an error message indicating the payment method is not configured
  And the user should remain on the Payment Method screen
  And the UI should remain responsive
  And the error message should be clear and actionable

Examples:
  | payment_method   |
  | Unconfigured Card |

  @unrecognized_payment_method
  Scenario Outline: Validate Error Message for Unrecognized Payment Method
    When the user selects a payment method that is not recognized
    And the user clicks the "Done" button
    Then an error message should be displayed indicating the payment method is not recognized
    And the user remains on the Payment Method screen
    And the UI should remain responsive
    And the error message should be clear and actionable

  Examples:
    | payment_method     |
    | UnrecognizedCard   |

@invalid-payment-method
Scenario Outline: Validate Error Message for Invalid Payment Method
  When the user selects "<payment_method>"
  And the user clicks the "Done" button
  Then an error message should be displayed indicating the payment method is not valid
  And the user should remain on the Payment Method screen
  And the UI should be responsive
  And the error message should be clear and actionable

  Examples:
    | payment_method         |
    | invalid payment method  |

@unsupported-payment-method
Scenario Outline: Validate Unsupported Payment Method Error Message
  When the user selects a payment method that is not supported by the bank
  And the user clicks the "Done" button
  Then the system should display an error message indicating the payment method is not supported by the bank
  And the user should remain on the Payment Method screen
  And the UI should be responsive
  And the error message should be clear and actionable

Examples:
  | payment_method          |
  | unsupported_payment     |

  @feature_subscription_management
  @invalid_payment_method
  Scenario Outline: Validate Error Message for Unavailable Payment Method
    When the user selects a payment method that is not available for the transaction
    And the user clicks the "Done" button
    Then the system should display an error message indicating the payment method is not available for the transaction
    And the user should remain on the Payment Method screen
    And the UI should remain responsive
    And the error message should be clear and actionable

  Examples:
    | payment_method     |
    | Unavailable Card   |

@error-message-validation
Scenario Outline: Validate that an appropriate error message is displayed if the selected payment method is not configured for the transaction
  When the user selects a payment method that is not configured for the transaction
  And the user clicks the "Done" button
  Then an error message should be displayed indicating the payment method is not configured for the transaction
  And the user should remain on the Payment Method screen
  And the UI should remain responsive
  And the error message should be clear and actionable

Examples:
  | No input data required |

  @feature_subscription_management
  @max_saved_cards
  Scenario Outline: Validate Maximum Number of Saved Cards
    When I add the maximum number of saved cards allowed
    Then all cards should be displayed correctly
    And I select one of the cards
    And I click the "Done" button
    Then I observe the system response
    And I check for any performance issues
    And I validate that the UI is responsive
    And I confirm that no error messages are shown
    Then the payment is processed successfully

    Examples:
      |  |
      |  |

@validate_card_details
Scenario Outline: Validate Minimum Required Card Details
  When I enter the minimum required card details
    | card number          | expiration date | cvv | cardholder name |
    | <card_number>       | <expiration>    | <cvv> | <cardholder>    |
  And I click the "Done" button
  Then the system processes the payment successfully
  And no error messages are displayed
  And the UI remains responsive
  And the payment details are correct

  Examples:
    | card_number        | expiration | cvv | cardholder  |
    | 4111111111111111   | 12/25      | 123 | John Doe    |

@maximum_payment_amount
Scenario Outline: Validate maximum payment amount
  Given the user selects a valid saved card
  When the user enters "<payment_amount>"
  And the user clicks the "Done" button
  Then the system processes the payment successfully
  And no error messages are displayed
  And the UI remains responsive

  Examples:
    | payment_amount |
    | 999999.99      |

@validate_minimum_payment
Scenario Outline: Validate Minimum Payment Amount
  When the user selects a valid saved card
  And the user enters "<minimum_payment_amount>"
  And the user clicks the "Done" button
  Then the system processes the payment successfully
  And no error messages are displayed
  And the UI remains responsive

  Examples:
    | minimum_payment_amount |
    | 10                     |
