language:fr

*** Paramètres ***
Documentation    Mots-clés partagés pour piloter l’application iOS via Appium (XCUITest).
Bibliothèque   AppiumLibrary
Variable        ../Config/config.json


*** Mots-Clés ***
Ouvrir Une Session Sur L'IPhone
    # Maintenance
    # Si la session échoue, vérifiez APPIUM_URL, WebDriver_URL, IOS_UDID et IOS_BUNDLE_ID.
    # WebDriverAgent doit déjà être accessible. La capacité noReset conserve les données de l’application.
    [Documentation]    Vérifie l’UDID, puis ouvre une session Appium sur l’iPhone avec XCUITest.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Ouvrir une session Appium sur iPhone
    ...    | \ \ \ \ Ouvrir Une Session Sur L'IPhone
    [Tags]    Session
    Should Not Be Empty    ${IOS_UDID}    Renseigne IOS_UDID avec l’UDID de l’iPhone.
    Open Application    ${APPIUM_URL}
    ...    platformName=iOS
    ...    appium:automationName=XCUITest
    ...    appium:udid=${IOS_UDID}
    ...    appium:webDriverAgentUrl=${WEBDRIVER_URL}
    ...    appium:bundleId=${BUNDLE_ID}
    ...    appium:noReset=${True}
    ...    appium:shouldTerminateApp=${True}

Effacer Le Champ
    # Maintenance
    # Le sélecteur doit désigner le champ éditable. Si une valeur réapparaît après l’effacement,
    # vérifiez si l’application la réinjecte lors de la mise à jour du formulaire.
    [Documentation]    Recherche le champ, puis efface son contenu.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Effacer le nom du client
    ...    | \ \ \ \ Effacer Le Champ    accessibility_id=lastname_input
    [Tags]    Interaction
    [Arguments]    ${selecteur}
    Rechercher    ${selecteur}
    Clear Text    ${selecteur}

Cliquer Sur Un Élément
    # Maintenance
    # Si le clic échoue après la recherche, vérifiez que le sélecteur cible le contrôle interactif
    # et que le clavier ou une fenêtre modale ne le recouvre pas.
    [Documentation]    Recherche l’élément ciblé, puis clique dessus.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Cliquer sur le bouton Nouveau client
    ...    | \ \ \ \ Cliquer Sur Un Élément    accessibility_id=new_client_button
    [Tags]    Interaction
    [Arguments]    ${selecteur}
    Rechercher    ${selecteur}
    Click Element    ${selecteur}

Vérifier Que L’Élément Contient Le Texte
    # Maintenance
    # La comparaison repose sur Element Text Should Be. Vérifiez le texte renvoyé par Appium,
    # notamment les espaces et la casse. Le message facultatif remplace le message d’échec par défaut.
    [Documentation]    Recherche l’élément et vérifie que son texte est exactement égal à la valeur attendue.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Le bouton affiche exactement le libellé attendu
    ...    | \ \ \ \ Vérifier Que L’Élément Contient Le Texte
    ...    | \ \ \ \ ...    accessibility_id=new_client_button    Nouveau client    message=Libellé inattendu
    [Tags]    Vérification
    [Arguments]    ${selecteur}    ${texte_attendu}    ${message}=${EMPTY}
    Rechercher    ${selecteur}
    Element Text Should Be    ${selecteur}    ${texte_attendu}    message=${message}

Saisir Un Mot De Passe
    # Maintenance
    # Conservez Input Password pour éviter la journalisation du mot de passe par AppiumLibrary. Si
    # la saisie échoue, vérifiez que le sélecteur cible le champ sécurisé de l’écran courant.
    [Documentation]    Recherche le champ sécurisé, puis y saisit le mot de passe via Input Password.
    ...
    ...    *Exemple de cas de test*
    ...    L’exemple suppose que l’écran de connexion est affiché et que les deux variables sont fournies par la suite.
    ...
    ...    | ***cas de test***
    ...    | Saisir le mot de passe sur l’écran de connexion
    ...    | \ \ \ \ Saisir Un Mot De Passe    \${CHAMP_MOT_DE_PASSE}    \${MOT_DE_PASSE_TEST}
    [Tags]    Interaction
    [Arguments]    ${selecteur}    ${mot_de_passe}
    Rechercher    ${selecteur}
    Input Password    ${selecteur}    ${mot_de_passe}

Défiler Vers Le Bas
    # Maintenance
    # Les positions de départ et d’arrivée sont des pourcentages de la hauteur, mesurés depuis le
    # haut. Le geste dure 350 ms et suit l’axe central. Gardez un départ supérieur à l’arrivée pour ce sens de
    # défilement.
    [Documentation]    Fait glisser le doigt vers le haut pour afficher le contenu situé plus bas.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Parcourir le bas du formulaire client
    ...    | \ \ \ \ Défiler Vers Le Bas    depart=75    arrivee=30
    [Arguments]    ${depart}=65    ${arrivee}=35
    [Tags]    Geste
    ${largeur}=    Get Window Width
    ${hauteur}=    Get Window Height
    ${x}=    Evaluate    $largeur // 2
    ${y_depart}=    Evaluate    $hauteur * int($depart) // 100
    ${y_arrivee}=    Evaluate    $hauteur * int($arrivee) // 100
    Swipe    start_x=${x}    start_y=${y_depart}    end_x=${x}    end_y=${y_arrivee}    duration=350ms

