*** Settings ***
Library    SeleniumLibrary
Library    String
Resource   variables.robot

*** Keywords ***

# ----------------------------
# AUTH / LOGIN / REGISTER
# ----------------------------
Ouvrir Application
    [Arguments]    ${url}    ${browser}
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    5s
    Register Keyword To Run On Failure    Capture Page Screenshot
    Log    Navigateur ouvert sur ${url}

Fermer Application
    Close Browser
    Log    Navigateur fermé

Remplir Email
    [Arguments]    ${email}
    Wait Until Element Is Visible    ${EMAIL_INPUT}    10s
    Clear Element Text    ${EMAIL_INPUT}
    Input Text    ${EMAIL_INPUT}    ${email}
    Log    Email "${email}" saisi

Remplir Password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${PASSWORD_INPUT}    10s
    Clear Element Text    ${PASSWORD_INPUT}
    Input Text    ${PASSWORD_INPUT}    ${password}
    Log    Mot de passe saisi

Remplir Confirm Password
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${CONFIRM_PASSWORD_INPUT}    10s
    Input Text    ${CONFIRM_PASSWORD_INPUT}    ${password}
    Log    Confirm Password saisi

Cliquer Login
    Click Element    ${LOGIN_BUTTON}
    Log    Bouton Login cliqué

Cliquer Register
    Wait Until Element Is Visible    ${REGISTER_LINK}    10s
    Click Element    ${REGISTER_LINK}
    Log    Lien Register cliqué


Vérifier Popup Invalid Credentials
    Wait Until Element Is Visible    ${POPUP_DIALOG}    10s
    Element Should Contain    ${POPUP_TEXT}    Invalid credentials
    Log    Popup "Invalid credentials" affiché
    Click Element    ${POPUP_OK}
    Log    Popup fermé

Vérifier Redirection
    [Arguments]    ${url_part}
    Wait Until Location Contains    ${url_part}    15s
    Log    Redirection vers "${url_part}" réussie

Créer Email Aléatoire
    ${rand}=    Generate Random String    5    [LETTERS]
    ${email}=   Set Variable    user_${rand}@test.fr
    Log    Email aléatoire créé: ${email}
    RETURN    ${email}


# ----------------------------
# TASK MANAGEMENT
# ----------------------------

Add New Task
    [Arguments]    ${title}    ${description}
    Click Element    ${ADD_ICON}
    Wait Until Element Is Visible    ${TITLE_INPUT}    10s
    Input Text    ${TITLE_INPUT}    ${title}
    Input Text    ${DESC_INPUT}    ${description}
    Click Button    ${ADD_TASK_BUTTON}
    Wait Until Page Contains    ${title}    15s
    Log    Tâche "${title}" ajoutée

Verify Task Exists
    [Arguments]    ${title}
    Wait Until Page Contains    ${title}    15s
    Log    Tâche "${title}" trouvée

Toggle Task Checkbox
    [Arguments]    ${title}
    ${TASK_CONTAINER}=  Set Variable      xpath=//span[contains(@class,'mat-mdc-list-item-title') and normalize-space()='${title}']/ancestor::div[contains(@class,'flex')]
    ${CHECKBOX}=    Set Variable    ${TASK_CONTAINER}//mat-checkbox//input[@type='checkbox']
    Scroll Element Into View    ${CHECKBOX}
    Wait Until Element Is Enabled    ${CHECKBOX}    5s
    Click Element    ${CHECKBOX}
    Log    Checkbox de la tâche "${title}" togglée

Open Task Menu
    [Arguments]    ${title}
    ${MENU_ICON}=   Set Variable     xpath=//span[contains(@class,'mat-mdc-list-item-title') and normalize-space()='${title}']/ancestor::div[contains(@class,'flex')]//button[.//mat-icon[normalize-space()='more_vert']]
    Scroll Element Into View    ${MENU_ICON}
    Wait Until Element Is Enabled    ${MENU_ICON}    10s
    Click Element    ${MENU_ICON}
    Sleep    0.5s
    Log    Menu ouvert pour la tâche "${title}"

