*** Settings ***
Documentation     A resource file with reusable keywords and variables.
...
...               The system specific keywords created here form our own
...               domain specific language. They utilize keywords provided
...               by the imported SeleniumLibrary.
Library           SeleniumLibrary

*** Variables ***
${SERVER}         localhost:7272
${BROWSER}        Firefox
${DELAY}          0
${VALID USER}     demo
${VALID PASSWORD}    mode
${Registration URL}    http://${SERVER}/Registration.html
${Success URL}      http://${SERVER}/Success.html

*** Keywords ***
Open Event Registration Page
    Open Browser    ${Registration URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Registration Page Should Be Open

Registration Page Should Be Open
    Title Should Be    Event Registration

Go To Registration Page
    Go To    ${Registration URL}
    Registration Page Should Be Open

Input First name
    [Arguments]    ${firstname}
    Input Text    firstname    ${firstname}
	
Input Last name
    [Arguments]    ${lastname}
    Input Text    lastname    ${lastname}

Input Organization
    [Arguments]    ${organization}
    Input Text    organization    ${organization}
	
Input Email
    [Arguments]    ${email}
    Input Text    email    ${email}
	
Input Phone
    [Arguments]    ${phone}
    Input Text    phone    ${phone}

Submit RegisterButton
    Click Button    registerButton

Success Page Should Be Open
    Location Should Contain    ${Success URL}
    Title Should Be    Success
	
Page Should Remain On Registration Page
    Location Should Contain    ${Registration URL}
	Registration Page Should Be Open
	
Error Text
	[Arguments]    ${Error}
    Element Text Should Be    id=errors    ${Error}
