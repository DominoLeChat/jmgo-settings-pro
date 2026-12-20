---
name: project-settingsplus-versions
description: Lignée des variantes SettingsPlus (A→F1), laquelle est validée sur appareil, base de travail et clé de signature
metadata:
  type: project
---

Variantes (dossiers /workspace/work/{A..F}, APK dans /workspace/out) : A (traduction), C (Frame Packing 3D), D (clavier météo corrigé) **validées sur appareil** ; E (D + Color Range visible) **« fonctionne très bien », référence validée** ; F1 (E sans clavier IME intégré ni onglet donation, versionCode 3833) construite le 2026-11-17, **non testée**. Base de F1 = arbre /workspace/work/E commit 4f8cfa0a. Clé de test unique : /workspace/keys/test.jks (cert SHA-256 b05da421…543e), ne jamais en générer une autre. Chaîne : apktool 3.0.3 (/workspace/tools), tmp Java sous /workspace/work/tmp3.

**Why:** éviter de repartir d'une mauvaise base ou de changer l'identité de signature (mise à jour sans désinstallation).

**How to apply:** partir de E (jamais D par défaut), travailler dans une copie, conserver tous les APK existants ; projets HDR/HLG/iris/laser/AI DBL/HDR10+/audio en pause sauf demande explicite. [[user-firmware-version]]

**F1 testée et fonctionnelle (référence courante, 2026-11-22). G1 (DBL gardé au démarrage + JMGO Temp 30 s, option A ventilateur) construite, non testée.** Travail G (DBL au démarrage + audit thermique) : analyse faite, **aucune modification** ; en attente de décisions (REPORT_G_AUDIT.fr.md). Faits clés : get(0x380) renvoie la valeur mémorisée, pas l'état puce ; pas de lecture DLP exposée ; set(0x380,1) déclenche une liaison firmware (luminosité 100, mode -1, iris ≥F/6 → F/2) donc toute ré-application doit être gardée. Écritures ventilateur de l'app : 0x70 (original, masqué) et 0x12b dust-removal (original, visible) ; le mod n'écrit rien de thermique.

**I1 (2026-11-25)** : portage de l'officiel 8.1.1158 (firmware 1.1.52.6) sur F1, vc 3837, non testée ; iris dynamique EXCLU (touche DBL/moteur), contraste auto + entrée portrait + raccourcis Dashboard/Lifecycle NON fusionnés (conflits), pas d'interrupteur « masquer ». Rapport /workspace/out/REPORT_I1.fr.md, notes /workspace/work/I1_NOTES.md.

**K (2026-11-27)** : à partir du nouvel APK russe /workspace/in/JMGO_SettingsPlus_v1.19_beta.apk (vc 3840), version anglaise complète construite dans /workspace/work/K, vc 3841, même clé F1, non testée. Clavier russe + donation retirés, météo France (Open-Meteo countryCode=FR, Paris), clavier météo latin. Rapport /workspace/out/REPORT_K.fr.md.

**K2 (2026-11-27)** : K1 + HDR taille/gain, DV gain, MEMC, CCT/Duv, Contrast Auto, iris dynamique (expérimental), positionnement IA, Region Guard fiabilisé ; OTA-guard retiré, updater GitHub neutralisé ; vc 3842, firmware visé 1.1.52.6 (FwGate), non testée. Rapport /workspace/out/REPORT_K2.fr.md, arbre /workspace/work/K2.

