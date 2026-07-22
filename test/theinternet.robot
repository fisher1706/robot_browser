*** Settings ***
Documentation       "The Internet" (herokuapp) portal test suite. Each test is atomic and independent:
...                 it opens its own browser session in the precondition (`[Setup]`) and closes it in
...                 the postcondition (`[Teardown]`). All business logic lives in the imported Page
...                 Objects; the test cases only describe the business flow.
Resource            ../src/theinternet_shared.resource
Test Tags           the_internet


*** Test Cases ***
Add And Remove Element
    [Documentation]    Verifies a dynamic element can be added and then removed.
    ...    Precondition keyword: `Open Add Remove Page`.
    [Setup]    Open Add Remove Page
    [Teardown]    Close Website
    Add Element
    Delete Element

Select Dropdown Options
    [Documentation]    Verifies the dropdown starts unselected and both options can be selected.
    ...    Precondition keyword: `Open Dropdown Page`.
    [Setup]    Open Dropdown Page
    [Teardown]    Close Website
    Verify No Option Selected
    Select Dropdown Option    ${dropdown_option_one}
    Select Dropdown Option    ${dropdown_option_two}

Enter Login Credentials
    [Documentation]    Verifies the username is populated/visible and the password is masked on the
    ...    login form. Precondition keyword: `Open Login Page`.
    [Setup]    Open Login Page
    [Teardown]    Close Website
    Enter Login Username    ${login_username}
    Enter Login Password    ${login_password}

Move Horizontal Slider
    [Documentation]    Moves the slider to a randomly chosen value and returns it to zero.
    ...    Precondition keyword: `Open Slider Page`.
    [Setup]    Open Slider Page
    [Teardown]    Close Website
    ${value}=    Choose Random Slider Value
    Set Slider To Value    ${value}
    Reset Slider To Zero

Toggle Checkboxes
    [Documentation]    Verifies the initial checkbox states, selects the first, then clears all.
    ...    Precondition keyword: `Open Checkboxes Page`.
    [Setup]    Open Checkboxes Page
    [Teardown]    Close Website
    Verify Initial Checkbox State
    Check First Checkbox
    Deselect All Checkboxes

Authenticate With Basic Auth
    [Documentation]    Verifies HTTP Basic authentication succeeds and shows the success page.
    ...    Precondition keyword: `Open Basic Auth Page` (admin/admin credentials).
    [Setup]    Open Basic Auth Page    ${auth_username}    ${auth_password}
    [Teardown]    Close Website
    Verify Authentication Successful

Download File From JQuery Menu
    [Documentation]    Opens the Enabled menu and downloads a randomly chosen PDF/CSV/Excel file.
    ...    Precondition keyword: `Open Menu Page`.
    [Setup]    Open Menu Page
    [Teardown]    Close Website
    Open Enabled Menu
    ${format}=    Choose Random Download Format
    Download File From Enabled Menu    ${format}

Register Key Presses
    [Documentation]    Verifies the page reports the correct last-pressed key for two different words.
    ...    Precondition keyword: `Open Key Presses Page`.
    [Setup]    Open Key Presses Page
    [Teardown]    Close Website
    Focus Key Input
    Type Word And Verify Last Key    ${key_word_one}    ${key_last_one}
    Clear Key Input
    Type Word And Verify Last Key    ${key_word_two}    ${key_last_two}

Trigger Context Menu
    [Documentation]    Verifies right-clicking the hot-spot raises the context-menu alert and that
    ...    right-clicking outside it does not. Precondition keyword: `Open Context Menu Page`.
    [Setup]    Open Context Menu Page
    [Teardown]    Close Website
    Trigger Context Menu On Hotspot
    Verify No Context Menu Outside Hotspot

Handle Entry Ad Modal
    [Documentation]    Verifies the entry-ad modal can be closed, stays closed on refresh, and can be
    ...    re-enabled so it reappears. Precondition keyword: `Open Entry Ad Page`.
    [Setup]    Open Entry Ad Page
    [Teardown]    Close Website
    Close Modal If Present
    Refresh Page And Verify Modal Hidden    ${3}
    Re Enable Modal
    Reload And Verify Modal Displayed

Download File From List
    [Documentation]    Downloads a randomly chosen file from the download page and verifies it on disk.
    ...    Precondition keyword: `Open Download Page`.
    [Setup]    Open Download Page
    [Teardown]    Close Website
    ${filename}=    Choose Random Download Link
    Download File And Verify    ${filename}

Format Editor Text As Bold
    [Documentation]    Enters random 100-character text in the TinyMCE editor and applies bold
    ...    formatting. Precondition keyword: `Open TinyMCE Page`.
    [Setup]    Open TinyMCE Page
    [Teardown]    Close Website
    ${text}=    Generate Random Text    100
    Enter Editor Text    ${text}
    Make Editor Text Bold

Open Random Status Code
    [Documentation]    Opens a randomly chosen HTTP status-code page and verifies the reported code.
    ...    Precondition keyword: `Open Status Codes Page`.
    [Setup]    Open Status Codes Page
    [Teardown]    Close Website
    ${code}=    Choose Random Status Code
    Open Status Code    ${code}

Upload File Using Form
    [Documentation]    Uploads a generated file via the standard Choose File + Upload buttons.
    ...    Precondition keyword: `Prepare Upload Test`. Postcondition removes the temp file.
    [Setup]    Prepare Upload Test
    [Teardown]    Run Keywords    Remove File    ${UPLOAD_FILE_PATH}    AND    Close Website
    Upload File Via Form    ${UPLOAD_FILE_PATH}

Upload File Using Drag And Drop
    [Documentation]    Uploads a generated file via the drag & drop zone. This case is split from the
    ...    form-upload case so each test keeps a single objective (atomicity), as the guidelines
    ...    require; the Exercises list both methods under one case.
    ...    Precondition keyword: `Prepare Upload Test`. Postcondition removes the temp file.
    [Setup]    Prepare Upload Test
    [Teardown]    Run Keywords    Remove File    ${UPLOAD_FILE_PATH}    AND    Close Website
    Upload File Via Drag And Drop    ${UPLOAD_FILE_PATH}


*** Keywords ***
Prepare Upload Test
    [Documentation]    Reusable precondition for the upload tests. Opens the upload page and creates a
    ...    temporary file with random content, exposing its path as ${UPLOAD_FILE_PATH} for both the
    ...    test body and the teardown.
    ...    Business steps: open upload page -> create random file -> publish its path to the test scope.
    Open Upload Page
    ${path}=    Create Upload File
    Set Test Variable    ${UPLOAD_FILE_PATH}    ${path}
