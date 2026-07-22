*** Settings ***
Documentation       Page Object for the "Dropdown" page. Groups the business keywords for selecting
...                 options and verifying the current selection.


*** Variables ***
${DROPDOWN_URL}             https://the-internet.herokuapp.com/dropdown
${DD_SELECT}                \#dropdown


*** Keywords ***
Open Dropdown Page
    [Documentation]    Precondition. Opens the Dropdown page and verifies the select element is
    ...    visible.
    Open Website    ${DROPDOWN_URL}
    Wait For Elements State    ${DD_SELECT}    visible

Verify No Option Selected
    [Documentation]    Verifies the default placeholder option "Please select an option" is selected.
    Get Selected Options    ${DD_SELECT}    label    ==    Please select an option

Select Dropdown Option
    [Documentation]    Selects the option labelled ${option} and verifies it becomes the selected one.
    [Arguments]    ${option}
    Select Options By    ${DD_SELECT}    label    ${option}
    Get Selected Options    ${DD_SELECT}    label    ==    ${option}
