# L8 — focus de la page MQTT principale (régression L6/L7)

APK : JMGO_SettingsPlus_L8.apk, versionCode 3859, SHA-256 feddfa2a2c14a3a59038bfcc7f69b89b452a0352fa83e190a2614700a98471a8
Diff : scripts/L8/MqttUi.diff (seul fichier modifié ; smali et ressources identiques à L7).

## Diff L5-G -> L6/L7 pour la page MQTT principale
- MqttOpen (ouverture : setMModuleItemId + setOperation(false)) : inchangé.
- MqttCfg.smali : inchangé. MqttUi : seulement le découpage Advanced.
- SystemPage : (1) setPageStyle(true,true) (canScroll) ; (2) l'entrée MQTT déplacée après « Log ».
- L5-G : aucune ligne ne recevait requestFocus ; le focus arrivait par effet de bord. Après L6, ce hasard ne se produit plus.
## Cause
Non prouvée à 100 % (pas d'appareil). Prouvé : ModuleView.<init> fait requestFocus() sur la racine encore vide, addPage
masque la page System (GONE), qui perd son focus, et aucune ligne MQTT ne le reçoit. Hypothèses (a) et (b) non nécessaires pour
l'expliquer ; (c) confirmée : les pages Screensaver/Keyboard/SettingsButton donnent le focus à leur première ligne, MQTT non.
## Correction (méthode des pages qui fonctionnent)
Page principale ET Advanced : requestFocus() sur la première ligne après construction, puis contrôle après attache
(post, puis 300 ms) : si findFocus() est null ou est la racine, la première ligne reprend le focus.
Défilement de System et ouverture de L6 (openSecondLevel / openThirdLevel) conservés : pas de retrait de cause.
## Relecture : qui reçoit le focus
| Page | A l'ouverture | Au retour |
|---|---|---|
| System -> MQTT | « Enable MQTT » (requestFocus + contrôle) | retour = System, focus sur l'entrée MQTT (id mqtt_menu_item posé par MqttOpen, mécanisme inchangé) |
| MQTT -> Advanced | « Client ID » | retour = MQTT, focus sur « Advanced » (id mqtt_adv_item, openThirdLevel) |
| Retour vers MQTT | page déjà construite : le focus est restitué par PageFrameLayout.onBack via l'id de ligne (pas de requestFocus) | idem |
## Contrôles : liaison 113 (0 nouvelle), types 160 (0), manifeste 36/0 manquante, permissions identiques, switch 65/0, res 2 et assets 2 préexistants.
## A tester : ouverture MQTT -> curseur sur Enable MQTT, haut/bas, OK ; Advanced idem ; retours. Si échec : adb logcat -d -s MqttPub PageFrameLayout.
## Retour arrière : réinstaller L7 (ou L5-G) par-dessus.
