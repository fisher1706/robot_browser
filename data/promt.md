# Prompt for Claude

Your task is to implement automated tests based on the test cases described in the **Exercises.md** file.

Before writing any code, carefully read and strictly follow all requirements described in **Giudelines.md**. 
The implementation must fully comply with these guidelines.

## Requirements

1. Use **Robot Framework** with the **Browser Library**.
2. Implement the test cases exactly as described in **Exercises.md**.
3. Follow all architectural, coding, and naming conventions from **Giudelines.md**, including (but not limited to):

   * project structure;
   * Page Object Model (POM);
   * keyword organization;
   * locator strategy;
   * coding style;
   * test independence;
   * documentation requirements;
   * test data management;
   * Browser Library best practices.
4. Do not violate any mandatory rules from the guidelines. If a test case requires functionality that conflicts with the guidelines, explain the conflict before implementing it and choose the solution that best complies with the documented rules.
5. Keep all business logic inside reusable keywords and Page Objects. Test cases should only describe the business flow.
6. Do not place locators directly inside test cases.
7. Every test case and every custom keyword must include a `[Documentation]` section.
8. Ensure that every test is:

   * atomic;
   * independent;
   * focused on a single objective.
9. Do not use logical constructs (`IF`, `ELSE`, `FOR`, `WHILE`, `TRY/EXCEPT`) inside test cases. If such logic is required, implement it inside reusable keywords as allowed by the guidelines.
10. Use explicit Browser Library assertions and waits where appropriate.
11. Use YAML for test data whenever business data is required.
12. Follow the recommended Browser Library locator strategy (prefer text selectors, roles, CSS selectors, reusable locator variables, etc.).

## Expected Output

Generate the complete Robot Framework solution, including:

* test suite(s);
* Page Object resource files;
* shared resource files;
* reusable keywords;
* variables/resources if needed;
* YAML test data files (when applicable).

Whenever creating a new file, specify its relative path in the project structure before its contents.

Do not omit any required implementation. Produce production-ready code that fully complies with **Giudelines.md** while implementing every applicable test case from **Exercises.md**.
