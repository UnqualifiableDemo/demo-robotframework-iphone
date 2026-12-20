Language: fr
*** Paramètres ***
Documentation    Sélecteurs natifs iOS utilisés pour le formulaire.
Ressource        mobile.resource


*** Variables ***
${ECRAN_FORMULAIRE}    accessibility_id=client_form
${CIVILITE_M}    accessibility_id=civility_male_radio
${CIVILITE_MME}    accessibility_id=civility_female_radio
${CHAMP_NOM}                accessibility_id=lastname_input
${CHAMP_PRENOM}             accessibility_id=firstname_input
${CHAMP_EMAIL}           accessibility_id=email_input
${MESSAGE_ERREUR_EMAIL}    accessibility_id=email_error
${LABEL_ERREUR_EMAIL}    Adresse e-mail invalide.
${CHAMP_TELEPHONE}          accessibility_id=phone_input
${NOM_CHAMP_VILLE}    accessibility_id=city_input
${MENU_CLASSIFICATION}     accessibility_id=customer_type_dropdown
${CLASSIFICATION_PARTICULIER}    accessibility_id=customer_type_individual
${CLASSIFICATION_PROFESSIONNEL}    accessibility_id=customer_type_professional
${CLASSIFICATION_ASSOCIATION}    accessibility_id=customer_type_association
${NOTIFICATIONS_MAIL}    accessibility_id=email_notifications_checkbox
${NOTIFICATIONS_SMS}     accessibility_id=sms_notifications_checkbox
${BOUTON_ENREGISTRER}        accessibility_id=save_client_button
${MESSAGE_CONFIRMATION}       accessibility_id=success_message


*** Mots-Clés ***
Vérifier Que Le Formulaire Client Est Affiché
    Wait Until Page Contains Element    ${ECRAN_FORMULAIRE}

Sélectionner La Civilité Monsieur
    Cliquer Sur Un Élément    ${CIVILITE_M}

Sélectionner La Civilité Madame
    Cliquer Sur Un Élément    ${CIVILITE_MME}

Saisir Le Nom
    [Arguments]    ${nom}
    Saisir Du Texte    ${CHAMP_NOM}    ${nom}

Saisir Le Prénom
    [Arguments]    ${prenom}
    Saisir Du Texte    ${CHAMP_PRENOM}    ${prenom}

Saisir L’E-mail
    [Arguments]    ${email}
    Saisir Du Texte    ${CHAMP_EMAIL}    ${email}

Vérifier Que L’E-mail Est Signalé Invalide
    Vérifier Que L’Élément Contient Le Texte    ${MESSAGE_ERREUR_EMAIL}    ${LABEL_ERREUR_EMAIL}

Saisir Le Téléphone
    [Arguments]    ${telephone}
    Saisir Du Texte    ${CHAMP_TELEPHONE}    ${telephone}

Saisir La Ville
    [Arguments]    ${ville}
    Saisir Du Texte    ${NOM_CHAMP_VILLE}    ${ville}

Ouvrir Le Menu Classification
    Cliquer Sur Un Élément    ${MENU_CLASSIFICATION}

Sélectionner La Classification Particulier
    Ouvrir Le Menu Classification
    Cliquer Sur Un Élément    ${CLASSIFICATION_PARTICULIER}

Sélectionner La Classification Professionnel
    Ouvrir Le Menu Classification
    Cliquer Sur Un Élément    ${CLASSIFICATION_PROFESSIONNEL}

Sélectionner La Classification Association
    Ouvrir Le Menu Classification
    Cliquer Sur Un Élément    ${CLASSIFICATION_ASSOCIATION}

Cocher Les Notifications Par E-mail
    Cliquer Sur Un Élément    ${NOTIFICATIONS_MAIL}

Cocher Les Notifications Par SMS
    Cliquer Sur Un Élément    ${NOTIFICATIONS_SMS}

Enregistrer Le Client
    Cliquer Sur Un Élément    ${BOUTON_ENREGISTRER}

Vérifier Que Le Client Est Enregistré
    Wait Until Page Contains Element    ${MESSAGE_CONFIRMATION}
