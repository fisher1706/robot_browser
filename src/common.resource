*** Settings ***
Documentation       Shared browser-session lifecycle and generic helper keywords used by every
...                 Page Object of the solution. This resource centralises the Browser Library
...                 import together with its global configuration (default timeout), as required by
...                 the guidelines for a Portal Test Library. It is imported by every portal library.
Library             Browser    timeout=15s
Library             String
Library             OperatingSystem
Library             Collections


*** Variables ***
${BROWSER}          chromium
${HEADLESS}         ${TRUE}


*** Keywords ***
Open Website
    [Documentation]    Business precondition helper. Starts an isolated browser, context and page and
    ...    navigates to ${url}, then waits until the document is fully loaded.
    ...    Business steps: start browser -> open context -> open page -> load ${url}.
    [Arguments]    ${url}
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context
    New Page    ${url}
    Wait For Load State    load

Open Website With Downloads
    [Documentation]    As `Open Website`, but enables file downloads on the browser context so that
    ...    downloaded files can be captured and verified.
    [Arguments]    ${url}
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    acceptDownloads=${TRUE}
    New Page    ${url}
    Wait For Load State    load

Open Website With Basic Auth
    [Documentation]    As `Open Website`, but supplies HTTP Basic Auth credentials to the browser
    ...    context so that protected resources are reachable without interacting with a native dialog.
    [Arguments]    ${url}    ${username}    ${password}
    # Values are passed as $var placeholders so the Browser Library resolves them internally without
    # spoiling the credentials in the log (direct dict values are rejected by the secret guard).
    ${credentials}=    Create Dictionary    username=$username    password=$password
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    httpCredentials=${credentials}
    New Page    ${url}
    Wait For Load State    load

Close Website
    [Documentation]    Postcondition helper. Closes every browser opened during the test, restoring
    ...    the initial (no-session) state of the SUT client and freeing any temporary download files.
    Close Browser    ALL

Generate Random Text
    [Documentation]    Returns a random alphabetic string of ${length} characters. Used wherever a
    ...    test needs arbitrary business text (for example editor content or an upload payload).
    [Arguments]    ${length}
    ${text}=    Generate Random String    ${length}    [LETTERS]
    RETURN    ${text}
