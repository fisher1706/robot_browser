*** Settings ***
Documentation       Page Object for the "Checkboxes" page. Groups the business keywords for verifying
...                 and toggling the two checkboxes.


*** Variables ***
${CHECKBOXES_URL}           https://the-internet.herokuapp.com/checkboxes
${CB_FIRST}                 \#checkboxes input >> nth=0
${CB_SECOND}                \#checkboxes input >> nth=1


*** Keywords ***
Open Checkboxes Page
    [Documentation]    Precondition. Opens the Checkboxes page and verifies the first checkbox is
    ...    visible.
    Open Website    ${CHECKBOXES_URL}
    Wait For Elements State    ${CB_FIRST}    visible

Verify Initial Checkbox State
    [Documentation]    Verifies the initial state: checkbox 1 unchecked and checkbox 2 checked.
    Wait For Elements State    ${CB_FIRST}    unchecked
    Wait For Elements State    ${CB_SECOND}    checked

Check First Checkbox
    [Documentation]    Selects checkbox 1 and verifies both checkboxes are now checked.
    Check Checkbox    ${CB_FIRST}
    Wait For Elements State    ${CB_FIRST}    checked
    Wait For Elements State    ${CB_SECOND}    checked

Deselect All Checkboxes
    [Documentation]    Unchecks both checkboxes and verifies all of them are unchecked.
    Uncheck Checkbox    ${CB_FIRST}
    Uncheck Checkbox    ${CB_SECOND}
    Wait For Elements State    ${CB_FIRST}    unchecked
    Wait For Elements State    ${CB_SECOND}    unchecked
