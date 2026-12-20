# L5 — MQTT / Home Assistant (étapes B à G) — rapport

APK final : `/workspace/out/JMGO_SettingsPlus_L5-G.apk` (paquet `com.jmgo.setting.clone`, versionCode **3856**, « JMGO Settings+ L5 », même clé `b05da421…543e`, v1+v2+v3).
- L5-B : `43fade5a55645ead42371bba42baa4661222330c0aad63f4e022beaa2eed8259`
- L5-C : `68dea9609579252be7a8680e5adb250370e81cb6214542976bac8c5d1a5096af`
- L5-D : `de3bd4bc314bcf0fcb8aab951ae974ea7e4f7ff09856c93523c3bb3429d64806`
- L5-E : `b16e71277d3f1da52eb76a1883fc28ccf2bf837e7cdcfbc18d7580e85f539af4`
- L5-F : `becc99834eba810bc24f1404801545f88755df8fb1d57241f90f1b4ade6dbbc9`
- L5-G : `5f1ced8109b9506e02ea321c72ee3362cd55ca7eddcdee0643121d9a2a9c1c30`

## Outillage
r8/d8 8.0.40 (Google Maven, SHA-1 vérifié) et android-34.jar (platform-34-ext7_r03.zip, dl.google.com, SHA-1 vérifié) installés dans /workspace/tools (`r8-8.0.40.jar`, `android-34.jar`, traçabilité dans SOURCE.txt). Java 8 → d8 → `classes7.dex` ajouté à l'APK. Rien d'autre téléchargé. Aucun client MQTT préexistant dans l'APK : client minimal écrit (≈330 lignes).

