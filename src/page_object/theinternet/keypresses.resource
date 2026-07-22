*** Settings ***
Documentation       Page Object for the "Key Presses" page. Groups the business keywords for focusing
...                 the input, typing words and verifying the last registered key.


*** Variables ***
${KEY_PRESSES_URL}          https://the-internet.herokuapp.com/key_presses
${KP_INPUT}                 \#target
${KP_RESULT}                \#result


*** Keywords ***
Open Key Presses Page
    [Documentation]    Precondition. Opens the Key Presses page and verifies the input field is
    ...    visible.
    Open Website    ${KEY_PRESSES_URL}
    Wait For Elements State    ${KP_INPUT}    visible

Focus Key Input
    [Documentation]    Clicks the input field and verifies no key has been registered yet (empty
    ...    result).
    Click    ${KP_INPUT}
    Get Text    ${KP_RESULT}    ==    ${EMPTY}

Type Word And Verify Last Key
    [Documentation]    Types ${word} into the field and verifies the page reports ${last_key} as the
    ...    last key pressed.
    [Arguments]    ${word}    ${last_key}
    Type Text    ${KP_INPUT}    ${word}
    Get Text    ${KP_RESULT}    ==    You entered: ${last_key}

Clear Key Input
    [Documentation]    Clears the input field so a new word can be entered.
    Clear Text    ${KP_INPUT}
