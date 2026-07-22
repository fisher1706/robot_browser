*** Settings ***
Documentation       Page Object for the "jQuery UI Menu" page. Groups the business keywords for opening
...                 the Enabled menu, choosing a random download format and downloading the file.


*** Variables ***
${MENU_URL}                 https://the-internet.herokuapp.com/jqueryui/menu
${MN_ENABLED}               text="Enabled"
${MN_DOWNLOADS}             text="Downloads"


*** Keywords ***
Open Menu Page
    [Documentation]    Precondition. Opens the jQuery UI Menu page (with downloads enabled) and
    ...    verifies the "Enabled" menu entry is visible.
    Open Website With Downloads    ${MENU_URL}
    Wait For Elements State    ${MN_ENABLED}    visible

Open Enabled Menu
    [Documentation]    Hovers the "Enabled" menu and its "Downloads" submenu so the download links
    ...    become visible.
    Hover    ${MN_ENABLED}
    Hover    ${MN_DOWNLOADS}
    Wait For Elements State    ${MN_DOWNLOADS}    visible

Choose Random Download Format
    [Documentation]    Randomly picks one of the PDF/CSV/Excel formats and returns its menu label, so
    ...    the test can store the choice for verification.
    ${formats}=    Create List    PDF    CSV    Excel
    ${format}=    Evaluate    random.choice($formats)    modules=random
    RETURN    ${format}

Download File From Enabled Menu
    [Documentation]    Opens the Enabled -> Downloads submenu, clicks the ${format} entry and verifies
    ...    the corresponding file is downloaded to disk.
    [Arguments]    ${format}
    Hover    ${MN_ENABLED}
    Hover    ${MN_DOWNLOADS}
    ${download}=    Promise To Wait For Download
    Click    text="${format}"
    ${file}=    Wait For    ${download}
    File Should Exist    ${file}[saveAs]
