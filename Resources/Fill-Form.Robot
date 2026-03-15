*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Variables    ../variables.py

*** Variables ***
${BROWSER}      chrome
${URL}          https://54.161.107.30/index.php?option=com_sppagebuilder&view=page&id=199
${SELSPEED}     0.1s

*** Test Cases ***
Fill form with data from CSV And JSON

    Open Browser With SSL
    Set Selenium Speed    ${SELSPEED}
    Wait Until Element Is Visible    id=addFormBtn    timeout=15s
          
    ${n}=    Set Variable    1
    FOR    ${row}    IN    @{CSV_DATA}[4:]
        Scroll Element Into View    id=addFormBtn
        Wait Until Element Is Enabled    id=addFormBtn    timeout=10s
        Execute JavaScript    document.getElementById('addFormBtn').click();
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[1]    ${row['name']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[2]    ${row['street']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[3]    ${row['city']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[4]    ${row['state']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[5]    ${row['zip']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[6]    ${row['country']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[7]    ${row['phone']}
        ${n}=    Evaluate    ${n} + 1
    END    
    FOR    ${addr}    IN    @{JSON_DATA['addresses']}[5:]
        Scroll Element Into View    id=addFormBtn
        Wait Until Element Is Enabled    id=addFormBtn    timeout=10s
        Execute JavaScript    document.getElementById('addFormBtn').click();
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[1]    ${addr['name']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[2]    ${addr['street']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[3]    ${addr['city']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[4]    ${addr['state']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[5]    ${addr['zip']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[6]    ${addr['country']}
        Input Text    xpath=//div[@id='formContainer']/div[${n}]/input[7]    ${addr['phone']}
        ${n}=    Evaluate    ${n} + 1
    END
    Handle Cookie Banner
    Click Element    id=submitAllForms
    Close Browser



*** Keywords ***
Handle Cookie Banner
    ${cookie_action}=    Get Environment Variable    COOKIES    Accept
    
    ${banner_present}=    Run Keyword And Return Status    Wait Until Element Is Visible    id:easycookieinfo    timeout=10s
    
    IF    ${banner_present}
        IF    '${cookie_action}' == 'Accept'
            Click Element    xpath://span[@class='accept']//a
            Log    Cookie accepted
        ELSE IF    '${cookie_action}' == 'Decline'
            Click Element    xpath://span[@class='decline']//a
            Log    Cookie declined
        END
        Sleep    1s    # wait for banner to close
    END

Open Browser With SSL
    IF    '${BROWSER}' == 'chrome'
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
        Call Method    ${options}    add_argument    --ignore-certificate-errors
        
        Open Browser    ${URL}    chrome    options=${options}

    ELSE IF    '${BROWSER}' == 'firefox'
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].FirefoxOptions()    sys, selenium.webdriver
        
        Open Browser    ${URL}    firefox    options=${options}

    ELSE IF    '${BROWSER}' == 'edge'
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    sys, selenium.webdriver
        Call Method    ${options}    add_argument    --ignore-certificate-errors
      
        Open Browser    ${URL}    edge    options=${options}
    END