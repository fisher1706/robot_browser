*** Settings ***
Documentation       Page Object for the "File Download" page. Groups the business keywords for picking
...                 a random file link and downloading it.


*** Variables ***
${DOWNLOAD_URL}             https://the-internet.herokuapp.com/download
${DL_LINKS}                 .example a


*** Keywords ***
Open Download Page
    [Documentation]    Precondition. Opens the File Download page (with downloads enabled) and verifies
    ...    the download links are visible.
    Open Website With Downloads    ${DOWNLOAD_URL}
    Wait For Elements State    ${DL_LINKS} >> nth=0    visible

Choose Random Download Link
    [Documentation]    Picks a random file link on the page and returns its displayed filename, so the
    ...    test can store it for verification.
    ${count}=    Get Element Count    ${DL_LINKS}
    ${index}=    Evaluate    random.randint(0, ${count} - 1)    modules=random
    ${filename}=    Get Text    ${DL_LINKS} >> nth=${index}
    RETURN    ${filename}

Download File And Verify
    [Documentation]    Downloads the file named ${filename} and verifies it is stored on disk with the
    ...    expected suggested filename.
    [Arguments]    ${filename}
    ${download}=    Promise To Wait For Download
    Click    ${DL_LINKS} >> text="${filename}"
    ${file}=    Wait For    ${download}
    File Should Exist    ${file}[saveAs]
    Should Be Equal    ${file}[suggestedFilename]    ${filename}
