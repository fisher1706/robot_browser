*** Settings ***
Documentation       Page Object for the "Add/Remove Elements" page. Groups the business keywords for
...                 adding and removing a dynamic element.


*** Variables ***
${ADD_REMOVE_URL}           https://the-internet.herokuapp.com/add_remove_elements/
${AR_ADD_BUTTON}            button[onclick="addElement()"]
${AR_DELETE_BUTTON}         .added-manually


*** Keywords ***
Open Add Remove Page
    [Documentation]    Precondition. Opens the Add/Remove Elements page and verifies the "Add Element"
    ...    button is visible.
    Open Website    ${ADD_REMOVE_URL}
    Wait For Elements State    ${AR_ADD_BUTTON}    visible

Add Element
    [Documentation]    Clicks "Add Element" and verifies a "Delete" button appears.
    Click    ${AR_ADD_BUTTON}
    Wait For Elements State    ${AR_DELETE_BUTTON}    visible

Delete Element
    [Documentation]    Clicks "Delete" and verifies the "Delete" button is no longer present.
    Click    ${AR_DELETE_BUTTON}
    Wait For Elements State    ${AR_DELETE_BUTTON}    detached
