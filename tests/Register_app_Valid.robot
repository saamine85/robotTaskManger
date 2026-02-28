*** Settings ***
Resource    ../ressources/keywords.robot
Resource    ../ressources/variables.robot

*** Test Cases ***
Test Register Nouveau Utilisateur
    Ouvrir Application    ${URL}    ${BROWSER}

    Log    Aller vers page Register
    Cliquer Register
    Vérifier Redirection    register

    ${new_email}=    Créer Email Aléatoire

    Log    Remplir formulaire
    Remplir Email              ${new_email}
    Remplir Password           secret123
    Remplir Confirm Password   secret123

    Log    Soumettre formulaire
    Wait Until Element Is Enabled    ${REGISTER_BUTTON}    10s
    Click Element    ${REGISTER_BUTTON}

    Vérifier Redirection    ${URL}

    Fermer Application

