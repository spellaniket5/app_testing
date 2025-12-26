*** Settings ***
Library    AppiumLibrary
Resource    ../pages/login_page.robot

*** Variables ***
${username}    john
${password}    invalid
${error_msg}    Username and password do not match any user in this service.

*** Test Cases ***
Invalid Login
    Open App
    Input Username    ${username}
    Input Password    ${password}
    Hide Keyboard
    Click Login Button
    Validation    ${error_msg}