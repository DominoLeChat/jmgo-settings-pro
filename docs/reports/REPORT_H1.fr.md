# H1 — APK de DIAGNOSTIC (lecture seule, aucune réapplication)

`JMGO Settings+ v1.18 beta-H1`, versionCode 3836, base G2 (commit `db6ec587`, copie `/workspace/work/H1`), même certificat (`b05da421…543e`). G2, G1, F1, E intacts. **Non testée sur appareil.** Ce build n'écrit rien : plus de `set(0x380)`, plus de réécriture au démarrage/réveil, plus de notification (DblNotice supprimée). Aucun accès appareil, aucun adb.

## 1. Modèle trouvé dans le code
`Build.MODEL` est comparé à la chaîne exacte `KD11CN` (`PortabilityHardwareGate`, ex-`DblBootSync`) ; `PortabilityHardwareGate` contrôle aussi `Build.FINGERPRINT` (motif `/KD11CN:14/`). H1 journalise le modèle sans jamais en dépendre.

## 2. Lecture de l'état réel de la puce : route NON ÉTABLIE (donc non appelée)
Preuve dans le firmware (hippo, système) :
- `BaseDisplayPolicy.getDynamicBlackEnable()` = `getFunctionParam(3)` : `DisplayClient.setFunctionParam([3])` (index natif 0x1ba, tableau d'**un** élément) puis `DisplayClient.getFunctionParam()` (même index 0x1ba), `[0] > 0`. Les écritures DBL utilisent `setFunctionParam([3, on/off])` (deux éléments) : forme différente.
- Le même schéma « un élément puis lecture » sert aussi à d'autres lectures (`getVrrMaxFrameRate` id 0, `getDmdTemperature` id 4) → **plausible** que `[id]` soit un sélecteur de lecture. **Non prouvé** : le traitement de ce premier appel est dans le démon natif (`jmgohw_client_jni` / shark), non analysé ; je ne peux pas exclure qu'il change un état.
- Accès depuis l'application : `SharkClient` n'existe pas dans Settings+ (aucune classe `com.jmgo.shark`, aucune bibliothèque `jmgohw*`) ; il est utilisé par le service du firmware (uid système) via JNI. Le seul canal de Settings+ est le binder `jmgomiddle-01` / `IJmGODlpManagerService`, et **aucun index** ne mappe `getDynamicBlackEnable` (`getInternal(0x380)` lit `Settings.System dynamic_black_enabled`). Route binder : **non établie**. Réflexion/JNI direct : **exclus** par vos règles. Contrôles `hasSysSignature`/signature système de l'application : non nécessaires puisque aucune route n'est exploitable ; non analysés plus loin.
- Conclusion : **aucune sonde de la puce n'est appelée** (risque : un appel `setFunctionParam` à un index/une fonction non prouvé pourrait modifier l'état DLP). H1 s'arrête donc aux journaux de diagnostic, comme demandé.

## 3. Cycle de vie : ordre prouvé dans le firmware (réveil)
`PowerPolicy.lambda$onWakeUp` : envoie d'abord `com.jmgo.action.STR_SCREEN_ON`, puis planifie un lambda à +1 s, puis `onStandbyToRam(false)` (c'est ce chemin qui fait `DynamicBlackPolicy.resume()` → renvoi de `[3,1]`), puis `onBootCompleted("wakeUp")`. Donc `STR_SCREEN_ON` arrive **avant** la reprise du DBL par le firmware ; mes délais +12/+40 s de G2 étaient postérieurs à `resume()`. `STR_SCREEN_OFF` est émis par `PowerPolicy.onSleep`, `PRE_STR_SCREEN_OFF` par `BootShutdownPolicy$1`. L'émetteur de `STR_DLP_ON` n'a pas été trouvé dans hippo (présent dans la liste de `ActivityManagerService`) : non établi.

