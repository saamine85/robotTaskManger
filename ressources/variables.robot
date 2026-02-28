*** Variables ***
${URL}                http://213.32.21.110/
${BROWSER}            firefox

# Auth variables
${VALID_EMAIL}        john.doe@campus-eni.fr
${VALID_PASSWORD}     secret
${INVALID_EMAIL}      wrong@test.fr
${INVALID_PASSWORD}   wrong123

# Login XPaths
${EMAIL_INPUT}        xpath=//input[@type="email"]
${PASSWORD_INPUT}     xpath=//input[@formcontrolname="password"]
${LOGIN_BUTTON}       xpath=//button[@type='submit']
${REGISTER_LINK}      xpath=//a[.//span[normalize-space()='Register']]


# Popup
${POPUP_DIALOG}       xpath=//taskmanager-error-dialog
${POPUP_TEXT}         xpath=//taskmanager-error-dialog//div
${POPUP_OK}           xpath=//taskmanager-error-dialog//button[normalize-space()="OK"]

# Register XPaths
${CONFIRM_PASSWORD_INPUT}    xpath=//input[@formcontrolname="confirmPassword"]
${REGISTER_BUTTON}    xpath=//button[.//span[normalize-space()='Register']]

# Task XPaths
${ADD_ICON}           xpath=//mat-icon[normalize-space()='add']
${TITLE_INPUT}        xpath=//input[@formcontrolname='title']
${DESC_INPUT}         xpath=//textarea[@formcontrolname='description']
${ADD_TASK_BUTTON}    xpath=//button[.//span[text()='Add Task']]
${UPDATE_TASK_BUTTON}     xpath=//button[.//span[text()='Update']]
${LOGOUT_ICON}        xpath=//mat-icon[normalize-space()='logout']
${CONFIRM_DIALOG}     xpath=//div[contains(@class,'mat-mdc-dialog-surface')]
${CONFIRM_OK_BUTTON}  xpath=//div[contains(@class,'mat-mdc-dialog-surface')]//button[normalize-space()='Ok']

# Task Variables

${TASK_TITLE}           Test Task
${TASK_DESC}            This is a test task
${TASK_TITLE_EDITED}    Updated Task
${TASK_DESC_EDITED}     Updated description