*** Settings ***
Resource    ../ressources/keywords.robot
Resource    ../ressources/variables.robot

*** Test Cases ***
Test Login Valide Avec Toggle Password
    [Documentation]    Vérifie le login valide, le toggle password et la redirection vers tasks
    Ouvrir Application    ${URL}    ${BROWSER}

    Log    Remplissage du champ email
    Remplir Email         ${VALID_EMAIL}

    Log    Remplissage du champ password
    Remplir Password      ${VALID_PASSWORD}

    Log    Vérification que le mot de passe est masqué
    ${type_before}=    Get Element Attribute    ${PASSWORD_INPUT}    type
    Should Be Equal    ${type_before}    password
    Log    Champ password initialement masqué (type="password")

    Log    Cliquer sur le bouton "œil" pour rendre le mot de passe visible
    Click Element    xpath=//button[contains(@aria-label,"password")]

    Log    Vérification que le mot de passe est devenu visible
    ${type_after}=    Get Element Attribute    ${PASSWORD_INPUT}    type
    Should Be Equal    ${type_after}    text
    Log    Mot de passe visible après clic sur l'œil

    Log    Cliquer sur le bouton login
    Cliquer Login

    Log    Vérification de la redirection vers la page tasks
    Vérifier Redirection    tasks

    Log    Fermeture du navigateur
    Fermer Application





#*** Settings ***
#Resource   ../ressources/keywords.robot
#
#*** Variables ***
#${URL}        http://213.32.21.110/
#${BROWSER}    firefox
#${VALID_EMAIL}      john.doe@campus-eni.fr
#${VALID_PASSWORD}   secret
#${INVALID_EMAIL}    wrong@test.fr
#${INVALID_PASSWORD}     wrong123
#
#*** Test Cases ***
#
#Test Login Invalide
#    Ouvrir Application    ${URL}    ${BROWSER}
#    Remplir Email    ${INVALID_EMAIL}
#    Remplir Password    ${INVALID_PASSWORD}
#    Toggle Password
#    Cliquer Login
#    Vérifier Popup Invalid Credentials
#    Fermer Popup
#    Fermer Application
#
#Test Login Valide
#    Ouvrir Application    ${URL}    ${BROWSER}
#    Remplir Email    ${VALID_EMAIL}
#    Remplir Password    ${VALID_PASSWORD}
#    Cliquer Login
#    Vérifier Redirection    tasks
#    Fermer Application
#
#Test Register Nouveau Utilisateur
#    Ouvrir Application    ${URL}    ${BROWSER}
#    Cliquer Register
#    Vérifier Redirection    register
#    ${new_email}=    Créer Email Aléatoire
#    Remplir Email    ${new_email}
#    Remplir Password    secret123
#    Remplir Confirm Password    secret123
#    Cliquer Login
#    Vérifier Redirection    tasks
#    Fermer Application










































#*** Settings ***
#Library    SeleniumLibrary
#Resource   ../ressources/keywords.robot
#
#*** Variables ***
#${URL}        http://213.32.21.110/
#${BROWSER}    firefox
#${EMAIL}      john.doe@campus-eni.fr
#${PASSWORD}   secret
#
#*** Test Cases ***
#Test Login Complet
#    Open Browser    ${URL}    ${BROWSER}
#    Maximize Browser Window
#
#    Vérifier Et Remplir Email    ${EMAIL}
#    Vérifier Et Remplir Password    ${PASSWORD}
#    Vérifier Toggle Password
#    Vérifier Boutons Login Et Register
#    Cliquer Sur Login
#    Vérifier Connexion    tasks
#
#    Close Browser
#




















#*** Settings ***
#Library    SeleniumLibrary
#
#*** Variables ***
#${URL}       http://213.32.21.110/
#${BROWSER}   firefox
#
#*** Test Cases ***
#Test 1 - Ouvrir Et Vérifier Page Login
#    Open Browser    ${URL}    ${BROWSER}
#    Maximize Browser Window
#
#    Page Should Contain Element    xpath=//input[@type="email"]
#    Page Should Contain Element    xpath=//input[@type="password"]
#    Page Should Contain Element    xpath=//span[normalize-space()="Login"]/ancestor::button
#    Page Should Contain Element    xpath=//span[normalize-space()="Register"]/ancestor::a
#
#
#    Sleep    5s
#    Close Browser