## Ce qui est livré, étape par étape
| Étape | Contenu | Prouvé | Compilé | À tester sur l'appareil |
|---|---|---|---|---|
| A | sources confirmées (`L5_A_SOURCES.fr.md`) | lecture | — | — |
| B | menu System > MQTT, réglages, client, découverte, disponibilité + LWT, compteurs | client testé sur JVM contre un mini-broker (voir §3) | oui | page, saisie texte, bouton Test, connexion réelle à Mosquitto |
| C | switch Gaming mode (commande ON/OFF explicite + état relu) | appels identiques au raccourci L4 | oui | commande depuis HA, retour « busy » |
| D | températures, lasers, ventilateur, CPU, mémoire, stockage (via Monitor) | formes JSON lues dans Monitor | oui | valeurs réelles, entités masquées si absentes |
| E | états (alimentation, entrée, VRR, ALLM, HFR, faible latence, AI DBL, iris, Contrast Auto, mode d'image, MEMC, HDR, CCT) + AutoRestore + Region Guard | getters de l'UI | oui | cohérence avec l'interface |
| F | commandes niveau 1 (VRR, ALLM, HFR, faible latence, mode d'image, volume, source) et niveau 2 (AI DBL 2.0, Contrast Auto) | appels de l'UI | oui | chaque commande, exclusions |
| G | événements (écran, réseau, volume, AI DBL, HFR, AutoRestore), RSSI, versions, sensibles, niveau 3 (iris) | — | oui | idem |

## Contrôles (APK final G, décodé)
Liaison 113 erreurs et types 160, **identiques à L4, 0 nouvelle** ; manifeste 36 composants, 0 classe manquante (inchangé : aucune permission nouvelle) ; tables switch 65, 0 défaut ; ressources : 2 ids inconnus préexistants ; assets : 2 noms préexistants. Modifications smali : 5 fichiers (App : 1 ligne ; SystemPage : 1 appel ; GamingMode : cible explicite ; + 2 classes neuves `MqttCfg`, `SystemPage$MqttOpen`) et 1 id de ressource (`mqtt_menu_item`).

## Test du client sur la JVM (réalisé)
`/workspace/work/L5/test/run_client_test.sh` : broker de test Python (CONNECT+LWT, QoS0, retain, jokers, ping, déconnexion brutale). Résultats : connexion+CONNACK, message reçu, drapeau retain, 7 réveils en 5 s de silence (keep-alive 2 s → pas de boucle active), wakeup() interrompt le poll, perte de connexion détectée, LWT émis par le broker, reconnexion, broker injoignable → erreur en 3 ms, mauvais identifiants refusés. **Tous PASS.** Mosquitto n'est pas installé ici (mini-broker utilisé, comme prévu).

## Entités Home Assistant (appareil unique « JMGO Projector », `homeassistant/<type>/jmgo_<id>/<clé>/config`, retenu)
Sujets : disponibilité `<préfixe>/status` (LWT `offline`, retenu) ; état `<préfixe>/<clé>/state` ; commande `<préfixe>/<clé>/set` ; réponse `<préfixe>/<clé>/result` (ok / busy / blocked… / invalid / out of range / denied / rate limited).
| clé | nom | groupe | étape | commande |
|---|---|---|---|---|
| mqtt_cpu_ms | MQTT module CPU time | diag | B |  |
| mqtt_publishes | MQTT published messages | diag | B |  |
| mqtt_reconnects | MQTT reconnections | diag | B |  |
| mqtt_bytes | MQTT traffic | diag | B |  |
| gaming_mode | Gaming mode | state | C | sw L1 |
| system_temp | System temperature | thermal | D |  |
| dmd_temp | DMD temperature | thermal | D |  |
| lens_temp | Lens temperature | thermal | D |  |
| throttled | CPU throttled | thermal | D |  |
| cpu_usage | CPU usage | thermal | D |  |
| cpu_freq_pct | CPU frequency | thermal | D |  |
| fan_duty | Fan duty | thermal | D |  |
| fan1_rpm | Fan 1 speed | thermal | D |  |
| fan2_rpm | Fan 2 speed | thermal | D |  |
| fan_mode | Fan mode | thermal | D |  |
| laser_current | Laser current | thermal | D |  |
| memory_available | Memory available | thermal | D |  |
| memory_total | Memory total | thermal | D |  |
| storage_free | Storage free | thermal | D |  |
| boot_time | Last boot | thermal | D |  |
| power | Display | state | E |  |
| input | Input source | state | E |  |
| input_signal | Input signal | state | E |  |
| input_fps | Input frame rate | state | E |  |
| vrr | VRR | state | E | sw L1 |
| allm | ALLM | state | E | sw L1 |
| high_refresh | High refresh rate | state | E | sw L1 |
| low_latency | Low latency | state | E | sel L1 |
| low_latency_active | Low latency active | state | E |  |
| ai_dbl | AI Dynamic Black Level 2.0 | state | E | sw L2 |
| iris | Dynamic iris | state | E | sw L3 |
| contrast_auto | Contrast Auto | state | E | sw L2 |
| picture_mode | Picture mode | state | E | sel L1 |
| memc | MEMC level | state | E |  |
| hdr_detected | HDR detected | state | E |  |
| hdr_mapping | HDR mapping level | state | E |  |
| cct | Color temperature | state | E |  |
| autorestore_memory | AutoRestore AI DBL memory | automation | E |  |
| autorestore_pending | AI DBL paused by a blocking condition | automation | E |  |
| region_guard | Region Guard | automation | E |  |
| brightness | Brightness | picture | F |  |
| contrast | Contrast | picture | F |  |
| volume | Volume | picture | F | num L1 |
| mute | Mute | picture | F |  |
| source | Source | state | F | sel L1 |
| wifi_rssi | Wi-Fi signal | network | G |  |
| firmware | Firmware version | versions | G |  |
| dlp_version | DLP version | versions | G |  |
| dlp_model | DLP model | versions | G |  |
| apk_version | Settings+ version | versions | G |  |
| wifi_ssid | Wi-Fi network | network | G |  |
| wifi_bssid | Wi-Fi access point | network | G |  |
| ip_address | IP address | network | G |  |
| foreground_app | Foreground app | state | G |  |
(+ laser2_temp à laser4_temp, étape D.) Les entités de commande sont des switch/select/number seulement si « Allow control » est activé, sinon des capteurs en lecture seule ; l'ancien type est retiré de HA automatiquement. Une entité jamais lisible après 3 essais est masquée (config vidée), sans plantage ni journal répété.

## Décisions prises
- Un seul thread `MqttPub` (NIO, `Selector.select` avec délai = prochain ping/sondage), connexion persistante, QoS 0, keep-alive 90 s (ping à 72 s), aucune file : dernière valeur par sujet, rien n'est mémorisé hors connexion (état complet republié à la reconnexion). Reconnexion 5→10→30→60→300 s + jitter, seulement si le réseau est disponible ; option coupée : aucun thread, aucun récepteur.
- Événementiel : écran, réseau/RSSI, volume, AI DBL (`dynamic_black_enabled`), haute fréquence (`jmgo_auto_high_refresh_rate`), préférences AutoRestore. Sondage (intervalle réglable 30 s–10 min, 60 s par défaut) pour le reste, jamais en veille d'écran ; compteurs toutes les 5 min. Seuils : 1 °C, 5 %, 5 dBm.
- Monitor : lecture ponctuelle par `addListener`+`acquire(false)` → un instantané → `release` (pas d'échantillonnage permanent ajouté).
- États retenus (sauf compteurs). Préfixe et ID client : identifiant aléatoire persistant de 6 hexa (jamais le numéro de série). Mot de passe : AES-GCM, clé dans l'Android Keystore. Messages de commande retenus ignorés. Saisie de texte : boîte de dialogue (type superposition car le panneau n'est pas une activité).
- Veille : reste connecté par défaut ; réglage « Stay connected in standby » OFF → publie `offline` retenu puis se déconnecte, reconnexion à l'allumage.
- **Non livré faute de chemin d'interface confirmé** (pas de valeur inventée) : commande de luminosité, contraste, CCT et niveau de mapping HDR (lecture seule seulement : l'interface passe par des modes utilisateur/dialogues, ou l'association valeur↔libellé n'est pas prouvée) ; positionnement IA ; extinction ; heures de la source lumineuse (introuvables) ; HDR « taille/gain » (inexistant). Mode d'image : 6 valeurs sûres (standard, soft, vivid, office, cinema, movie) tirées de la propriété firmware `jmgo.mode.pictureMode`. Jamais de commande : ventilateur, dépoussiérage, seuils, protections, lasers, Region Guard.
- Exclusions des commandes : AI DBL 2.0 ON refusé si VRR/haute fréquence/office overlap (mêmes règles de grisage que la page Video) puis passe par `BrightnessData.setDynamicBlack` + `AutoRestore.userSet` comme l'interrupteur ; Contrast Auto ON refusé si l'iris est actif ; iris ON refusé si Contrast Auto actif (garde-fou existant en plus) ; iris : seulement si « Allow hardware controls », 1 ordre / 5 s ; gaming mode : cible explicite ON/OFF (mêmes séquences que L4), `busy` si une séquence tourne (les commandes VRR/ALLM/HFR/faible latence aussi) ; l'état réel est relu 1 s et 4 s après chaque commande (gaming : 2, 5, 9 s) et publié de force.

## Menu « MQTT » (dernier élément de la page System, mêmes composants ConfigItem, navigation télécommande)
Enable MQTT (OFF) · Broker host · Broker port (1883) · Username · Password (Keystore) · Client ID · Topic prefix · Home Assistant discovery prefix (homeassistant) · Publish interval (30 s/1/2/5/10 min, 60 s) · cases par groupe · Allow control from MQTT (OFF) · Allow hardware controls (OFF) · Publish sensitive data (OFF) · Stay connected in standby (ON) · Test connection · Status · Last error · Module counters. Tout est en anglais. Le menu est ajouté à la page System ; si votre onglet « System » est un autre écran que `SystemPage`, dites-le-moi.

## Procédure de test sur l'appareil
1. Installer L5-G. Avant : `adb logcat -b crash -c; adb logcat -c`. Sur le PC : `mosquitto_sub -h <broker> -v -t '#'`.
2. System > MQTT : renseigner host (IP), port, utilisateur, mot de passe ; « Test connection » doit afficher « OK ». Activer « Enable MQTT ».
3. `adb logcat -d -s MqttPub AutoRestore GamingMode` : « connected to … ». Dans mosquitto_sub : `…/status online`, les configs `homeassistant/…/config`, puis les états.
4. Home Assistant : appareil « JMGO Projector » avec ses entités. Activer « Allow control » puis tester Gaming mode ON/OFF (réponse `…/gaming_mode/result`), VRR, ALLM, etc. ; vérifier que l'état publié correspond à l'interface et que AI DBL revient (AutoRestore).
5. Perte de réseau / arrêt du broker : le statut passe à « disconnected », reconnexions espacées jusqu'à 300 s, aucun CPU ; retour du broker → reconnexion seule.
6. Exclusions : iris ON avec Contrast Auto actif → `blocked` ; AI DBL ON avec VRR actif → `blocked`.

## Mesure de la consommation
`adb shell top -H -b -n 1 | grep -i MqttPub` (thread nommé) ; `adb shell dumpsys cpuinfo | grep jmgo.setting.clone` ; `adb shell dumpsys meminfo com.jmgo.setting.clone` ; `adb shell dumpsys alarm | grep -i jmgo` (aucune alarme attendue) ; `adb shell cat /proc/<pid>/task/<tid>/stat` (utime+stime avant/après 1 h). Compteur interne : entité « MQTT module CPU time » (ms, temps CPU du thread seul), plus publications, reconnexions, octets. Comparer 1 h option OFF puis 1 h ON ; critère visé < 0,1 % de CPU moyen. Remarque honnête : la lecture de Monitor lance brièvement son propre thread (≈ 1 fois par intervalle) ; son coût n'est pas compté par le compteur interne mais apparaît dans `dumpsys cpuinfo`.

## Retour arrière
Désactiver « Enable MQTT » (HA voit l'appareil indisponible), ou réinstaller L4 (`JMGO_SettingsPlus_L4.apk`, même paquet et clé : pas de désinstallation). Les réglages restent dans `k7_mqtt_v1` ; pour effacer : Réglages Android > Applis > Settings+ > Stockage > Effacer les données (ou désinstaller). Les entités retenues restent dans HA tant qu'on ne les supprime pas.

## Risques connus (à lire)
- Smali/dex non vérifiés par ART hors appareil ; le service (partie Android) n'a pu être testé qu'à la compilation et par relecture : le premier test sur l'appareil est décisif.
- Boîte de saisie de texte en fenêtre superposée : comportement du clavier à confirmer.
- Valeurs supposées : Contrast Auto/iris = 1 pour « on » (déjà utilisées par le code existant), `hdr_detected` = état HDR > 0 (à confirmer), forme exacte du JSON de Monitor (clés lues défensivement ; absentes = entité masquée).
- Region Guard : si son VPN est actif, le trafic MQTT peut y passer (non testé, non modifié).
