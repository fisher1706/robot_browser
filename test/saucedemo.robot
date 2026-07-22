*** Settings ***
Documentation       SauceDemo portal test suite. Each test is atomic and independent: it opens its own
...                 browser session in the precondition (`[Setup]`) and closes it in the postcondition
...                 (`[Teardown]`). All business logic lives in the imported Page Objects; the test
...                 cases only describe the business flow.
Resource            ../src/saucedemo_shared.resource
Test Tags           saucedemo


*** Test Cases ***
Valid Login With Standard User
    [Documentation]    Verifies the standard user can log in and reach the products page.
    ...    Precondition keyword: `Open SauceDemo Login Page`.
    [Setup]    Open SauceDemo Login Page
    [Teardown]    Close Website
    Enter Username    ${valid_username}
    Enter Password    ${password}
    Submit Login
    Verify Products Page Is Visible

Add Two Products To Cart
    [Documentation]    Verifies two products can be added to the cart and are both present in it with
    ...    the correct cart counter.
    ...    Precondition keyword: `Log In As Standard User` (reuses the valid-login flow).
    [Setup]    Log In As Standard User
    [Teardown]    Close Website
    Add Product To Cart    ${product_one}
    Add Product To Cart    ${product_two}
    Verify Cart Item Count    ${expected_cart_count}
    Open Cart
    Verify Product Is In Cart    ${product_one}
    Verify Product Is In Cart    ${product_two}
    Verify Cart Contains Exactly    ${expected_cart_count}
