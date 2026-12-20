# F1 — correctif à partir de E (clavier intégré, donation, audit traduction/widgets)

Version : `JMGO Settings+ v1.18 beta-F1` (versionCode **3833**, E = 3832). Paquet inchangé : `com.jmgo.setting.clone`. **F1 est compilée et signée ; elle n'a PAS été testée sur le projecteur.** Aucune installation, aucun ADB, aucune commande sur appareil. Firmware supposé inchangé : 1.1.31.25.

## A. Base et signature
- Base : arbre `/workspace/work/E` (commit `4f8cfa0a`, « variant E ») ; E-testsigned SHA-256 `a722eaaa…`, E-unsigned `2fd4a8f0…` (concordent avec `SHA256SUMS`). Travail dans une copie distincte (`/workspace/work/F`) ; **E, D, C, A, B et leurs signatures sont intacts**. `/workspace/work/D` n'a pas servi de base.
- Clé : `/workspace/keys/test.jks` **présente** ; certificat F1 = `b05da421…543e` = **identique à E/A/C/D** → installation en mise à jour sans désinstallation possible *si* la version installée a la même signature (test) et un `versionCode` ≤ 3833. Aucune nouvelle identité de signature créée.
- Le `versionCode` passe de 3832 à 3833 pour que le gestionnaire de paquets traite F1 comme une mise à jour sans ambiguïté.

## B. Clavier russe intégré (retiré)
Identifié (tous dans `com.jmgo.setting.recovery`) :
- `SettingsPlusKeyboardIme` (+ 33 classes internes) : service `InputMethod` « JMGO Settings+ Keyboard » (manifeste, `@xml/settingsplus_ime`), clavier à écran RU/EN avec saisie voix/QR.
- `SettingsPlusKeyboardActivation` : appelée depuis `App.onCreate` ; **écrivait** `enabled_input_methods` / `default_input_method` / sous-type (réglages `Settings.Secure`, permission `WRITE_SECURE_SETTINGS`) pour s'imposer comme clavier par défaut, avec mémorisation du clavier précédent.
- `SettingsPlusImePackageReceiver` (`MY_PACKAGE_REPLACED`) et `SettingsPlusVoicePermissionActivity` (permission micro pour la saisie vocale).
Retiré : ces 4 composants (35 fichiers smali), leurs 3 entrées de manifeste, l'appel dans `App.onCreate`, la ressource `xml/settingsplus_ime`. Aucune autre classe ne les référençait ; dépendances partagées (`PhoneTransferServer`, `SettingsPlusDiagnostics`) **conservées**. Aucune bibliothèque native n'était propre au clavier.
Conservé volontairement : la ligne « Keyboard » de Général (sélecteur du clavier **système**), la permission `WRITE_SECURE_SETTINGS` (utilisée par d'autres fonctions), la permission `SET_KEYBOARD_LAYOUT` (déclarée dans le manifeste d'origine).
**Réglage global non touché.** Conséquence à connaître : si votre appareil a encore « JMGO Settings+ Keyboard » comme clavier par défaut, ce service disparaît ; Android retombe alors sur un autre clavier activé. Le choix se refait dans les réglages système (ligne « Keyboard »). Je n'ai pas écrit de migration qui modifierait un réglage global.
**Champ météo : décision à valider.** `WeatherCityKeyboard` n'est pas un IME : c'est un clavier à écran intégré à la boîte de dialogue météo (touches Clear/Space/Find corrigées dans D, bascule RU/EN). Je l'ai **laissé inchangé** (fonction validée D/E, remplacement par le clavier système non testable sans appareil). Si vous voulez le retirer aussi (champ de saisie système à la place), c'est une modification distincte.

