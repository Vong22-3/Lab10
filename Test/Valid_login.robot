*** Settings ***
Documentation     A test suite with a single test for Event Registration.

Resource          resource.robot

*** Test Cases ***
Valid Registration
    [Documentation]    Valid Registration
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Submit RegisterButton
    Success Page Should Be Open
    [Teardown]    Close Browser

Valid Registration without Organization
    [Documentation]    Valid Registration Without Organization
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Submit RegisterButton
    Success Page Should Be Open
    [Teardown]    Close Browser