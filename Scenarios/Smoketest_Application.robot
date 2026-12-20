Language: fr
*** Paramètres ***
Ressource              ../Ressources/Accueil.resource
Ressource              ../Ressources/Formulaire.resource
Mise en place de test    Ouvrir Une Session Sur L'IPhone
Démontage de test        Fermer L’Application


*** Variables ***
${PASSANT_CIVILITE}          Monsieur
${PASSANT_NOM}               Terrieur
${PASSANT_PRENOM}            Alain
${PASSANT_VILLE}             Grigny
${PASSANT_EMAIL}             Alain.terrieur@exemple.fr
${PASSANT_CLASSIFICATION}    Particulier

${NON_PASSANT_CIVILITE}          Madame
${NON_PASSANT_NOM}               Aumaly
${NON_PASSANT_PRENOM}            Anne
${NON_PASSANT_VILLE}             Paris
${NON_PASSANT_EMAIL}             Anne.Aumaly.fr
${NON_PASSANT_CLASSIFICATION}    Professionnel


*** Cas de test ***
Création D’Un Client - Cas Passant
    Ouvrir Le Formulaire De Nouveau Client
    Vérifier Que Le Formulaire Client Est Affiché
    Run Keyword    Sélectionner La Civilité ${PASSANT_CIVILITE}
    Saisir Le Nom    ${PASSANT_NOM}
    Saisir Le Prénom    ${PASSANT_PRENOM}
    Saisir La Ville    ${PASSANT_VILLE}
    Saisir L’E-mail    ${PASSANT_EMAIL}
    Run Keyword    Sélectionner La Classification ${PASSANT_CLASSIFICATION}
    Cocher Les Notifications Par E-mail
    Cocher Les Notifications Par SMS
    Enregistrer Le Client
    Vérifier Que Le Client Est Enregistré
    Faire Une Capture D’Écran

Création D’Un Client - Cas Non Passant
    Ouvrir Le Formulaire De Nouveau Client
    Vérifier Que Le Formulaire Client Est Affiché
    Run Keyword    Sélectionner La Civilité ${NON_PASSANT_CIVILITE}
    Saisir Le Nom    ${NON_PASSANT_NOM}
    Saisir Le Prénom    ${NON_PASSANT_PRENOM}
    Saisir La Ville    ${NON_PASSANT_VILLE}
    Saisir L’E-mail    ${NON_PASSANT_EMAIL}
    Run Keyword    Sélectionner La Classification ${NON_PASSANT_CLASSIFICATION}
    Cocher Les Notifications Par E-mail
    Cocher Les Notifications Par SMS
    Enregistrer Le Client
    Vérifier Que L’E-mail Est Signalé Invalide
    Faire Une Capture D’Écran