**K3 (2026-11-28)** : corrige le crash de K2 (LifecycleDialog K1 + lambdas JMGO sans getTAG). Règle : chaque classe + toutes ses $ et lambdas courtes viennent de la MÊME version. Vérificateur strict /workspace/work/K3/verify.py (compare à la base de l'APK russe : 110 écarts historiques). K3 vc 3843, propre, non testée. Rapport /workspace/out/REPORT_K3.fr.md.

**K4 (2026-11-28)** : corrige le ClassCastException de K3 (classes courtes obfusquées de versions mélangées : z de K1 != z de JMGO). K4 = K1 + groupes JMGO en place seulement par fermeture depuis les fonctions, collisions de classes courtes renommées *_n4. Outils /workspace/work/K4/build_k4.py + /workspace/work/K3/verify*.py (vérif. observateurs). vc 3844, non testée. Rapport /workspace/out/REPORT_K4.fr.md.

K5 (versionCode 3845, 2026-11-28, non testée) : cause racine = `SafePictureManagerImpl.getString/setString` stub (""/no-op) → 0x561/0x564/0x585 redirigés vers `OemSoundBinderClient`; lensAuto.json ajouté; `SafeNum` pour parse sûr. Non résolus : MEMC grisé (logique VideoPage officielle), Region Guard absent (cause non prouvée, trace ajoutée). APK : /workspace/out/JMGO_SettingsPlus_v1.19_beta-K5.apk. Build : apktool `/workspace/tools/apktool_3.0.3.jar` avec `-f`, après `rm -rf src/build` (le `apktool` système échoue sur les noms `$`).

K6 (versionCode 3846, 2026-11-28, non testée) : K5 testée OK = iris, DV taille/gain, HDR. Cause racine CCT « Custom » : `packed-switch` sur ids de vues devenus non consécutifs après fusion des ressources (idem 3 tables : modes DV, modes d'image x2) → réécrits en `sparse-switch` (verify_switch.py, réf. = officiel NEW = APK du firmware 1.1.52.6). 0x584 routé via OemSoundBinderClient. MEMC : logique officielle inchangée, seule la source HDMI/HDMI2 non journalisée peut bloquer (log ajouté). Region Guard : cause du panneau absent NON prouvée, pose différée + traces (tag RegionGuard). Leçon : toujours auditer les switch sur ids lors d'une fusion de res/ids. K5/src restauré à l'identique après modif accidentelle (ne jamais éditer un dossier livré : copier d'abord).

L1 (versionCode 3852, 2026-11-29, non testée) : NOUVELLE BASE = hotfix de l'auteur `/workspace/in/JMGO_SettingsPlus_EN.apk` (1.19-hotfix-en9, vc 3851, dérive du v1.19 russe, signé autre clé) ; travail dans /workspace/work/L (src = copie de HF décodé ; HF intact). Le hotfix fait déjà : HDR/DV/CCT-Duv/IA/Contrast Auto (à sa façon, middleware vendored `com.jmgo.vendor.middleware`, plus de stub image), pas iris dynamique ni MEMC. L1 = hotfix + anglais forcé (res défaut = values-en fusionné, autres langues vidées, Locale figée) + retraits (clavier russe, don, OTA guard, GitHub, REQUEST_INSTALL, menu Protection) + météo Paris + SafeNum + iris (groupes K6 + lensAuto + layout/drawables) + MEMC (classe autonome MemcSpeedItem, logique officielle) + RegionGuardActivity autonome (launcher) + service K6. Livrables /workspace/out/{JMGO_SettingsPlus_L1.apk,REPORT_L1.fr.md,scripts/L1}. K6 = version de secours.
Leçons : (1) le hotfix vise la même base que K1 (R119 + auteur) → groupes non modifiés par l'auteur (VideoPage, ApertureAdjust*) = identiques à R119, donc les groupes K6 s'y insèrent ; (2) verify_switch2.py compare noms/clés (pas les labels) ; (3) `apktool` système échoue, utiliser /workspace/tools/apktool_3.0.3.jar avec tmpdir /workspace/work/tmp5 ; (4) toujours copier avant d'éditer.

L2 (versionCode 3853, 2026-11-30, non testée) : L1 testée OK par l'utilisateur (Region Guard bon tel quel). L2 = L1 + `recovery/AutoRestore` (réactivation auto d'AI DBL 2.0 = DLP 0x380 après coupure par VRR/HFR/faible latence). Cause : le FIRMWARE (hippo `DynamicBlackByDlpLinkageProfile`, événement display.highRefreshRate=true → setEnabled(false)) ; aucun résolveur sur false. Iris dynamique : on→force DBL on, off→force DBL off ; DBL manuel off n'éteint pas l'iris. Hooks : App.onCreate, 2 lambdas d'interrupteur (VideoPage$onViewCreated$15, PictureBrightSettingsCfg$onViewCreated$1), après l'écriture. Travail /workspace/work/L2 (L intact). Machine d'état sondée 1,5 s, prefs k6_autorestore_v1, tag logcat AutoRestore. Clé de test : /workspace/keys/test.jks (mdp dans out/scripts/build_E.sh).

