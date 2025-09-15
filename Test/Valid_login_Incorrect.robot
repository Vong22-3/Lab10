*** Settings ***
Documentation     A test suite with a single test for Event Registration.

Resource          resource.robot

*** Test Cases ***
Valid Registration without First Name
    [Documentation]    Valid Registration Without First Name
    Open Event Registration Page
	
    Input Last Name     Sodsai
	Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			*Please enter your first name!!
    [Teardown]    Close Browser
	
Valid Registration without Last Name
    [Documentation]    Valid Registration Without Last Name
    Open Event Registration Page
	Input First Name    Somsri
	
	Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			*Please enter your last name!!
    [Teardown]    Close Browser
	
Valid Registration without Name
    [Documentation]    Valid Registration Without Name
    Open Event Registration Page
	
	
	Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			*Please enter your name!!
    [Teardown]    Close Browser
	
Valid Registration without Email
    [Documentation]    Valid Registration Without Email
    Open Event Registration Page
	Input First Name    Somsri
    Input Last Name     Sodsai
	Input Organization  CS KKU
	
    Input Phone         081-001-1234
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			*Please enter your email!!
    [Teardown]    Close Browser
	
Valid Registration without Phone Number
    [Documentation]    Valid Registration Without Phone Number
    Open Event Registration Page
	Input First Name    Somsri
    Input Last Name     Sodsai
	Input Organization  CS KKU
    Input Email         somsri@kkumail.com
	
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			*Please enter your phone number!!
    [Teardown]    Close Browser
	
Invalid Registration Phone Number
    [Documentation]    Invalid Registration Phone Number
    Open Event Registration Page
	Input First Name    Somsri
    Input Last Name     Sodsai
	Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         1234
    Submit RegisterButton
	Page Should Remain On Registration Page
	Error Text			Please enter a valid phone number!!
    [Teardown]    Close Browser