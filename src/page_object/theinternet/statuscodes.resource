*** Settings ***
Documentation       Page Object for the "Status Codes" page. Groups the business keywords for choosing
...                 a random status code and opening its page.


*** Variables ***
${STATUS_CODES_URL}         https://the-internet.herokuapp.com/status_codes
${SC_LINKS}                 .example a
${SC_RESULT}                \#content .example p


*** Keywords ***
Open Status Codes Page
    [Documentation]    Precondition. Opens the Status Codes page and verifies the status-code links are
    ...    visible.
    Open Website    ${STATUS_CODES_URL}
    Wait For Elements State    ${SC_LINKS} >> nth=0    visible

Choose Random Status Code
    [Documentation]    Returns a random status code from the configured list, so the test can store it
    ...    for verification.
    ${code}=    Evaluate    random.choice($status_codes)    modules=random
    RETURN    ${code}

Open Status Code
    [Documentation]    Clicks the ${code} link and verifies the resulting page reports the same HTTP
    ...    status code in its content.
    ...    Implementation note: the status is verified via the front-end message ("This page returned a
    ...    NNN status code."), since the guidelines require interacting with the web front-end only.
    [Arguments]    ${code}
    Click    ${SC_LINKS} >> text="${code}"
    Get Text    ${SC_RESULT}    *=    ${code}
