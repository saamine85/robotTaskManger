*** Settings ***
Library           SeleniumLibrary
Resource          ../ressources/variables.robot
Resource          ../ressources/keywords.robot

Suite Setup       Ouvrir Application    ${URL}    ${BROWSER}
Suite Teardown    Fermer Application

*** Test Cases ***

Full Task Lifecycle Test
    [Documentation]    Test add, edit, delete, checkbox and logout

    # ---- LOGIN ----
    Remplir Email       ${VALID_EMAIL}
    Remplir Password    ${VALID_PASSWORD}
    Cliquer Login
    Vérifier Redirection    tasks

    # ---- ADD ----
    Add New Task    ${TASK_TITLE}    ${TASK_DESC}
    Verify Task Exists    ${TASK_TITLE}

    # ---- EDIT ----
    Edit Task    ${TASK_TITLE}    ${TASK_TITLE_EDITED}    ${TASK_DESC_EDITED}
    Verify Task Exists    ${TASK_TITLE_EDITED}

    # ---- CHECKBOX ----
    Toggle Task Checkbox    ${TASK_TITLE_EDITED}
    Toggle Task Checkbox    ${TASK_TITLE_EDITED}

    # ---- DELETE ----
    Delete Task    ${TASK_TITLE_EDITED}

    # ---- LOGOUT ----
    Logout And Verify
