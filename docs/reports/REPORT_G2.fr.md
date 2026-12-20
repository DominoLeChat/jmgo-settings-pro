# G2 — journaux inconditionnels, réécriture DBL au réveil, notification

Version `JMGO Settings+ v1.18 beta-G2` (versionCode 3835 ; G1 = 3834). Base : G1 (commit `aaef2cf1`), copie `/workspace/work/G2`. Même certificat (`b05da421…543e`). G1, F1, E intacts. **Rien n'a été testé sur le projecteur.**

## Changements (patch `70-G2-dbl-wake-notice.patch`, 4 fichiers)
1. `DblBootSync` réécrit :
   - journal `JMGO_DBL_SYNC` **dès l'entrée de `schedule`** (modèle, uptime, pid) puis à chaque sortie : contexte nul, modèle ≠ KD11CN, déjà planifié, démarrage > 10 min, séquence lancée ;
   - à chaque tentative : source (boot/wake), n°, valeurs lues (mémorisé, luminosité, mode, iris), garde refusée, écriture et résultat, exceptions ;
   - **quota persistant de 2 tentatives par démarrage** (SharedPreferences `dbl_boot_sync`, clé = `Settings.Global boot_count`, repli sur l'heure de boot) ; un redémarrage du processus ne redonne pas de tentatives ;
   - **réveil** : `SettingBroadcast.onReceive` appelle `DblBootSync.onBroadcast` ; sur `com.jmgo.action.STR_SCREEN_ON` seulement (pas BOOT_COMPLETED) : tentatives à +12 s et +40 s, mêmes gardes (mémorisé = 1, luminosité 100, mode −1, iris cran 1..5 donc plus ouvert que F/6), même unique écriture `set(0x380,1)`. Ignoré si uptime < 150 s (la séquence de démarrage s'en charge). Une séquence plus récente annule la précédente. Pas d'écriture si une autre a eu lieu < 20 s plus tôt ;
   - séquence de démarrage inchangée : ≥ 45 s puis ≥ 120 s.
2. `DblNotice` (nouveau) : overlay bas-centre (`TYPE_APPLICATION_OVERLAY`/`TYPE_PHONE`, non focalisable, non tactile, ~4 s, un seul à la fois), repli **Toast** (bas-centre) si pas de permission overlay ou échec. Permission `SYSTEM_ALERT_WINDOW` déjà déclarée ; son octroi sur l'appareil n'est pas vérifié.
3. Textes : « AI DBL : commande envoyée » (première écriture réussie de la séquence) ; si aucune écriture réussie à la fin : « AI DBL : commande refusée (gardes) » ou « AI DBL : échec de l'envoi ». **Jamais « actif »**. Rien si bouton OFF (mémorisé ≠ 1) ni si quota/écriture récente. Seulement au démarrage et au réveil.
4. Désactivation : `adb shell settings put global settingsplus_dbl_notice 0` (réactiver : `… 1` ou `settings delete global settingsplus_dbl_notice`). Pas d'écran de réglage.
Aucune autre modification. Une seule écriture DBL (0x380), mêmes gardes que G1.

## Prouvé dans le code / compilé / à tester
- **Prouvé dans le code** : le patch s'applique sur G1 et reproduit G2 ; un seul `set(II)Z` (index 0x380) ; `STR_SCREEN_ON` figure dans la liste de diffusions de `ActivityManagerService` et dans le manifeste (`SettingBroadcast`) ; aucune lecture de l'état réel de la puce n'existe (le texte ne le prétend pas).
- **Compilé** : apktool 3.0.3 `-f`, zipalign, apksigner v1/v2/v3 OK, versionCode 3835, hooks présents dans l'APK ré-décodé. Aucune vérification d'exécution (pas de vérificateur de dex ni d'émulateur).
- **À tester sur appareil** : démarrage du processus au boot ; réception de `STR_SCREEN_ON` à la sortie de veille et son ordre vs réveil du DLP (délais 12/40 s = hypothèse) ; octroi overlay ; effet visuel du DBL ; absence de plantage des nouveaux chemins.

## Checklist (lecture seule ; ne pas utiliser `logcat -c`)
1. Après redémarrage complet, attendre ~3 min : `adb shell logcat -d -s JMGO_DBL_SYNC` → attendu : `schedule entered … model=KD11CN uptime_ms=…`, `boot sequence started`, `src=boot attempt=1 … write 0x380=1 ok=true` (ou raison du refus), `attempt=2`, `notice: overlay shown` (ou `toast shown`), `sequence finished`. Aucune ligne = le processus n'a pas démarré au boot.
2. Si les lignes `schedule entered` manquent mais d'autres tags existent : `adb shell logcat -d | grep -E "SettingBroadcast|JMGO_DBL"`.
3. Quota : second processus dans le même boot → `boot quota … reached`.
4. Bouton OFF : `stored=0 (button OFF…) no write, no notice`.
5. **Sortie de veille** : mettre le projecteur en veille puis le réveiller, puis `adb shell logcat -d | grep -E "STR_SCREEN_ON|JMGO_DBL_SYNC"` → attendu : `STR_SCREEN_ON received (wake) … uptime_ms=…`, `wake: scheduled …`, `src=wake attempt=1/2 …`. Voir aussi l'ordre avec le firmware : `adb shell logcat -d | grep -iE "DynamicBlackByDlpPolicy|STR_DLP_ON"`.
6. Vérifier visuellement l'overlay (~4 s, bas-centre, la télécommande reste utilisable) ; `adb shell settings get global settingsplus_dbl_notice`.
7. Retour arrière : réinstaller G1 (versionCode inférieur → désinstallation/`-d`) ; conserver les APK G1/F1.
