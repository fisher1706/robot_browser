*** Settings ***
Documentation       Portal Test Library for the SauceDemo SUT. Centralises the import of every Page
...                 Object of the portal, the shared browser configuration (via `common.resource`)
...                 and the portal business data (via YAML). Test suites import only this file.
...
...                 NOTE (documented exception): the guidelines assume one Test Automation Solution
...                 per portal. This repository intentionally hosts two portals (SauceDemo and
...                 The Internet); each keeps its own Portal Test Library and Page Object subfolder.
Resource            common.resource
Resource            page_object/saucedemo/login.resource
Resource            page_object/saucedemo/products.resource
Resource            page_object/saucedemo/cart.resource
Variables           ../resources/saucedemo.yaml