Click Menu Item
    [Arguments]    ${menu_item_xpath}
    Wait Until Element Is Visible    ${menu_item_xpath}    10s
    Scroll Element Into View    ${menu_item_xpath}
    Wait Until Element Is Enabled    ${menu_item_xpath}    10s
    Click Element    ${menu_item_xpath}
    Log    Menu item cliqué

Edit Task
    [Arguments]    ${current_title}    ${new_title}    ${new_description}
    Open Task Menu    ${current_title}
    ${EDIT_MENU_BUTTON}=   Set Variable     xpath=//button[contains(@class,'mat-mdc-menu-item')]//span[normalize-space()='Edit']
    Click Menu Item    ${EDIT_MENU_BUTTON}
    Wait Until Element Is Visible    ${TITLE_INPUT}    5s
    Clear Element Text    ${TITLE_INPUT}
    Input Text    ${TITLE_INPUT}    ${new_title}
    Clear Element Text    ${DESC_INPUT}
    Input Text    ${DESC_INPUT}    ${new_description}
    Click Button    ${UPDATE_TASK_BUTTON}
    Wait Until Page Contains    ${new_title}    15s
    Log    Tâche "${current_title}" éditée vers "${new_title}"

Delete Task
    [Arguments]    ${title}
    Open Task Menu    ${title}
    ${DELETE_MENU_BUTTON}=  Set Variable   xpath=//button[contains(@class,'mat-mdc-menu-item')]//span[normalize-space()='Delete']
    Click Menu Item    ${DELETE_MENU_BUTTON}
    Wait Until Element Is Visible    ${CONFIRM_DIALOG}    10s
    Scroll Element Into View         ${CONFIRM_OK_BUTTON}
    Wait Until Element Is Enabled    ${CONFIRM_OK_BUTTON}    5s
    Click Element                    ${CONFIRM_OK_BUTTON}
    Wait Until Keyword Succeeds    15s    1s
    ...    Element Should Not Be Visible    xpath=//span[normalize-space()='${title}']/ancestor::div[contains(@class,'flex')]
    Log    Tâche "${title}" supprimée

Logout And Verify
    Scroll Element Into View    ${LOGOUT_ICON}
    Wait Until Element Is Enabled    ${LOGOUT_ICON}    5s
    Click Element    ${LOGOUT_ICON}
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    15s
    Log    Déconnexion réussie



















#*** Settings ***
#Library    SeleniumLibrary
#Library    String
#
#*** Variables ***
#${EMAIL_INPUT}        xpath=//input[@type="email"]
#${PASSWORD_INPUT}     xpath=//input[@formcontrolname="password"]
#${LOGIN_BUTTON}       xpath=//button[@type='submit']
#${REGISTER_LINK}      xpath=//a[contains(@href,"register")]
#${POPUP_DIALOG}       xpath=//taskmanager-error-dialog
#${POPUP_TEXT}         xpath=//taskmanager-error-dialog//div
#${POPUP_OK}           xpath=//taskmanager-error-dialog//button[normalize-space()="OK"]
#
#*** Keywords ***
#
#Ouvrir Application
#    [Arguments]    ${url}    ${browser}
#    Open Browser    ${url}    ${browser}
#    Maximize Browser Window
#    Set Selenium Implicit Wait    5s
#    Register Keyword To Run On Failure    Capture Page Screenshot
#
#Fermer Application
#    Close Browser
#
#Remplir Email
#    [Arguments]    ${email}
#    Wait Until Element Is Visible    ${EMAIL_INPUT}
#    Clear Element Text    ${EMAIL_INPUT}
#    Input Text    ${EMAIL_INPUT}    ${email}
#
#Remplir Password
#    [Arguments]    ${password}
#    Wait Until Element Is Visible    ${PASSWORD_INPUT}
#    Clear Element Text    ${PASSWORD_INPUT}
#    Input Text    ${PASSWORD_INPUT}    ${password}
#
#Toggle Password
#    Click Element    xpath=//button[contains(@aria-label,"password")]
#
#Cliquer Login
#    Click Element    ${LOGIN_BUTTON}
#
#Vérifier Popup Invalid Credentials
#    Wait Until Element Is Visible    ${POPUP_DIALOG}
#    Element Should Contain    ${POPUP_TEXT}    Invalid credentials
#
#Fermer Popup
#    Click Element    ${POPUP_OK}
#    Wait Until Element Is Not Visible    ${POPUP_DIALOG}
#
#Cliquer Register
#    Click Element    ${REGISTER_LINK}
#
#Vérifier Redirection
#    [Arguments]    ${url_part}
#    Wait Until Location Contains    ${url_part}    10s
#
#########################
## REGISTER
#########################
#
#Créer Email Aléatoire
#    ${rand}=    Generate Random String    5    [LETTERS]
#    ${email}=   Set Variable    user_${rand}@test.fr
#    RETURN    ${email}
#
#Remplir Confirm Password
#    [Arguments]    ${password}
#    Input Text    xpath=//input[@formcontrolname="confirmPassword"]    ${password}

