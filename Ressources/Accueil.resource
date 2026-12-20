Language: fr
*** Paramètres ***
Documentation    Sélecteurs natifs iOS utilisés pour l'écran d'accueil.
Ressource        mobile.resource


*** Variables ***
${ECRAN}    accessibility_id=clients_screen
${COMPTEUR_CLIENTS}    accessibility_id=clients_count
${LISTE_VIDE}          accessibility_id=empty_clients_message
${BOUTON_NOUVEAU_CLIENT}     accessibility_id=new_client_button
${BOUTON_RETOUR_CLIENT}    accessibility_id=back_to_clients_button


*** Mots-Clés ***
Vérifier Que L’Écran Des Clients Est Affiché
    Wait Until Page Contains Element    ${ECRAN}

Vérifier Que Le Compteur De Clients Affiche
    [Arguments]    ${texte_attendu}
    Vérifier Que L’Élément Contient Le Texte    ${COMPTEUR_CLIENTS}    ${texte_attendu}

Vérifier Que La Liste Des Clients Est Vide
    Wait Until Page Contains Element    ${LISTE_VIDE}

Ouvrir Le Formulaire De Nouveau Client
    Cliquer Sur Un Élément    ${BOUTON_NOUVEAU_CLIENT}

Revenir À La Liste Des Clients
    Cliquer Sur Un Élément    ${BOUTON_RETOUR_CLIENT}
