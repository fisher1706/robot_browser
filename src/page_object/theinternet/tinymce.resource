*** Settings ***
Documentation       Page Object for the "TinyMCE" page. Groups the business keywords for entering text
...                 in the editor iframe and applying bold formatting.


*** Variables ***
# The editor content is inside an iframe; `>>>` pierces the frame boundary (Browser Library syntax).
${TM_EDITOR_BODY}           iframe[id="mce_0_ifr"] >>> body#tinymce
# CTRL+B on a natively-editable body yields a <b> element (TinyMCE's own <strong>-producing handler is
# disabled while the editor is read-only), so both bold tags are accepted as "text is bold".
${TM_BOLD_TEXT}             iframe[id="mce_0_ifr"] >>> :is(strong, b)
${TINYMCE_URL}              https://the-internet.herokuapp.com/tinymce


*** Keywords ***
Open TinyMCE Page
    [Documentation]    Precondition. Opens the TinyMCE page, verifies the editor body (inside the
    ...    iframe) is visible and waits until TinyMCE has finished initialising. The wait is required
    ...    because the editor completes its (read-only) initialisation asynchronously after load and,
    ...    if content is entered before that, TinyMCE resets the body back to its default text.
    Open Website    ${TINYMCE_URL}
    Wait For Elements State    ${TM_EDITOR_BODY}    visible
    Wait For Function
    ...    () => window.tinymce && window.tinymce.activeEditor && window.tinymce.activeEditor.initialized === true

Enable Editor Editing
    [Documentation]    Documented environment work-around: the demo site serves TinyMCE through Tiny
    ...    Cloud, which loads the editor read-only on this unregistered domain (a warning notification
    ...    is shown and native/API edits are otherwise reverted). Editing is re-enabled at the DOM
    ...    level so the editor can be driven from the front-end with real keyboard input as the
    ...    exercise intends. It is asserted immediately before each interaction because TinyMCE
    ...    re-applies read-only once it finishes initialising after the page load.
    Evaluate JavaScript    ${None}
    ...    () => { const d = document.querySelector('#mce_0_ifr').contentDocument; d.designMode = 'on'; d.body.contentEditable = 'true'; }

Enter Editor Text
    [Documentation]    Clears the editor and types ${text} into the TinyMCE iframe body, then verifies
    ...    the text is displayed.
    [Arguments]    ${text}
    Enable Editor Editing
    # The editor body has no `contenteditable` attribute (it is enabled via designMode), so Fill Text
    # is rejected. It is driven with keyboard keywords instead, which focus via the keyboard (no
    # pointer) and so are not blocked by TinyMCE's floating notification overlay. Existing content is
    # selected and deleted, then the new text is typed.
    Press Keys    ${TM_EDITOR_BODY}    Control+a
    Press Keys    ${TM_EDITOR_BODY}    Delete
    Type Text    ${TM_EDITOR_BODY}    ${text}    clear=${FALSE}
    Get Text    ${TM_EDITOR_BODY}    ==    ${text}

Make Editor Text Bold
    [Documentation]    Selects all editor text and applies bold with CTRL+B, then verifies a bold
    ...    element now wraps the content.
    Enable Editor Editing
    Press Keys    ${TM_EDITOR_BODY}    Control+a
    Press Keys    ${TM_EDITOR_BODY}    Control+b
    Wait For Elements State    ${TM_BOLD_TEXT}    attached