## 4. Ce que fait H1
- **Journal sans condition**, `android.util.Log.i` direct (tags `JMGO_H1` et `JMGO_DBL_SYNC`), chaque ligne : `wall=` (ms epoch), `up=` (uptime ms), `pid=`.
- **Fichiers** (ajout, jamais d'écrasement) :
  - principal, récupérable : `/sdcard/Android/data/com.jmgo.setting.clone/files/h1_diag.log` (= `getExternalFilesDir`; les lignes écrites avant que le stockage soit disponible sont mises en attente puis ajoutées) ;
  - secours (interne, lisible seulement avec root/run-as) : `/data/user_de/0/com.jmgo.setting.clone/files/h1_diag.log` (chemin exact non vérifié sur l'appareil).
- **Points de journal** : `App.<clinit>` (classe chargée), `App.onCreate` → `DblBootSync.schedule` (avant tout autre appel, entouré de `try/catch Throwable`), réception **manifeste** (`SettingBroadcast`) de toute action reçue (dont `BOOT_COMPLETED`, `STR_SCREEN_ON`) avec `model=` et `proc=` (cmdline), réception **dynamique** de `STR_SCREEN_ON/OFF`, `STR_DLP_ON`, `PRE_STR_SCREEN_OFF` (enregistrée au démarrage du processus ; actions aussi ajoutées au manifeste). Doublons manifeste/dynamique : un seul jeu de sondes (fenêtre 2 s), les deux réceptions sont journalisées. Aucune garde de modèle ne bloque un journal.
- **Sondes** (lecture seule) à l'événement, +5 s, +15 s, +45 s, après `process_start`, `BOOT_COMPLETED`, `STR_SCREEN_ON`, `STR_SCREEN_OFF`, `PRE_STR_SCREEN_OFF`, `STR_DLP_ON` : `get(0x380)` (valeur mémorisée), luminosité `get(0x200)`, mode `get(0x64)`, gear d'iris `get(0x213)` (toutes via le client binder existant, lecture), `Settings.System dynamic_black_enabled`, sysfs `/sys/class/jmgo_dlp/brightness` et `/sys/class/jmgo_dlp/version` (chemins déjà lus par JMGO Temp), `Build.DISPLAY`, `Build.FINGERPRINT`. Valeurs brutes, sans interprétation. Mention : la valeur brute du sysfs et `get(0x380)` ne sont pas l'état de la puce.

## 5. Procédure de test (lecture seule ; pas de `logcat -c`)
1. Installer H1 (même signature ; versionCode 3836 > 3835). Vérifier : `adb shell dumpsys package com.jmgo.setting.clone | grep -E "versionCode|versionName"`.
2. Redémarrer complètement ; attendre 2 min. Puis : `adb shell logcat -d | grep -E "JMGO_H1"` et `adb pull /sdcard/Android/data/com.jmgo.setting.clone/files/h1_diag.log`.
   Attendu : `App.<clinit> reached`, `DblBootSync.schedule entered … model=… proc=…`, `dynamic receiver registered`, `RECV src=manifest action=android.intent.action.BOOT_COMPLETED`, puis `PROBE process_start t+0s/5s/15s/45s`.
   Si **rien** (ni logcat ni fichier) : le code H1 ne s'exécute pas ; vérifier `adb shell pidof com.jmgo.setting.clone`, `adb shell logcat -d | grep -iE "AndroidRuntime|VerifyError|com.jmgo.setting"` et que l'APK installé est bien H1.
3. Veille/réveil (par la télécommande, sans commande moteur) : attendre 1 min en veille, réveiller, attendre 1 min. Puis `adb shell logcat -d | grep -E "JMGO_H1|DynamicBlackByDlpPolicy"` ou relire le fichier : `RECV … STR_SCREEN_OFF/ON` suivi de quatre `PROBE`.
   Note : en veille longue le processus peut être tué ; le réveil le relance via le récepteur manifeste (`proc=` et `pid=` changent).
4. Comparer `stored`, `Settings.System dynamic_black_enabled`, luminosité/mode/gear et sysfs entre boot, veille, réveil. Vous seul voyez si le DBL agit visuellement.

## 6. Prouvé / compilé / à tester
- **Prouvé dans le code** : H1 n'appelle aucun `OemDlpBinderClient.set` (aucune occurrence dans `H1Diag`/`DblBootSync*`), aucune écriture hors fichier de journal ; ordre `STR_SCREEN_ON` avant `resume()` ; absence de route de lecture DBL pour Settings+.
- **Compilé** : apktool 3.0.3 `-f`, zipalign, apksigner v1/v2/v3, versionCode 3836, patch `80-H1-diagnostic.patch` s'applique sur G2 et reproduit H1. Smali écrit à la main : aucune exécution ni vérification dex locales.
- **À tester** : exécution au boot, présence du fichier externe, réception des quatre événements, valeurs des sondes.
