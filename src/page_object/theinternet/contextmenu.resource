*** Settings ***
Documentation       Page Object for the "Context Menu" page. Groups the business keywords for
...                 triggering the context-menu alert on the hot-spot and confirming it does not
...                 appear outside the hot-spot.


*** Variables ***
${CONTEXT_MENU_URL}         https://the-internet.herokuapp.com/context_menu
${CM_HOTSPOT}               \#hot-spot
${CM_ALERT_TEXT}            You selected a context menu


*** Keywords ***
Open Context Menu Page
    [Documentation]    Precondition. Opens the Context Menu page and verifies the dashed hot-spot is
    ...    visible.
    Open Website    ${CONTEXT_MENU_URL}
    Wait For Elements State    ${CM_HOTSPOT}    visible

Trigger Context Menu On Hotspot
    [Documentation]    Right-clicks the centre of the hot-spot and verifies the browser alert
    ...    "You selected a context menu" appears, then accepts it. `Click` targets the element centre,
    ...    which corresponds to the centre pixel of the dashed box.
    ${alert}=    Promise To    Wait For Alert    action=accept    text=${CM_ALERT_TEXT}
    Click    ${CM_HOTSPOT}    button=right
    Wait For    ${alert}

Verify No Context Menu Outside Hotspot
    [Documentation]    Right-clicks near the right window border (outside the hot-spot) and verifies no
    ...    alert is raised.
    ...    Implementation note (documented guideline exception): Browser Library cannot positively
    ...    assert the absence of a dialog, so a status-checked alert promise is used inside this
    ...    keyword: if the promise resolves, an alert appeared and the check fails.
    ${size}=    Get Viewport Size
    ${x}=    Evaluate    ${size}[width] - 100
    ${y}=    Evaluate    int(${size}[height] / 2)
    ${alert}=    Promise To    Wait For Alert    action=accept    timeout=2s
    Mouse Move    ${x}    ${y}
    Mouse Button    click    ${x}    ${y}    button=right
    ${appeared}=    Run Keyword And Return Status    Wait For    ${alert}
    Should Not Be True    ${appeared}    A context menu alert appeared outside the hot-spot