## C. Donation (retirée)
- Onglet « Support » : `SupportNavBridge` (insertion dans la liste des modules, juste après la page Système), `SupportModule`, `SupportDetailScreen` (+ 4 lambdas) : texte « Support the project », QR de don (asset `support_qr.png`), icône `support_nav_heart`, liens 4pda → supprimés.
- **Index** : la liste des modules est reconstruite à chaque ouverture (aucun index de navigation n'est persisté ; la seule préférence de `LifecycleDialog` est un horodatage) → pas de décalage après suppression et **aucune ancienne préférence ne peut pointer vers l'onglet**.
- Comportement à préserver : `SupportNavBridge.promoteGeneral` (met la page Général en tête) n'a rien de lié aux dons ; reprise telle quelle dans `NavOrderBridge` (les 2 appels de `LifecycleDialog` mis à jour).
- **Crédits conservés** : le texte « Special thanks » (Avlaak, rrrr44 — base des modifications ; Yurilla — tests) vit désormais dans une ligne statique **Réglages › Système › À propos › « Credits »** (XML + 2 chaînes ; aucune logique ajoutée). Je n'ai trouvé aucun autre texte de licence propre à Settings+ dans ce périmètre.

## D. Audit traduction / persistance des widgets
Méthode : comparaison des constantes smali entre l'original (décodage de l'APK d'origine) et F pour les classes concernées, puis recherche automatisée des chaînes traduites qui atteignent un puits de persistance/comparaison (préférences, `Settings`, Intent, JSON, `equals/startsWith/contains/hashCode`, `forName`, `getIdentifier`).
- **Ordre des widgets (tableau de bord Settings+, `DashboardCustomizer`)** — chemin retracé : déplacement → `finishMove` (valide) → `save(bloc)` → `SharedPreferences "jmgo_dashboard_native_v2"` clés `a_0…a_7` / `b_0…b_5` avec `apply()` → relecture au constructeur par `validTop/validBottom` → `renderUpper`. **Les valeurs enregistrées sont des identifiants stables** (`stock:N`, `metric:N`, `quick:NOM`, `oem:id`, `app:paquet`, `pair:a|b`, `empty`), **pas** des titres. Les libellés traduits (`METRIC_NAMES`, `STOCK_NAMES`, « Block A/B », « Layout saved »…) ne servent qu'à l'affichage ; le code de sauvegarde/lecture/validation est **identique** à l'original (seules des constantes d'affichage diffèrent). Pas de tri par défaut ni de chargement tardif qui écrase l'ordre repéré dans ce chemin.
- **Conclusion D : aucune régression de persistance des widgets n'est démontrée par l'analyse statique ; aucune correction de code n'a donc été appliquée** (pas de réinitialisation ni de migration). Si l'ordre ne se conserve pas sur l'appareil, il faudra le reproduire (voir checklist) ; je n'exclus pas une cause d'exécution (cycle de vie, timing) que la statique ne voit pas.
- Chaînes traduites comparées : 3 types vérifiés — (a) `hashCode`/`switch` : le seul défaut introduit par la traduction (clavier météo) est corrigé depuis D ; nouveau balayage sur F : **0 écart nouveau** par rapport à l'original ; (b) comparaisons `equals/startsWith` sur libellés (97 sites traduits ensemble des deux côtés, ex. `Panel`/`Sound`, `WARNING`, `N/A`, `Autofocus on move`, noms de villes) : cohérents ; (c) clés de préférences/JSON (`profiles`, `freq`, `mem_total`, clés `a_/b_`, `quick_*_action`) : **non traduites**.
- Points secondaires non bloquants : les anciens événements du journal JMGO Temp ne sont que du texte d'affichage (stockage JSON à clés techniques) ; placeholders/pluriels/tableaux : contrôlés lors de E (nombre d'éléments identique, placeholders identiques, 1 chaîne corrigée).

## E. Validation (ce qui est vérifié où)
| Niveau | Contenu |
|---|---|
| Vérifié dans le code | Aucune référence restante à `SettingsPlusKeyboard*`, `SettingsPlusImePackageReceiver`, `SettingsPlusVoicePermissionActivity`, `Support*`, `support_qr`, `support_nav_heart` (APK ré-décodé) ; aucune classe `recovery` référencée mais absente ; manifeste sans service IME/récepteur/activité voix ; scan des `switch` sur chaînes : 0 nouvel écart ; XML modifiés bien formés ; patch `50-F1-…` s'applique sur E et reproduit F. |
| Compilé | apktool 3.0.3 : OK ; zipalign OK ; apksigner v1/v2/v3 OK ; certificat identique à E ; ressources : seules différences vs E = −`support_nav_heart`, −`xml/settingsplus_ime`, +2 chaînes « credits » (identifiants des autres ressources inchangés). |
| **À tester sur appareil** | Tout le comportement : démarrage, entrées de texte, navigation, widgets, persistance après redémarrage. **Rien n'a été testé sur le projecteur.** |

## Checklist manuelle courte
1. Installer F1 par-dessus E (même signature de test) puis ouvrir Settings+ : démarrage sans plantage ; page Général en tête, plus d'onglet « Support ».
2. Saisie : Météo (nouvelle ville, touches Clear/Space/Find/⌫, validation), recherche dans les réglages ; vérifier que le clavier système choisi s'affiche ailleurs (ligne « Keyboard » pour en choisir un).
3. Réglages › Système › À propos : ligne « Credits » visible.
4. Tableau de bord : déplacer un widget, voir « Layout saved » ; fermer/rouvrir le tableau de bord ; **redémarrer le projecteur** ; vérifier l'ordre. Si l'ordre n'est pas conservé : noter l'action exacte (bloc A ou B, type de widget) et me le transmettre.
5. Vérifier que Color Range, 3D Frame Packing, météo, traduction restent comme dans E.
Retour arrière : réinstaller E (même signature ; `versionCode` 3832 < 3833 impose une désinstallation/`-d` côté installation, donc conservez l'APK E testsigned inchangé dans `/workspace/out`).

## Fichiers
`JMGO_SettingsPlus_v1.18_beta-F1-unsigned.apk`, `…-F1-testsigned.apk`, `50-F1-remove-ime-donation.patch` (depuis E), `scripts/build_F1.sh`, `SHA256SUMS`, `REPORT_F1.fr.md`.
