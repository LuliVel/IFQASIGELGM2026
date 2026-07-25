*** Variables ***

# LOGIN
${BTN_LOGIN}          xpath=//button[contains(.,'Log in')]
${TXT_USERNAME}       xpath=//form[@id='login']//input[@tabindex='1']
${TXT_PASSWORD}       xpath=//form[@id='login']//input[@tabindex='2']
${BTN_SIGNIN}         xpath=//button[@form='login']
${LBL_HELLO}          xpath=//span[contains(.,'Hello')]

# FECHAS
${TXT_DEPARTURE}      xpath=(//input[@role='input'])[3]
${TXT_RETURN}         xpath=(//input[@role='input'])[4]

# PASAJEROS
${TXT_ADULTS}       xpath=//*[@id="app"]/div/section[1]/div[3]/div/div[3]/div/input
${TXT_CHILDREN}       xpath=//input[contains(@value,'Children')]

# BÚSQUEDA
${BTN_SEARCH}         xpath=//*[@id="app"]/div/section[1]/div[4]/button

# RESULTADOS
${LBL_DESTINO}        xpath=//*[@id="app"]/div/section[2]/div[5]/div/div/div[1]/div[2]/div/h5
${IMG_DESTINO}        xpath=//*[@id="app"]/div/section[2]/div[5]/div/div/div[1]/div[1]/div
${LBL_PRECIO}         xpath=//*[@id="app"]/div/section[2]/div[5]/div/div/div[1]/div[4]/span
${BTN_BOOK}           xpath=//*[@id="app"]/div/section[2]/div[5]/div/div/div[1]/div[4]/button
# OPCIONES ADULTOS
${OPT_ADULT_1}      xpath=//li[normalize-space()='1']
${OPT_ADULT_3}      xpath=//li[normalize-space()='3']
${OPT_ADULT_4}      xpath=//li[normalize-space()='4']
${OPT_ADULT_2}      xpath=//li[normalize-space()='2']

${DAY_DEPARTURE}      xpath=//span[normalize-space()='25']
${DAY_RETURN}         xpath=//span[normalize-space()='28']
