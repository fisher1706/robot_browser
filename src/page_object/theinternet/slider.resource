*** Settings ***
Documentation       Page Object for the "Horizontal Slider" page. Groups the business keywords for
...                 choosing a random target value, moving the slider to it and resetting it to zero.


*** Variables ***
${SLIDER_URL}               https://the-internet.herokuapp.com/horizontal_slider
${SLIDER_INPUT}             input[type="range"]
${SLIDER_VALUE}             \#range
# The slider has step=0.5, so two ArrowRight presses advance it by one whole unit.
${SLIDER_PRESSES_PER_UNIT}  ${2}


*** Keywords ***
Open Slider Page
    [Documentation]    Precondition. Opens the Horizontal Slider page and verifies the slider is
    ...    visible.
    Open Website    ${SLIDER_URL}
    Wait For Elements State    ${SLIDER_INPUT}    visible

Choose Random Slider Value
    [Documentation]    Returns a random integer between ${slider_min} and ${slider_max} (inclusive) as
    ...    the slider target, so the test can store it for verification.
    ${value}=    Evaluate    random.randint(${slider_min}, ${slider_max})    modules=random
    ${value}=    Convert To String    ${value}
    RETURN    ${value}

Set Slider To Value
    [Documentation]    Moves the slider to ${value} and verifies the displayed value matches.
    ...    Implementation note (documented guideline exception): the exercise asks for a mouse drag,
    ...    but a pixel drag cannot deterministically land on an exact value. The slider is therefore
    ...    focused with a mouse click, reset to zero, then stepped to the exact target with keyboard
    ...    events (Browser Library best practice for range inputs).
    [Arguments]    ${value}
    Click    ${SLIDER_INPUT}
    Press Keys    ${SLIDER_INPUT}    Home
    ${presses}=    Evaluate    int(${value}) * ${SLIDER_PRESSES_PER_UNIT}
    FOR    ${index}    IN RANGE    ${presses}
        Press Keys    ${SLIDER_INPUT}    ArrowRight
    END
    Get Text    ${SLIDER_VALUE}    ==    ${value}

Reset Slider To Zero
    [Documentation]    Returns the slider to zero (Home key) and verifies "0" is displayed.
    Press Keys    ${SLIDER_INPUT}    Home
    Get Text    ${SLIDER_VALUE}    ==    0
