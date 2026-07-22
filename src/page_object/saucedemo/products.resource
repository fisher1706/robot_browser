*** Settings ***
Documentation       Page Object for the SauceDemo products (inventory) page. Groups the business
...                 keywords for adding products to the cart, the products-to-cart transition and the
...                 related functional verifications.


*** Variables ***
${SD_INVENTORY_LIST}        .inventory_list
${SD_PAGE_TITLE}            .title
${SD_CART_BADGE}            .shopping_cart_badge
${SD_CART_LINK}             .shopping_cart_link
# Parameterised locator template: the add/remove button of the item whose name is {name}.
# The {name} placeholder is resolved inside the keyword, so no locator leaks into the test.
${SD_ITEM_BUTTON}           .inventory_item:has(.inventory_item_name:text-is("{name}")) >> button


*** Keywords ***
Verify Products Page Is Visible
    [Documentation]    Functional verification that the products list is displayed and the page title
    ...    reads "Products".
    Wait For Elements State    ${SD_INVENTORY_LIST}    visible
    Get Text    ${SD_PAGE_TITLE}    ==    Products

Add Product To Cart
    [Documentation]    Adds the product named ${name} to the cart and verifies its button switched to
    ...    "Remove", confirming the product was added.
    [Arguments]    ${name}
    ${button}=    Replace String    ${SD_ITEM_BUTTON}    {name}    ${name}
    Click    ${button}
    Get Text    ${button}    ==    Remove

Open Cart
    [Documentation]    Transition keyword (products -> cart). Opens the shopping cart and verifies the
    ...    cart page is shown (delegated to the Cart page object).
    Click    ${SD_CART_LINK}
    Verify Cart Page Is Visible

Verify Cart Item Count
    [Documentation]    Verifies the shopping-cart badge shows ${count} items.
    [Arguments]    ${count}
    Get Text    ${SD_CART_BADGE}    ==    ${count}