Défiler Vers Le Haut
    # Maintenance
    # Ce mot-clé réutilise le calcul et la durée de Défiler Vers Le Bas. Gardez un départ inférieur
    # à l’arrivée pour conserver le sens du geste.
    [Documentation]    Fait glisser le doigt vers le bas pour revenir vers le haut du contenu.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Revenir vers le début du formulaire client
    ...    | \ \ \ \ Défiler Vers Le Haut
    [Tags]    Geste
    [Arguments]    ${depart}=35    ${arrivee}=65
    Défiler Vers Le Bas    ${depart}    ${arrivee}

Saisir Du Texte
    # Maintenance
    # Prévoyez un appel à Ranger Le Clavier si l’étape suivante nécessite un écran dégagé. Utilisez
    # Saisir Un Mot De Passe pour un champ sécurisé.
    [Documentation]    Recherche le champ ciblé, puis y saisit le texte fourni.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Saisir le nom d’un nouveau client
    ...    | \ \ \ \ Saisir Du Texte    accessibility_id=lastname_input    Aumaly
    [Tags]    Interaction
    [Arguments]    ${selecteur}    ${texte}
    Rechercher    ${selecteur}
    Input Text    ${selecteur}    ${texte}

Ranger Le Clavier
    # Maintenance
    # En cas d’échec, vérifiez la touche de fermeture réellement affichée par le clavier iOS. Son
    # libellé dépend du champ et de la configuration de l’appareil.
    [Documentation]    Masque le clavier logiciel. Sur iOS, on peut préciser la touche à utiliser.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Masquer le clavier après la saisie du nom
    ...    | \ \ \ \ Ranger Le Clavier
    [Tags]    Interaction
    [Arguments]    ${nom_de_touche}=${None}
    Hide Keyboard    ${nom_de_touche}

Vérifier Que La Page Contient Le Texte
    # Maintenance
    # La recherche porte sur la page courante. En cas d’échec, le niveau de log règle la
    # journalisation de la source de page. Utilisez NONE pour désactiver cette journalisation.
    [Documentation]    Vérifie que la page courante contient le texte fourni.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Vérifier le texte Nouveau client sur la page
    ...    | \ \ \ \ Vérifier Que La Page Contient Le Texte    Nouveau client
    [Tags]    Vérification
    [Arguments]    ${texte}    ${niveau_de_log}=INFO
    Page Should Contain Text    ${texte}    loglevel=${niveau_de_log}

Fermer L’Application
    # Maintenance
    # Utilisez ce mot-clé en nettoyage de test ou de suite. Close All Applications réinitialise
    # également les index de session AppiumLibrary.
    [Documentation]    Ferme toutes les applications ouvertes par AppiumLibrary et termine leurs sessions.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Fermer la session Appium
    ...    | \ \ \ \ Fermer L’Application
    [Tags]    Session
    Close All Applications

Faire Une Capture D’Écran
    # Maintenance
    # Sans nom de fichier, AppiumLibrary intègre la capture en Base64 dans log.html. Appelez ce
    # mot-clé pendant que la session est encore ouverte.
    [Documentation]    Capture l’écran actuel et intègre l’image au journal du test.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Joindre une capture du formulaire client au journal
    ...    | \ \ \ \ Faire Une Capture D’Écran
    [Tags]    Diagnostic
    Capture Page Screenshot

Rechercher
    # Maintenance
    # L’attente initiale de présence expire après 20 s et précède tout geste. Ensuite, chaque
    # boucle vérifie la visibilité avant chacun de ses quatre gestes au maximum. Si les tentatives sont épuisées,
    # le mot-clé se termine sans vérifier le dernier geste ni signaler explicitement l’invisibilité.
    [Documentation]    Attend que l’élément soit présent, puis tente de le rendre visible en faisant défiler l’écran.
    ...
    ...    *Exemple de cas de test*
    ...
    ...    | ***cas de test***
    ...    | Rendre visible le bouton d’enregistrement
    ...    | \ \ \ \ Rechercher    accessibility_id=save_client_button
    [Tags]    robot:private
    [Arguments]    ${selecteur}
    Wait Until Page Contains Element    ${selecteur}    timeout=20s
    FOR    ${_}    IN RANGE    4
        ${visible}=    Run Keyword And Return Status
        ...    Expect Element    ${selecteur}    visible    timeout=800ms    retry_interval=200ms    loglevel=NONE
        IF    $visible    RETURN
        Défiler Vers Le Bas
    END
    FOR    ${_}    IN RANGE    4
        ${visible}=    Run Keyword And Return Status
        ...    Expect Element    ${selecteur}    visible    timeout=800ms    retry_interval=200ms    loglevel=NONE
        IF    $visible    RETURN
        Défiler Vers Le Haut
    END
