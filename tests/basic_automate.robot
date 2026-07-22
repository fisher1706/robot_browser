*** Settings ***
Documentation   This is a basic Robot Framework test suite that demonstrates the use of keywords and test cases.

Library    Browser

*** Variables ***
${URL}   https://marketsquare.github.io/robotframework-browser/Browser.html
${SEARCH_FIELD}   //input[@placeholder='Search']
${CLICK_BROWSER_KEYWORD}    //*[@id="keyword-shortcuts-container"]/li[16]/a

*** Keywords ***
Open Webpage
    Open Browser    ${URL}
    
Search Keyword
    Fill Text    ${SEARCH_FIELD}    Download
    
Click Keyword
    Click    ${CLICK_BROWSER_KEYWORD}
        

*** Test Cases ***
Open Browser Page
    Open Webpage
    Search Keyword
    Click Keyword
