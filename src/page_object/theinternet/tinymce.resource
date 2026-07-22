*** Settings ***
Documentation       Page Object for the "TinyMCE" page. Groups the business keywords for entering text
...                 in the editor iframe and applying bold formatting.


*** Variables ***
# The editor content is inside an iframe; `>>>` pierces the frame boundary (Browser Library syntax).
${TM_EDITOR_BODY}           iframe[id="mce_0_ifr"] >>> body#tinymce
${TM_BOLD_TEXT}             iframe[id="mce_0_ifr"] >>> strong
${TINYMCE_URL}              https://the-internet.herokuapp.com/tinymce


*** Keywords ***
Open TinyMCE Page
    [Documentation]    Precondition. Opens the TinyMCE page and verifies the editor body (inside the
    ...    iframe) is visible.
    Open Website    ${TINYMCE_URL}
    Wait For Elements State    ${TM_EDITOR_BODY}    visible

Enter Editor Text
    [Documentation]    Clears the editor and types ${text} into the TinyMCE iframe body, then verifies
    ...    the text is displayed.
    [Arguments]    ${text}
    Click    ${TM_EDITOR_BODY}
    Fill Text    ${TM_EDITOR_BODY}    ${text}
    Get Text    ${TM_EDITOR_BODY}    ==    ${text}

Make Editor Text Bold
    [Documentation]    Selects all editor text and applies bold with CTRL+B, then verifies a bold
    ...    (<strong>) element now wraps the content.
    Press Keys    ${TM_EDITOR_BODY}    Control+a
    Press Keys    ${TM_EDITOR_BODY}    Control+b
    Wait For Elements State    ${TM_BOLD_TEXT}    attached
