# Robot Framework et Appium sur iPhone, en français

Le code de la vidéo [Robot Framework Appium : tester une app iPhone en français](https://www.youtube.com/watch?v=V5LWPinooC0) : deux cas de test qui créent un client dans une application de démonstration, sur un iPhone physique.

- **Cas passant** : le client est enregistré.
- **Cas non passant** : l'adresse e-mail est invalide et l'application le signale.

Les clients sont fictifs.

## Ce que contient le projet

| Dossier | Contenu |
|---|---|
| `Scenarios/` | Les deux cas de test |
| `Ressources/mobile.resource` | Les mots-clés qui pilotent l'iPhone, partagés par tous les écrans |
| `Ressources/Accueil.resource` | L'écran de la liste des clients |
| `Ressources/Formulaire.resource` | L'écran du formulaire |
| `Documentation/mobile.html` | La documentation des mots-clés, à ouvrir dans un navigateur |
| `Config/config.json` | Les réglages de la session |
| `Outils/usb-relay.mjs` | Le relais qui fait passer les échanges par le câble USB |

## Avant de lancer les tests

Il vous faut un Mac avec Xcode, Node.js, Appium 4.0.2, son pilote XCUITest 13.1.0 et [uv](https://docs.astral.sh/uv/getting-started/installation/). L'application à tester est [demo-mobile, version 1.0.0](https://github.com/UnqualifiableDemo/demo-mobile/tree/v1.0.0).

Deux réglages sont attendus dans chaque terminal :

```sh
export APPIUM_HOME="/chemin/vers/le/dossier/du/pilote"
export DEMO_PHONE_UDID="l-identifiant-de-votre-iphone"
```

Gardez l'identifiant de votre iPhone hors du dépôt : ne l'écrivez pas dans `Config/config.json` si vous publiez une copie du projet.

## Lancer les tests

1. Installer les bibliothèques :

   ```sh
   uv sync --locked
   ```

2. Lancer **WebDriverAgentRunner** sur l'iPhone depuis Xcode (**Product → Test**), et le laisser tourner.

3. Dans un premier terminal, démarrer le relais USB :

   ```sh
   node Outils/usb-relay.mjs
   ```

4. Dans un deuxième terminal, démarrer Appium :

   ```sh
   appium --address 127.0.0.1 --port 14723
   ```

5. Dans un troisième terminal, lancer les tests :

   ```sh
   uv run --locked robot --variable IOS_UDID:"$DEMO_PHONE_UDID" --outputdir results Scenarios
   ```

Le rapport et les captures d'écran sont dans `results/`. Ces fichiers contiennent l'identifiant de votre iPhone : ne les publiez pas.

## Licence

MIT. Voir [LICENSE](LICENSE).
