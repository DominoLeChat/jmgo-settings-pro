# K3 — correction du plantage de K2 (classes de versions mélangées)

APK : `JMGO_SettingsPlus_v1.19_beta-K3-testsigned.apk`, SHA-256 `365d34b566d0c34e4797e7ac6fddbfdf63403023eae201db599737f2607ac570` (non signé : `dd9bb36d901581c27e5c61ace00e2b8f1403c76bf208a5933a8cc8496aa64494`). Paquet `com.jmgo.setting.clone`, versionCode **3843**, même certificat (`b05da421…543e`, v1/v2/v3 vérifiés). Arbre `/workspace/work/K3` ; aucun ancien fichier modifié. **Non installée, non lancée.**

## Cause (prouvée)
`LifecycleDialog` : K1 n'a **pas** de `getTAG()` (défini seulement dans la version JMGO 8.1.1158). Dans K2, la classe principale était la version **K1** (conflit non fusionné) mais ses 4 classes internes `$dismiss$1`, `$initAnimation$1`, **`$onCreate$1`** et `$registerObserve$3…CoroutineExceptionHandler$1` étaient la version **JMGO** (identiques à elle) et appellent `getTAG()` : `NoSuchMethodError` dans `$onCreate$1` au lancement. Mon ancien contrôle ne regardait que les méthodes des classes de premier niveau manquantes, pas les classes internes ni les descripteurs ; il était insuffisant.

## Vérificateur statique (`scripts/K3/verify.py`)
Pour chaque `invoke-*` et `iget/iput/sget/sput` vers une classe de l'application, vérifie classe, nom + descripteur exacts, dans la classe, ses super-classes et interfaces (y compris le `framework.jar` du firmware 1.1.52.6 pour les méthodes héritées, ex. `stopSelf`) ; accesseurs synthétiques (`access$…`, `getTAG`, `Companion`, `INSTANCE`) inclus ; vérifie aussi `new-instance`/`check-cast`/`const-class` et l'implémentation des méthodes abstraites. L'APK russe d'origine contient déjà **110 écarts « historiques »** (bibliothèques optionnelles absentes — BouncyCastle, Conscrypt, OpenJSSE, classes `Costar/Sys*` —, inlines Kotlin `Duration`, quelques lambdas non atteignables) : le contrôle compare à cette référence.
| Arbre | Écarts | Écarts **nouveaux** |
|---|---|---|
| APK russe d'origine | 110 | — |
| **K1** | 110 | **0** (propre) |
| **K2** | 152 | **42** : `LifecycleDialog.getTAG()`, `LifecycleDialog.a(Message)`, `setDialogLayoutParams()`, 30 méthodes de `GeneralPage`, `DashboardDialog.onDashBoardHide()`, `access$goPortraitGuide`, `PageFrameLayout.addPage`, `LightCfg70.<init>(Context,Integer)`, `SystemData.getDevice()`, `BluetoothLiveData90.getLeAudioProfile()`, `ScrollMixItem.setDuv/setStep/setSeekBarBeginText`… (**retrouve l'erreur du journal**) |
| **K3** (source) | 110 | **0** |
| **K3** (APK décodé) | 110 | **0** |
Contrôles complémentaires K3 : manifeste (34 composants, toutes les classes existent), ids de ressources du code présents dans `public.xml`, vues personnalisées des layouts (4 cas historiques identiques à K1).

## Corrections (groupes homogènes)
- **Reversion à la version K1 de tout le groupe** (classe + toutes ses `$…` + lambdas courtes `a`, `b`… du même paquet) pour : `LifecycleDialog`, `DashboardDialog`, `DashboardService`, `GeneralPage`, `SystemPage`, `SystemInfoCfg`, `SystemData`, `AudioPage`, `A2dpProfile`, `HidProfile`, `BluetoothLiveData90`, `CeilingModeReceiver`, `BuildConfig` et, par fermeture (classes qui appelaient une API absente de K1) : `SettingService`, `HeadersInterceptor`, `PageFrameLayout`, `BluetoothInfoCfg90` (+ les lambdas courtes concernées dans `module/general` et `com/jmgo/setting`). Les classes internes **nées de la version JMGO** (ex. `DashboardDialog$dismiss$2…`) sont retirées.
- **`ScrollMixView`** : le groupe passe à la version **JMGO** (nécessaire à CCT/Duv : `setDuv`, `setStep`, `setSeekBarBeginText`) et **votre modification de navigation** (haut/bas traitée à l'appui, `onKeyUp` simplifié) y est reportée.
- **`LightCfg70`** : constructeur de compatibilité `(Context, Integer)` ajouté (appelé par `LifecycleDialog` K1).
- Perte de fonctions JMGO non demandées par rapport à K2 : légères (en-tête HTTP de l'appareil, affichage LE Audio dans l'info Bluetooth, API portrait de `SettingService`) ; **HDR taille/gain, DV, MEMC, CCT/Duv, Contrast Auto, iris dynamique (expérimental), positionnement IA, Region Guard, suppression OTA/GitHub restent intacts** (même code que K2, mêmes garde-fous). Traduction K1, clavier/donation retirés : inchangés.

## Chaîne de démarrage
Atteignabilité par références depuis `App`, `SettingService`, `MainActivityTest`, `SettingsButtonAccessibilityService`, `RegionGuardBootReceiver`/`VpnService`, `WirelessAdb5558BootReceiver`, `SettingBroadcast`, `LifecycleDialog` (jusqu'à 2 960 classes) : **aucune classe atteignable n'a d'écart de liaison** (ni nouveau ni historique).

## Prouvé / compilé / à tester
- **Prouvé (outil)** : l'erreur de K2 est retrouvée ; K3 est propre ; manifeste et ressources cohérents.
- **Compilé** : apktool 3.0.3, zipalign, apksigner v1/v2/v3, décodage de contrôle OK.
- **Non couvert par l'analyse statique** : réflexion, accès à des ressources de type erroné, dispatch virtuel exotique, comportement réel de l'interface. **À tester sur l'appareil** : lancement, Réglages, chaque option (checklist de `REPORT_K2.fr.md`).

## Commandes de test (lecture seule)
`adb logcat -b crash -d` ; `adb logcat -d | grep -E "AndroidRuntime|FATAL EXCEPTION|NoSuchMethodError|NoClassDefFoundError|VerifyError|com.jmgo.setting.clone"` ; `adb shell dumpsys package com.jmgo.setting.clone | grep -E "versionCode|versionName"`. Ne pas utiliser `logcat -c`.
Fichiers : APK, `K3-fix-vs-K2.patch`, `scripts/K3/` (vérificateur, vérificateur de layouts, outil de reversion/fermeture), `SHA256SUMS`.
