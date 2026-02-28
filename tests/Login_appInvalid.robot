*** Settings ***
Resource    ../ressources/keywords.robot
Resource    ../ressources/variables.robot

*** Test Cases ***
Test Login Invalide
    [Documentation]    Vérifie que le login invalide affiche un popup et ferme correctement
    Ouvrir Application    ${URL}    ${BROWSER}
    Remplir Email         ${INVALID_EMAIL}
    Remplir Password      ${INVALID_PASSWORD}
    Cliquer Login
    Vérifier Popup Invalid Credentials
    Fermer Application
