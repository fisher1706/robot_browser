# Test Cases Implementation with Browser Library

## ✅ SauceDemo Test Cases

### 📊 Test Data

| Field | Value |
|------|--------|
| Valid Username | `standard_user` |
| Blocked Username | `locked_out_user` |
| Password | `secret_sauce` |
| Products | `Sauce Labs Backpack`, `Sauce Labs Bike Light` |

---

### Test Case 1 – Valid Login

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser and navigate to page | Login page visible | URL: https://www.saucedemo.com/ |
| 1 | Enter username | Username field populated | Data: standard_user |
| 2 | Enter password | Password NOT visible (masked) | Data: secret_sauce |
| 3 | Click "Login" button | Redirect to products page | - |
| Verify | Verify products list presence | Products list visible | - |
| Teardown | Close browser | Browser closed | - |

---

### Test Case 2 – Add Products to Cart

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Perform valid login | Products list visible | User: standard_user, Pass: secret_sauce |
| 1 | Add product 1 | Button changes to "Remove" | Product: Sauce Labs Backpack |
| 2 | Add product 2 | Button changes to "Remove" | Product: Sauce Labs Bike Light |
| 3 | Open cart | Cart counter = 2 | - |
| Verify | Verify products in cart | 2 correct products present | Expected products: Sauce Labs Backpack, Sauce Labs Bike Light |
| Teardown | Close browser | Browser closed | - |

---

## ✅ The Internet Test Cases

### Test Case 1 – Add/Remove Elements

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/add_remove_elements/ |
| 1 | Click "Add Element" button | "Delete" button visible | - |
| 2 | Click "Delete" button | "Delete" button no longer visible | - |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 2 – Dropdown

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/dropdown |
| 1 | Verify no option selected | "Please select an option" displayed | - |
| 2 | Select "Option 1" | "Option 1" selected | - |
| 3 | Select "Option 2" | "Option 2" selected | - |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 3 – Login

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/login |
| 1 | Enter username | String "tomsmith" populated and visible | Data: tomsmith |
| 2 | Enter password | Password NOT visible (masked) | Data: SuperSecretPassword! |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 4 – Horizontal Slider

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/horizontal_slider |
| 1 | Randomly choose number between 1 and 5 | - | Store chosen number for verification |
| 2 | Use mouse to move slider to chosen value | Chosen number displayed | Use drag action |
| 3 | Return slider to zero | Zero displayed near slider | - |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 5 – Checkboxes

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/checkboxes |
| 1 | Verify initial page state | "checkbox 1" unchecked, "checkbox 2" checked | Initial state verification |
| 2 | Select "checkbox 1" | Both checkboxes checked | - |
| 3 | Deselect all checkboxes | All checkboxes unchecked | - |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 6 – Basic Auth

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser with auth | Browser window appears | URL: https://admin:admin@the-internet.herokuapp.com/basic_auth (use HTTP Basic Auth) |
| 1 | Verify authentication successful | Authentication success page displayed | Username: admin, Password: admin |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 7 – jQuery UI Menu

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/jqueryui/menu |
| 1 | Click on "Enabled" link | "Enabled" menu displayed | - |
| 2 | Hover mouse over "Enabled" menu | Submenu with "Downloads" displayed | Use hover action |
| 3 | Randomly choose and click PDF, CSV or Excel | File of selected type downloaded | Store random choice, verify download |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 8 – Key Presses

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/key_presses |
| 1 | Click on text field | No character indicated as "pressed" | Focus on input field |
| 2 | Type "supercalifragilistichespiralidoso" | Letter "O" displayed as pressed key | Last character of word |
| 3 | Clear inserted text | - | Clear input field |
| 4 | Type "supercalifragilis" | Letter "S" displayed as pressed key | Last character of word |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 9 – Context Menu

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/context_menu |
| 1 | Move mouse to center of dashed area | - | Calculate center pixel of box |
| 2 | Right-click mouse button | Context menu appears | Verify alert with text "You selected a context menu" |
| 3 | Accept alert | Alert dismissed | - |
| 4 | Move mouse 100px from right window border | - | Calculate position |
| 5 | Right-click mouse button | Context menu does NOT appear | No alert should appear |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 10 – Entry Ad

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/entry_ad |
| 1 | If modal window displayed, press "Close" | Modal window not displayed | Handle conditional element |
| 2 | Refresh page 3 times | Modal window not displayed anymore | Use loop for refreshes |
| 3 | Click "click here" link | - | Re-enable modal |
| 4 | Refresh page once | Modal window displayed | Verify modal reappears |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 11 – File Download

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/download |
| 1 | Randomly choose one displayed link and save filename | - | Store filename for verification |
| 2 | Click on link | File downloaded correctly to PC | Verify file exists in download folder |
| Teardown | Close browser | Browser window disappears | Clean up downloaded file |

---

### Test Case 12 – TinyMCE

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/tinymce |
| 1 | Enter random 100-character text | Text correctly displayed | Generate random text, switch to iframe |
| 2 | Select all text and press CTRL+B | Text transformed to bold | Verify bold formatting applied |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 13 – Status Codes

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/status_codes |
| 1 | Randomly choose number: 200, 301, 404, or 500 | - | Store chosen number |
| 2 | Click link showing chosen number | Page loaded with HTTP Status equal to chosen number | Verify status code in response or page content |
| Teardown | Close browser | Browser window disappears | - |

---

### Test Case 14 – File Upload

| Step | Action | Expected | Notes |
|------|--------|----------|-------|
| Setup | Open browser | Browser window appears | URL: https://the-internet.herokuapp.com/upload |
| 1 | Create file containing random 100-character text | File successfully generated | Create temp file, store path and name |
| 2 | Upload file using "Choose File" and "Upload" buttons | Success message displays correct filename | Standard upload method |
| 3 | Upload file using drag&drop and "Upload" button | Success message displays correct filename | Alternative upload method (if supported by Browser Library) |
| Teardown | Close browser | Browser window disappears | Clean up created file |

---

## 📝 Implementation Notes

1. **Browser Library**: Use Robot Framework's Browser Library (Playwright-based)
2. **Data Generation**: Use Robot Framework's built-in keywords or Python libraries for random data
3. **File Operations**: Use OperatingSystem library for file creation/verification
4. **Assertions**: Use Browser Library's built-in assertion keywords
5. **Waits**: Implement explicit waits where necessary for dynamic elements
6. **Screenshots**: Capture screenshots on failures for debugging
7. **Clean-up**: Ensure proper teardown to clean temporary files and close browsers