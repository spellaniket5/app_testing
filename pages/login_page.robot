*** Settings ***
Library    AppiumLibrary

*** Variables ***
${REMOTE_URL}    http://127.0.0.1:4723
${PLATFORM_NAME}    Android
${DEVICE_NAME}    emulator-5554
${APP_PACKAGE}    com.swaglabsmobileapp
${APP_ACTIVITY}    com.swaglabsmobileapp.MainActivity
${text_path}    xpath=//android.widget.TextView[@text="Username and password do not match any user in this service."]

*** Keywords ***
Open App
    Open Application    ${REMOTE_URL}    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}    automationName=Uiautomator2

Input Username
    [Arguments]    ${user}
    Wait Until Page Contains Element    accessibility_id=test-Username    10s
    Input Text    accessibility_id=test-Username    ${user}

Input Password
    [Arguments]    ${pass}
    Input Text    accessibility_id=test-Password    ${pass}

Click Login Button
    Click Element    accessibility_id=test-LOGIN

Validation
    [Arguments]    ${error_message}
    Wait Until Element Is Visible    accessibility_id=test-Error message   10s
    Element Should Contain Text    ${text_path}    ${error_message}