########################
# TASKS
########################

#Cliquer Nouveau Task
#    Click Element    xpath=//button[contains(.,"New") or contains(.,"Task")]
#
#Remplir Titre
#    [Arguments]    ${titre}
#    Input Text    xpath=//input[@formcontrolname="title"]    ${titre}
#
#Remplir Description
#    [Arguments]    ${desc}
#    Input Text    xpath=//textarea[@formcontrolname="description"]    ${desc}
#
#Cliquer Add Task
#    Click Element    xpath=//button[contains(.,"Add")]
#
#Vérifier Tache Présente
#    [Arguments]    ${titre}
#    Page Should Contain    ${titre}
#
#Ouvrir Menu Tache
#    Click Element    xpath=(//button[contains(@class,"three")])[1]
#
#Cliquer Edit
#    Click Element    xpath=//button[contains(.,"Edit")]
#
#Cliquer Delete
#    Click Element    xpath=//button[contains(.,"Delete")]
#
#Cocher Done
#    Click Element    xpath=(//input[@type="checkbox"])[1]
#
#Logout
#    Click Element    xpath=//button[contains(.,"Logout")]
#










































#*** Settings ***
#Library    SeleniumLibrary
#
#*** Keywords ***
#
#Vérifier Et Remplir Email
#    [Arguments]    ${email}
#    Wait Until Element Is Visible    xpath=//input[@type="email"]    10s
#    Input Text    xpath=//input[@type="email"]    ${email}
#
#Vérifier Et Remplir Password
#    [Arguments]    ${password}
#    Wait Until Element Is Visible    xpath=//input[@formcontrolname="password"]    10s
#    Input Text    xpath=//input[@formcontrolname="password"]    ${password}
#
#Vérifier Toggle Password
#    ${password_input}=    Set Variable    xpath=//input[@formcontrolname="password"]
#    ${toggle_button}=     Set Variable    xpath=//button[@aria-label="Hide password"]
#
#    # Vérifier état initial
#    ${type}=    Get Element Attribute    ${password_input}    type
#    Log    Type initial: ${type}
#
#    # Cliquer pour afficher
#    Click Element    ${toggle_button}
#    Wait Until Keyword Succeeds    5s    1s
#    ...    Element Attribute Value Should Be    ${password_input}    type    text
#
#    # Re-cliquer pour masquer
#    Click Element    ${toggle_button}
#    Wait Until Keyword Succeeds    5s    1s
#    ...    Element Attribute Value Should Be    ${password_input}    type    password
#
#Vérifier Boutons Login Et Register
#    Wait Until Element Is Visible
#    ...    xpath=//button[@type='submit']    10s
#
#    Wait Until Element Is Visible
#    ...    xpath=//a[contains(@href,'register')]    10s
#
#Cliquer Sur Login
#    Click Element    xpath=//button[@type='submit']
#
#Vérifier Connexion
#    [Arguments]    ${success_url_part}
#
#    ${status}=    Run Keyword And Return Status
#    ...    Wait Until Location Contains    ${success_url_part}    5s
#
#    IF    ${status}
#        Log    ✅ Connexion réussie
#    ELSE
#        Wait Until Page Contains
#        ...    mot de passe ou le mail est invalide    5s
#        Fail    ❌ Connexion échouée : email ou mot de passe invalide
#    END
