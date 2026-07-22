*** Settings ***
Documentation       Page Object for the SauceDemo login page. Groups the business keywords for
...                 authenticating on the portal, the login-to-products transition keyword and the
...                 reusable valid-login precondition.


*** Variables ***
${SAUCEDEMO_URL}            https://www.saucedemo.com/
${SD_USERNAME_INPUT}        [data-test="username"]
${SD_PASSWORD_INPUT}        [data-test="password"]
${SD_LOGIN_BUTTON}          [data-test="login-button"]


*** Keywords ***
Open SauceDemo Login Page
    [Documentation]    Precondition. Opens the SauceDemo portal on the login page and verifies the
    ...    login form is visible.
    ...    Business steps: launch browser -> navigate to login URL -> confirm login form displayed.
    Open Website    ${SAUCEDEMO_URL}
    Verify Login Page Is Visible

Verify Login Page Is Visible
    [Documentation]    Functional verification that the login form (Login button) is rendered.
    Wait For Elements State    ${SD_LOGIN_BUTTON}    visible

Enter Username
    [Documentation]    Types ${username} into the username field and verifies the field is populated
    ...    with the expected value.
    [Arguments]    ${username}
    Fill Text    ${SD_USERNAME_INPUT}    ${username}
    Get Property    ${SD_USERNAME_INPUT}    value    ==    ${username}

Enter Password
    [Documentation]    Types ${password} into the password field and verifies the value stays masked
    ...    (the input keeps type=password, so characters are never shown in clear text).
    [Arguments]    ${password}
    Fill Text    ${SD_PASSWORD_INPUT}    ${password}
    Verify Password Is Masked

Verify Password Is Masked
    [Documentation]    Functional verification that the password field masks its content.
    Get Attribute    ${SD_PASSWORD_INPUT}    type    ==    password

Submit Login
    [Documentation]    Transition keyword (login -> products). Clicks the Login button and verifies
    ...    the redirect to the products page succeeded (delegated to the Products page object).
    Click    ${SD_LOGIN_BUTTON}
    Verify Products Page Is Visible

Log In As Standard User
    [Documentation]    Reusable business precondition. Performs a full valid login with the standard
    ...    user and leaves the browser on the products page.
    ...    Business steps: open login page -> enter username -> enter password -> submit login.
    Open SauceDemo Login Page
    Enter Username    ${valid_username}
    Enter Password    ${password}
    Submit Login