- L3 (2026-11-30): APK /workspace/out/JMGO_SettingsPlus_L3.apk, versionCode 3854, SHA-256 00a2cc60…1e025, same key. L2 testé OK par l'utilisateur. L3 = icône AI DBL « ON grisé » pendant blocage (AutoRestore.pausedOn + VideoPage.setAIBlack2Status) + raccourci GAMING_MODE_TOGGLE (classe GamingMode, tag GamingMode, pseudo __quick.gaming_mode__, enregistré dans RemoteKeyBridge/RemoteCompactPicker/QuickActionPicker/QuickActionExecutor). Faible latence « Extreme » = Ultra Speed = niveau 2 (0x541) + mode auto 2 (0x540). Ordre firmware : ALLM avant VRR/HFR. Généralisation d'AutoRestore à d'autres options abandonnée par l'utilisateur. Non testé sur appareil.
- L5 MQTT (2026-11-30): accord utilisateur, étapes A–G. A faite (/workspace/out/L5_A_SOURCES.fr.md). B bloquée: d8/android.jar absents de /workspace/tools (seul apktool). javac 17 présent. Attendre les outils ou accord pour smali à la main.
- L5 (2026-11-30/12-01): MQTT livré L5-B..G dans /workspace/out (final L5-G versionCode 3856), sources /workspace/work/L5 et /workspace/out/scripts/L5, rapport REPORT_L5.fr.md. Outils r8-8.0.40 + android-34.jar installés dans /workspace/tools. Non testé sur appareil.
---
name: user-firmware-version
description: "Firmware installé sur le projecteur JMGO KD11CN de l'utilisateur (confirmé) et statut de la config active"
metadata:
  node_type: memory
  type: project
  originSessionId: 8443f8da-3418-4fad-a3a6-16f677c16f5a
  modified: 2026-11-11T15:17:32.858Z
---

Le projecteur de l'utilisateur (JMGO KD11CN) utilise le firmware **1.1.31.25** (confirmé par l'utilisateur le 2026-11-11), identique à l'archive OTA /input/d4af8dca9b814e10954c54e698a25266.zip analysée sous /workspace/firmware/.

**Why:** les conclusions tirées du firmware analysé s'appliquent donc à son appareil, mais les valeurs de configuration *actives* (propriétés jmgo.*, INI effectivement chargés, EDID par entrée) restent à vérifier : ne pas les présenter comme démontrées.

**How to apply:** citer 1.1.31.25 comme version installée ; distinguer « configuration candidate (fichiers du firmware) » et « configuration active démontrée ». Variantes APK : A, C, D validées sur appareil ; E construite mais non testée. L'utilisateur exécute lui-même toute commande sur l'appareil (aucun ADB/accès de ma part).


**Mise à jour 2026-11-25 :** l'utilisateur a désormais le firmware **1.1.52.6** (archive /workspace/new-firmware, extrait dans /workspace/firmware_new ; patch 2026-06-05). Son Settings officiel = 8.1.1158. Ne pas appliquer à ce firmware les conclusions tirées de 1.1.31.25 sans les revérifier. Rapport : /workspace/out/REPORT_I1_ETAPE1.fr.md (dynamic aperture désactivée sur KD11CN, 0x381/0x430 absents).
---
name: reference-stock-settings-apks
description: Où trouver les APK officiels JMGO Settings (ancien dans le firmware, nouveau fourni) et leurs empreintes ; la beta Settings+ dérive de l'ancien
metadata:
  type: reference
---

- Ancien officiel = celui du firmware installé 1.1.31.25 : `/workspace/firmware/rootfs/system_ext/app/JmGOSetting_OS8.0/JmGOSetting_OS8.0.apk` (copie `/workspace/work/OLD/stock_fw_1.1.31.25.apk`), `com.jmgo.setting.x` 8.1.987 (vc 3624), SHA-256 a24d9cef…8520, signé clé plate-forme b2692f5a…31e9, uid système.
- Nouvel officiel fourni par l'utilisateur : `/workspace/JmGOSetting_OS8.0.apk`, 8.1.1158 (vc 3795), SHA-256 47ccbf02…4cc6, même signataire.
- Beta d'origine `/input/JMGO_SettingsPlus_v1.18_beta.apk` (a939c1b7…) contient les 12 257 classes de l'ancien officiel ; décodage de base = commit git 91647ff5 dans /workspace/work/F. Décodages d'analyse : /workspace/work/{OLDd,NEW,BASE}.
- Rapport : /workspace/out/REPORT_DIFF_OFFICIEL.fr.md (reco : rester sur F1 tant que le nouveau firmware n'est pas installé ; nouveaux index DLP 0x214/0x381/0x3b1/0x3b3/0x430 absents de 1.1.31.25).

**Why:** évite de redemander l'ancien APK officiel à l'utilisateur. **How to apply:** réutiliser pour toute comparaison officiel/F1. [[project-settingsplus-versions]]
