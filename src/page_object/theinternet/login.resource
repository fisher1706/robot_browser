*** Settings ***
Documentation       Page Object for the "The Internet" login page. Groups the business keywords for
...                 entering credentials and verifying the field behaviour.


*** Variables ***
${TI_LOGIN_URL}             https://the-internet.herokuapp.com/login
${TI_USERNAME_INPUT}        \#username
${TI_PASSWORD_INPUT}        \#password


*** Keywords ***
Open Login Page
    [Documentation]    Precondition. Opens the login page and verifies the username field is visible.
    Open Website    ${TI_LOGIN_URL}
    Wait For Elements State    ${TI_USERNAME_INPUT}    visible

Enter Login Username
    [Documentation]    Types ${username} into the username field and verifies it is populated and
    ...    visible in clear text.
    [Arguments]    ${username}
    Fill Text    ${TI_USERNAME_INPUT}    ${username}
    Get Property    ${TI_USERNAME_INPUT}    value    ==    ${username}

Enter Login Password
    [Documentation]    Types ${password} into the password field and verifies the value stays masked
    ...    (the input keeps type=password).
    [Arguments]    ${password}
    Fill Text    ${TI_PASSWORD_INPUT}    ${password}
    Get Attribute    ${TI_PASSWORD_INPUT}    type    ==    password
