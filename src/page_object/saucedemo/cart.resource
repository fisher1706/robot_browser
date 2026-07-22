*** Settings ***
Documentation       Page Object for the SauceDemo cart page. Groups the functional verification
...                 keywords used to assert the cart content.


*** Variables ***
${SD_CART_LIST}             .cart_list
${SD_CART_ITEM_NAME}        .cart_item .inventory_item_name
# Parameterised locator template: the cart item whose name is {name}.
${SD_CART_ITEM_BY_NAME}     .cart_item .inventory_item_name:text-is("{name}")


*** Keywords ***
Verify Cart Page Is Visible
    [Documentation]    Functional verification that the cart page (cart list) is displayed.
    Wait For Elements State    ${SD_CART_LIST}    visible

Verify Product Is In Cart
    [Documentation]    Verifies the product named ${name} is present in the cart.
    [Arguments]    ${name}
    ${item}=    Replace String    ${SD_CART_ITEM_BY_NAME}    {name}    ${name}
    Wait For Elements State    ${item}    visible

Verify Cart Contains Exactly
    [Documentation]    Verifies the cart holds exactly ${count} items (no unexpected extras).
    [Arguments]    ${count}
    Get Element Count    ${SD_CART_ITEM_NAME}    ==    ${count}
