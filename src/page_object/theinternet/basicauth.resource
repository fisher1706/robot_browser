*** Settings ***
Documentation       Page Object for the "Basic Auth" page. Groups the business keywords for opening
...                 the protected page with HTTP Basic credentials and verifying authentication.


*** Variables ***
${BASIC_AUTH_URL}           https://the-internet.herokuapp.com/basic_auth
${BA_SUCCESS_MESSAGE}       \#content p


*** Keywords ***
Open Basic Auth Page
    [Documentation]    Precondition. Opens the Basic Auth page supplying the HTTP Basic credentials via
    ...    the browser context (no native dialog interaction required).
    ...    Business steps: launch browser with credentials -> navigate to the protected URL.
    [Arguments]    ${username}    ${password}
    Open Website With Basic Auth    ${BASIC_AUTH_URL}    ${username}    ${password}

Verify Authentication Successful
    [Documentation]    Verifies the authenticated success message ("Congratulations...") is displayed.
    Get Text    ${BA_SUCCESS_MESSAGE}    *=    Congratulations
