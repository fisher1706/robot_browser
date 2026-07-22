*** Settings ***
Documentation       Portal Test Library for the "The Internet" (herokuapp) SUT. Centralises the import
...                 of every Page Object of the portal, the shared browser configuration (via
...                 `common.resource`) and the portal business data (via YAML). Test suites import
...                 only this file.
...
...                 NOTE (documented exception): the guidelines assume one Test Automation Solution
...                 per portal. This repository intentionally hosts two portals (SauceDemo and
...                 The Internet); each keeps its own Portal Test Library and Page Object subfolder.
Resource            common.resource
Resource            page_object/theinternet/addremove.resource
Resource            page_object/theinternet/dropdown.resource
Resource            page_object/theinternet/login.resource
Resource            page_object/theinternet/slider.resource
Resource            page_object/theinternet/checkboxes.resource
Resource            page_object/theinternet/basicauth.resource
Resource            page_object/theinternet/menu.resource
Resource            page_object/theinternet/keypresses.resource
Resource            page_object/theinternet/contextmenu.resource
Resource            page_object/theinternet/entryad.resource
Resource            page_object/theinternet/download.resource
Resource            page_object/theinternet/tinymce.resource
Resource            page_object/theinternet/statuscodes.resource
Resource            page_object/theinternet/upload.resource
Variables           ../resources/theinternet.yaml
