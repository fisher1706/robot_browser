*** Settings ***
Documentation       Page Object for the "File Upload" page. Groups the business keywords for creating a
...                 temporary file and uploading it via the standard form and via drag & drop.


*** Variables ***
${UPLOAD_URL}               https://the-internet.herokuapp.com/upload
${UP_FILE_INPUT}            \#file-upload
${UP_SUBMIT}                \#file-submit
${UP_RESULT}                \#uploaded-files
# Dropzone appends a hidden file input to the DOM; setting files on it emulates a drag & drop upload.
${UP_DROPZONE_INPUT}        .dz-hidden-input
${UP_DROPZONE_FILENAME}     \#drag-drop-upload .dz-filename


*** Keywords ***
Open Upload Page
    [Documentation]    Precondition. Opens the File Upload page and verifies the file input is present.
    Open Website    ${UPLOAD_URL}
    Wait For Elements State    ${UP_FILE_INPUT}    attached

Create Upload File
    [Documentation]    Creates a temporary file containing 100 random characters and returns its
    ...    absolute path. The caller is responsible for removing it in the postcondition.
    ${content}=    Generate Random Text    100
    ${name}=    Generate Random String    8    [LETTERS]
    ${path}=    Set Variable    ${OUTPUT_DIR}/upload_${name}.txt
    Create File    ${path}    ${content}
    File Should Exist    ${path}
    RETURN    ${path}

Upload File Via Form
    [Documentation]    Uploads ${path} using the standard "Choose File" + "Upload" buttons and verifies
    ...    the success page shows the uploaded filename.
    [Arguments]    ${path}
    ${name}=    Evaluate    os.path.basename(r"${path}")    modules=os
    Upload File By Selector    ${UP_FILE_INPUT}    ${path}
    Click    ${UP_SUBMIT}
    Get Text    ${UP_RESULT}    ==    ${name}

Upload File Via Drag And Drop
    [Documentation]    Uploads ${path} through the drag & drop zone (the Browser Library-supported
    ...    equivalent of a drag&drop upload) and verifies the filename preview shows the uploaded file.
    [Arguments]    ${path}
    ${name}=    Evaluate    os.path.basename(r"${path}")    modules=os
    Upload File By Selector    ${UP_DROPZONE_INPUT}    ${path}
    Get Text    ${UP_DROPZONE_FILENAME}    *=    ${name}
