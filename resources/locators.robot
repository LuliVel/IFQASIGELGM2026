*** Variables ***

${BTN_LOGIN}       xpath=//button[contains(.,'Log in')]

${TXT_USERNAME}    xpath=//form[@id='login']//input[@tabindex='1']

${TXT_PASSWORD}    xpath=//form[@id='login']//input[@tabindex='2']

${BTN_SIGNIN}      xpath=//button[@form='login']

${LBL_HELLO}       xpath=//span[contains(.,'Hello')]

# FECHAS

${TXT_DEPARTURE}       xpath=(//input[@role='input'])[3]

${TXT_RETURN}          xpath=(//input[@role='input'])[4]


# PASAJEROS

${TXT_ADULTS}          xpath=//input[contains(@value,'Adults')]

${TXT_CHILDREN}        xpath=//input[contains(@value,'Children')]


# BOTONES

${BTN_SEARCH}          xpath=//button[contains(.,'Select Destination')]

${BTN_BOOK}            xpath=//button[contains(.,'Book')]