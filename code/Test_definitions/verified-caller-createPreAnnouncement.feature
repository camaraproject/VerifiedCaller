Feature: CAMARA Verified Caller API, vwip - Operation: createPreAnnouncement

# Input to be provided by the implementation to the tests
# References to OAS spec schemas refer to schemas specified in /code/API_definitions/verified-caller.yaml
# Brand registration information formerly created
# Implementation indications:
# * apiRoot: API root of the server URL
#
# Testing assets:
# * A calling party "callingParticipant1"
# * A called party "calledParticipant1"

  Background:  setup
    Given an environment at "apiRoot"
    And the resource "/verified-caller/vwip/pre-announce"
    And the header "Content-Type" is set to "application/json"
    And the header "Authorization" is set to a valid access token
    And the header "x-correlator" complies with the schema at "#/components/schemas/XCorrelator"
    And the request body is compliant with the RequestBody schema defined by "/components/schemas/CreatePreAnnouncementRequest"

  # Success scenarios

  @verified_caller_createPreAnnouncement_201.1_success_scenario_with_brand_display_strategy
  Scenario: Create a pre-announcement using brand_display strategy for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2.

  @verified_caller_createPreAnnouncement_201.2_success_scenario_with_sms_strategy
  Scenario: Create a pre-announcement using sms strategy for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "SMS"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2.

  @verified_caller_createPreAnnouncement_201.3_success_scenario_with_brand_display_strategy_and_dynamic_display_name
  Scenario: Create a pre-announcement using brand_display strategy and a dynamic display name for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And request property "$.dynamicDisplayName" is present and set to a syntactically valid string
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2.

  @verified_caller_createPreAnnouncement_201.4_success_scenario_with_brand_display_strategy_and_call_reason
  Scenario: Create a pre-announcement using brand_display strategy and a call reason for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And request property "$.callReason" is present and set to a syntactically valid string
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2.

  @verified_caller_createPreAnnouncement_201.5_success_scenario_with_brand_display_strategy_and_dynamic_display_name_and_call_reason
  Scenario: Create a pre-announcement using brand_display strategy and both a dynamic display name and a call reason for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And request property "$.dynamicDisplayName" is present and set to a syntactically valid string
    And request property "$.callReason" is present and set to a syntactically valid string
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2.

  @verified_caller_createPreAnnouncement_201.6_success_scenario_with_brand_display_strategy_and_user_defined_time_to_live
  Scenario: Create a pre-announcement using brand_display strategy and a user defined timeToLive value for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And request property "$.timeToLive" is present and set to a syntactically valid value
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider

  @verified_caller_createPreAnnouncement_201.7_success_scenario_with_brand_display_strategy_and_user_defined_time_to_live_overrridden_by_service_provider
  Scenario: Create a pre-announcement using brand_display strategy and a user defined timeToLive value overridden by the service provider for a brand previously registered with id registrationId1
    Given the registration with id registrationId1 is present in service provider's system and can be verified against the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And request property "$.timeToLive" is present and set to a syntactically valid value
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber1 places a call to phoneNumber2, corresponding to a different timeToLive value from the one in user's request.

  @verified_caller_createPreAnnouncement_201.8_success_scenario_with_brand_display_strategy_and_callingParticipantAlternate
  Scenario: Create a pre-announcement using brand_display strategy for a brand previously registered when registrationId not provided
    Given the registration is present in service provider's system and can be verified against the API consumer but id registrationId1 is not known by the API consumer
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.callingParticipantAlternate" is set to phoneNumber2
    And request property "$.calledParticipant" is set to phoneNumber3
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 201
    And the response body complies with the schema at "#/components/schemas/AnnouncementInfo"
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And response property "$.preAnnouncementId" is set to a UUID created by the service provider
    And response property "$.expiresAt" is present and indicates for how long the service provider authorizes brand name delivery if phoneNumber2 places a call to phoneNumber3.

  # Generic 400 errors

  @verified_caller_createPreAnnouncement_400.1_schema_not_compliant
  Scenario: Invalid Argument. Generic Syntax Exception
    Given the request body is set to any value which is not compliant with the schema at "/components/schemas/CreatePreAnnouncementRequest"
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.2_no_request_body
  Scenario: Missing request body
    Given the request body is not included
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.3_callingParticipant_empty
  Scenario: The mandatory callingParticipant value is non existent
    Given the request body property "$.callingParticipant" is non existent
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.4_calledParticipant_empty
  Scenario: The mandatory calledParticipant value is non existent
    Given the request body property "$.calledParticipant" is non existent
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.5_timeToLive_rejected_by_service_provider
  Scenario: The timeToLive value specified in the API request is not accepted by the service provider
    Given the request body property "$.timeToLive" is present and set to a syntactically valid value that is not acceptable at service provider's discretion
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.6_dynamicDisplayName_rejected_by_service_provider
  Scenario: The service provider applies further validations to the dynamicDisplayName value specified in the API request, and the value includes profanity
    Given the request body property "$.dynamicDisplayName" is present and is syntactically valid but contains profanity
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.7_callReason_rejected_by_service_provider
  Scenario: The service provider applies further validations to the callReason value specified in the API request, and the value includes profanity
    Given the request body property "$.callReason" is present and is syntactically valid but contains profanity
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.calledParticipant" is set to phoneNumber2
    And request property "$.registrationId" is present and set to registrationId1
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "INVALID_ARGUMENT"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_400.8_brand_not_found
  Scenario Outline: The API provider cannot find the brand using callingParticipant and either callingParticipantAlternate or registrationId
    Given the API provider cannot find brand information previously registered using phoneNumber1 as callingParticipant and <lookupValue> as <lookupProperty>
    And request property "$.callingParticipant" is set to phoneNumber1
    And request property "$.<lookupProperty>" is set to <lookupValue>
    And request property "$.calledParticipant" is set to phoneNumber3
    And request property "$.strategy" is present and set to literal string value "BRAND_DISPLAY"
    And one of the scopes associated with the access token is verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 400
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 400
    And the response property "$.code" is "NOT_FOUND"
    And the response property "$.message" contains a user friendly text

    Examples:
      | lookupProperty              | lookupValue     |
      | callingParticipantAlternate | phoneNumber2    |
      | registrationId              | registrationId1 |

  # Generic 401 errors

  @verified_caller_createPreAnnouncement_401.1_no_authorization_header
  Scenario: No Authorization header
    Given the header "Authorization" is removed
    When the HTTPS "POST" request is sent
    Then the response status code is 401
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 401
    And the response property "$.code" is "UNAUTHENTICATED"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_401.2_expired_access_token
  Scenario: Expired access token
    Given the header "Authorization" is set to an expired access token
    When the HTTPS "POST" request is sent
    Then the response status code is 401
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 401
    And the response property "$.code" is "UNAUTHENTICATED"
    And the response property "$.message" contains a user friendly text

  @verified_caller_createPreAnnouncement_401.3_invalid_access_token
  Scenario: Invalid access token
    Given the header "Authorization" is set to an invalid access token
    When the HTTPS "POST" request is sent
    Then the response status code is 401
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 401
    And the response property "$.code" is "UNAUTHENTICATED"
    And the response property "$.message" contains a user friendly text

  # Generic 403 errors

  @verified_caller_createPreAnnouncement_403.1_missing_access_token_scope
  Scenario: Invalid access token scope
    Given the header "Authorization" is set to an access token that does not include scope verified-caller:create
    When the HTTPS "POST" request is sent
    Then the response status code is 403
    And the response header "x-correlator" has same value as the request header "x-correlator"
    And the response header "Content-Type" is "application/json"
    And the response property "$.status" is 403
    And the response property "$.code" is "PERMISSION_DENIED"
    And the response property "$.message" contains a user friendly text
