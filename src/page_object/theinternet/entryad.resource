*** Settings ***
Documentation       Page Object for the "Entry Ad" page. Groups the business keywords for closing the
...                 entry-ad modal, confirming it stays closed on refresh and re-enabling it.


*** Variables ***
${ENTRY_AD_URL}             https://the-internet.herokuapp.com/entry_ad
${EA_MODAL}                 \#modal
${EA_CLOSE}                 .modal-footer p
${EA_RESTART}               \#restart-ad


*** Keywords ***
Open Entry Ad Page
    [Documentation]    Precondition. Opens the Entry Ad page (the modal is expected to appear shortly
    ...    after load).
    Open Website    ${ENTRY_AD_URL}

Close Modal If Present
    [Documentation]    Closes the entry-ad modal if it is displayed and verifies it becomes hidden.
    ...    A status check (allowed inside keywords) tolerates the modal not being shown.
    ${visible}=    Run Keyword And Return Status
    ...    Wait For Elements State    ${EA_MODAL}    visible    timeout=5s
    IF    ${visible}
        Click    ${EA_CLOSE}
        Wait For Elements State    ${EA_MODAL}    hidden
    END

Refresh Page And Verify Modal Hidden
    [Documentation]    Reloads the page ${times} times, verifying after each reload that the modal no
    ...    longer appears.
    [Arguments]    ${times}
    FOR    ${index}    IN RANGE    ${times}
        Reload
        Wait For Elements State    ${EA_MODAL}    hidden
    END

Re Enable Modal
    [Documentation]    Clicks the "click here" link that re-enables the entry-ad modal.
    Click    ${EA_RESTART}

Reload And Verify Modal Displayed
    [Documentation]    Reloads the page once and verifies the modal is displayed again.
    Reload
    Wait For Elements State    ${EA_MODAL}    visible
