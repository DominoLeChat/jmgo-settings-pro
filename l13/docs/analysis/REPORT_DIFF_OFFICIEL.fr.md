# Rapport de différences : officiel 8.1.1158 (nouveau) contre F1 — rien n'est modifié ni construit

Analyse statique hors ligne. Aucun fichier de F1 touché, aucun build, aucune installation, aucun accès appareil, pas de sous-agents. Décodages faits dans des dossiers séparés (`/workspace/work/{OLDd,NEW,BASE,cmp}`), apktool 3.0.3.

## Résumé (à lire en premier)

**Base de comparaison retrouvée, PROUVÉE (méthode 1)** : l'ancien officiel est dans le firmware 1.1.31.25 que vous avez installé : `/system_ext/app/JmGOSetting_OS8.0/JmGOSetting_OS8.0.apk`, package `com.jmgo.setting.x`, **8.1.987** (versionCode 3624), SHA-256 `a24d9cef1b45445b121779dcbdfadb2e5fc0c7dbddd2ca8bafd730344b448520`, copie : `/workspace/work/OLD/stock_fw_1.1.31.25.apk`. Le nouvel officiel est `/workspace/JmGOSetting_OS8.0.apk` (8.1.1158, versionCode 3795, SHA-256 `47ccbf02…4cc6`). La beta d'origine (`/input/JMGO_SettingsPlus_v1.18_beta.apk`, `a939c1b7…3100`) **contient les 12 257 classes de l'ancien officiel** : 12 086 identiques, 171 modifiées, 941 ajoutées. Elle dérive donc bien de la 8.1.987. Les 3 sources sont comparables.

Chiffres (smali, par fichier) :
| Comparaison | Identiques | Modifiés | Ajoutés | Supprimés |
|---|---|---|---|---|
| Ancien officiel → nouvel officiel (**JMGO seul**) | 10 873 | **1 352** | **315** | **32** (lambdas internes renommées, pas de paramètre) |
| Ancien officiel → beta (**auteur Settings+**) | 12 086 | 171 | 941 | 0 |
| Beta → F1 (**mes modifications**) | 13 072 | 84 | 1 | 42 |
| Ressources, ancien → nouvel officiel | | 40 | 104 | 0 |

- **Ajouts JMGO** : 56 chaînes (≈ 20 fonctions, section 2), 5 nouveaux index DLP, 12 nouvelles propriétés « support » conditionnant l'affichage, services A2DP-sink, pont Tencent (ktcp), synchro de projection, mode portrait, AI location.
- **Suppressions JMGO** : aucun paramètre ni clé de ressource supprimés (clés OLD-seulement : 0 ; ressources supprimées : 0). Je n'en conclus aucune.
- **Modifications JMGO** : 1 352 classes (912 dans `module/*`, reste dans widgets/data/event/BT) ; 8 textes modifiés. Beaucoup sont des refontes internes (lambdas renumérotées) que je n'ai pas toutes lues : AMBIGU tant qu'elles ne sont pas examinées.
- **Risque principal** : les nouvelles fonctions utilisent des **index DLP absents du firmware installé** (0x214, 0x381, 0x3b1, 0x3b3, 0x430 ; 0x3b0 aussi absent du fichier du service) et des propriétés `vendor.jmgo.support_*` **absentes** du firmware 1.1.31.25. Sur votre firmware actuel, les ajouts ne fonctionneraient pas (ou resteraient masqués) même s'ils étaient portés.
- **Conflits de fusion** : 89 classes modifiées à la fois par JMGO et par l'auteur, 18 par JMGO et par moi (dont `ThreeDData`/`ThreeDimensionNewCfg` pour le Frame Packing). Chaque fusion serait manuelle.
- **Fiabilité** : élevée pour « ancien → nouvel officiel » et « mes changements » (empreintes, historique git) ; moyenne pour les index/propriétés (recherche par motif, non exhaustive) ; faible pour le rôle précis des modules ktcp/projectionsync (déduit des noms et chaînes).
- **Recommandation** : **(c) rester sur F1 pour l'instant**, puis (a) en portage ciblé quand vous aurez le nouveau firmware (voir section 6).

## 1. Paquet et compatibilité

| | F1 | Nouvel officiel | Ancien officiel (firmware 1.1.31.25) |
|---|---|---|---|
| Paquet | `com.jmgo.setting.clone` | `com.jmgo.setting.x` | `com.jmgo.setting.x` |
| versionCode / nom | 3833 / `…beta-F1` | 3795 / 8.1.1158 | 3624 / 8.1.987 |
| Signataire (SHA-256) | `b05da421…543e` (clé de test) | `b2692f5a…31e9` | `b2692f5a…31e9` |
| sharedUserId / persistent / coreApp | aucun (appli utilisateur) | `android.uid.system`, persistent, coreApp | idem (même clé) |

**PROUVÉ** : F1 est une **application différente** pour le système (autre paquet, autre signature, pas d'uid système). Elle ne peut pas mettre à jour l'officiel ni être mise à jour par lui ; elle coexiste. Le nouvel officiel a le **même paquet et le même signataire** que l'officiel installé : c'est une mise à jour normale de l'application système (versionCode supérieur) ; je n'ai rien testé et ne conseille pas d'installer sans retour arrière.
Conséquence : F1 n'a pas les droits système de l'officiel (uid système, permissions de signature) ; ses privilèges viennent de l'auto-attribution de l'auteur (`AutoPrivilegeController`, `HiddenApiBypass`).

### Dépendances au firmware
- **Permissions demandées par le nouvel officiel et absentes de F1** : `BROADCAST_CLOSE_SYSTEM_DIALOGS`, `BROADCAST_STICKY`, `MEDIA_CONTENT_CONTROL`, `com.jmgo.permission.CONTROL_PEER_DISPLAY`, `com.jmgo.permission.PROJECTION_SYNC`. Les deux permissions `com.jmgo.*` sont **introuvables** dans les manifestes du firmware 1.1.31.25 (recherche faite dans les APK système_ext et le répertoire de permissions) : définies par le **nouveau** firmware, DÉDUIT. Côté F1 seulement : `FOREGROUND_SERVICE_DATA_SYNC`, `REQUEST_INSTALL_PACKAGES` (ajouts de l'auteur).
- **Composants** : seulement dans le nouvel officiel : `a2dpsink.A2dpPlayService`, `a2dpsink.JmGOA2dpSinkService`, `a2dpsink.JmGOA2dpSinkReceiver`, `ktcp.launcher.open.client.OpenClientService`, `AiLocationAgreementActivity`. Seulement dans F1 : `LaserIdleListenerService`, `SettingsButtonAccessibilityService`, `VideoDimmerService`, `WirelessAdb5558Service`, `QuickActionTrampoline`, deux récepteurs de redémarrage, `FileProvider`.
- **API système** : la bibliothèque `com.jmgo.systemlibrary` (142 classes) est **identique** entre ancien et nouvel officiel, et le nouvel officiel n'appelle **aucune nouvelle méthode** de cette bibliothèque (PROUVÉ). Toutes les nouveautés passent par les mêmes appels `ApiDlpManager.get/set(index)` avec de **nouveaux index**. Tous les index utilisés par l'ancien officiel sont encore utilisés (additif, DÉDUIT, recherche par motif).
- **Ce qui peut rendre F1 incompatible avec le nouveau firmware** (hypothèses, non testées) : (1) renumérotation d'index existants par JMGO (non observée dans l'APK, mais le firmware est inconnu) ; (2) nouvelles propriétés/jetons conditionnant l'affichage ; (3) restrictions SELinux/permissions pour une appli non système ; (4) F1 ne reçoit pas les diffusions protégées ajoutées.

## 2. Inventaire des paramètres

Légende : P = PROUVÉ (source retrouvée), D = DÉDUIT, A = AMBIGU. Le firmware installé 1.1.31.25 ne définit **aucune** des propriétés `support_*` citées (recherche par motif dans les fichiers de configuration, P pour « non trouvé », A pour « donc masqué »).

### 2.1 Présents seulement dans le nouvel officiel (ajouts JMGO probables)
| Paramètre | Éléments d'appui | Backend / condition | Niveau |
|---|---|---|---|
| Ouverture dynamique de l'iris | `dynamic_aperture_title`, `ApertureAdjustmentCfg`, `ApertureAdjustBean.get/setDAper` | index DLP **0x214** (absent du service 1.1.31.25), `vendor.jmgo.support_dynamic_aperture`, `vendor.jmgo.aperture_count` | P (code), D (effet) |
| Atténuation globale Dolby (global dimming) | `dolby_global_dimming*`, `PictureModeBean.get/setGlobalDimming`, `GlobalDimmingMutex` | index **0x381** (absent), `support_global_dimming` | P / D |
| Gain d'écran Dolby Vision, mode Dolby Vision Gaming, luminosité « Dolby Vision » | `dolby_screen_gain*`, `ScreenGainCfg` (idx 0x3a), `dolby_vision_mode_game`, `picture_brightness_dolby` | index utilisés non trouvés comme neufs (0x3a est un petit index, A) | A |
| HDR : mappage dynamique, gain d'écran, taille d'écran, tone mapping | `HdrDynamicMapCfg`, `HdrScreenGainCfg`, `HdrScreenSizeCfg` (0x3c), `HdrToneMapCfg` | actifs si HDR mapping = Dynamic (chaînes) | D |
| Contraste auto (`contrast_auto`) | `LightBean.get/setContras`, `ContrasAutoMutex`, chaîne d'exclusion avec « AI dynamic black » | index **0x3b1** (absent), `support_contrast_auto` | P / D |
| MEMC « Extreme Speed » | `extrme_speed_memc`, `NoiseBean.get/setSpeedMEMC`, toast : passage en 1080p | index **0x3b3** (absent) | P / D |
| Anti-moiré/arc-en-ciel 120 Hz | `AntiRainbowMoire120HzCfg`, `anti_rainbow_moire_*` | `vendor.jmgo.antirainbow_use_third_page` | D |
| Température de couleur CCT + Duv | `DuvAdjustCfg`, `ColorTemperatureAdjust`, `DuvView2`, `AWB_CCT_DUV_CONFIG`, jeton `jmgo.option.colortemperture` | valeurs internes (non des index DLP simples) | D |
| Positionnement IA automatique | `AiLocation*`, `location_auto_trigger`, accord de confidentialité, `auto_smart_positioning` | index **0x3b0** (absent du fichier du service), `support_auto_location_fusion`, jeton `jmgo.option.location` | P / D |
| Mode portrait | `PortraitData.get/setAllowGoPortrait`, `PortraitModeDialog`, `PortraitGridView` | index **0x430** (absent), `vendor.jmgo.portrait.support`, `user_rotation`, jeton `jmgo.option.portrait` | P / D |
| Empilement d'images (overlap) + mode d'image « Bright & Colorful » | `ImageOverlay*`, `picture_mode_standardoverlap`, `jmgo_disable_overlap`, `jmgo_projection_sync*`, jeton `jmgo.option.projectonmode` | synchro de projection, permissions `com.jmgo.permission.*` | D |
| Signal : HDMI 4K@120 Hz et affichage Fps | `signal_hdmi*_4k_120hz`, `signal_fps`, `jmgo_vrr_fps_display` | `jmgo.hdmi.support.4k120hz`, jeton `jmgo.option.signal` | D |
| Zoom sans perte | `ZoomCfg24`, `zoom`, `toast_shift_axis_zoom` | écran de keystone/zoom | D |
| Son amélioré / DTS Virtual:X | `enhanced_sound*` | chaînes seulement référencées par R (utilisation réelle non trouvée) | A |
| A2DP « Bluetooth sink » | `JmGOA2dpSinkService`, `tip1_*`, `jmgo.bt.a2dpsink.entrytime` (index 0x106 déjà présent dans le service) | `persist.jmgo.a2dp.debug` | D |
| Divers : `vendor.jmgo.show_mcu_version`, `vendor.jmgo.hdmi_show_share`, `lensAuto.json` (animation Lottie) | | | A |

### 2.2 Présents des deux côtés mais modifiés
| Élément | Changement | Niveau |
|---|---|---|
| Texte « aperture_adjustment_disabled » | « Blanc/performance : pas de réglage » → « Mode actuel : réglage de l'iris non pris en charge » | P (texte) |
| `color_white_balance_gain` | « Gain » → « Valeur de gris » | P (texte) |
| Messages jeu et 3D (`toast_game_*`, `toast_in_*_three_dimension*`) | « mode performance » supprimé de la formule : 3D et mode d'image liés | P (texte), D (logique) |
| Écrans Vidéo/Lumière/Signal/Général/Projection (`module/*`, 912 classes) | refonte : lambdas renumérotées, conditions d'affichage, nouvelles entrées | A (non lu en détail) |
| ThreeDData, ThreeDimensionNewCfg (3D) | modifiés par JMGO **et** par moi (Frame Packing) | P : conflit réel |
| Plages / valeurs par défaut | aucun changement de plage trouvé dans `arrays.xml`, `integers.xml`, `bools.xml` (inchangés) ; défauts internes non comparés | D |
| Clés de ressource | `public.xml` : identifiants renumérotés (la fusion de ressources impose de recalculer les ID) | P |

### 2.3 Présents seulement dans F1
| Élément | Origine | Niveau |
|---|---|---|
| Tout `com.jmgo.setting.recovery` (614 classes), zxing (291), `io.github.jmgotemp` (JMGO Temp), `permissions`, `HiddenApiBypass`, `CloneNavigationState` | auteur Settings+ | P (absents de l'ancien officiel) |
| Quatre bibliothèques natives `libjmgo_*` (airmouse, aivs, dialogue, gmh) | auteur | P |
| Assets `quick_actions/*`, `support_qr.png` (ce dernier : retiré par moi) | auteur | P |
| Frame Packing visible, Color Range visible (classes `ColorRange*` identiques dans l'officiel, inchangées par JMGO), traduction anglaise, crédits | moi | P |
Aucun paramètre n'a été prouvé « supprimé par JMGO ».

## 3. Séparation en trois tableaux

### 3.1 Mes modifications (à préserver) — beta → F1 : 127 fichiers (84 modifiés, 42 supprimés, 1 ajouté)
| Modification | Fichiers (ordre de grandeur) | Source retrouvée |
|---|---|---|
| Traduction anglaise (ressources + constantes smali) | ressources `values*`, ~40 classes `module/*`, `data/*`, `event/*` | P (patch 10-A, git `c3098f06`/`f1aa3c57`) |
| Frame Packing 3D visible | `ThreeDData`, `ThreeDimensionNewCfg`, menu | P (patch 20-C) |
| Clavier météo (touches Clear/Space/Find) | `WeatherCityKeyboard` | P (30-D) |
| Color Range visible | `ColorRange*`, `SignalAdvCfg` | P (40-E) |
| Retrait clavier russe IME (35 fichiers), onglet donation, ligne Crédits | `recovery/SettingsPlusKeyboard*`, `Support*`, `NavOrderBridge`, `LifecycleDialog` | P (50-F1) |
| Widgets du tableau de bord | audités, **non modifiés** | P |
| JMGO Temp | **code de l'auteur**, inchangé dans F1 (mes essais 30 s sont dans G1, pas dans F1) | P |
Les 42 « supprimées » sont le clavier/donation ; le « ajouté » est la ligne de crédits.

### 3.2 Fonctions ajoutées par l'auteur de Settings+ (ancien → beta) : 941 classes ajoutées + 171 modifiées
- Ajoutées : `recovery` 614 (JMGO Temp, tableau de bord personnalisable, actions rapides, contrôles laser, luminosité étendue, ADB sans fil 5558, bascule bouton Réglages…), zxing 291, `permissions` 16, `io.github.jmgotemp` 5, `HiddenApiBypass`, classes `systemlibrary` (tv 4, net 1, projector 1, storage 1).
- Modifiées (171, toutes substantielles) : `App`, `GeneralPage`, `SystemPage`, `VideoPage`, `DashboardDialog`/`Service`, `LifecycleDialog`, `SettingService`, beans `data/*` (PictureModeBean, ColorBean, BrightnessBean, LowLatencyBean…), pages Bluetooth/Wi-Fi/Langue/Heure, **et certaines classes de `systemlibrary` (ApiDlpManager, ApiPictureManager, ApiSoundManager, ApiTVManager…)**, des bibliothèques (androidx, bugly, lottie, glide) : l'auteur a reconstruit/modifié au-delà de l'interface. Rôle précis de chaque modification : non établi (A).
- Ressources : 134 modifiées, 33 ajoutées (layouts, drawables, `values-ru`, 3 XML).

### 3.3 Changements JMGO seuls (ancien → nouvel officiel)
- Ajouts : section 2.1 ; 315 classes dont 108 de premier niveau ; 104 ressources (36 layouts, 30 drawables, 8 raw), `lensAuto.json`.
- Modifications : 1 352 classes, 40 ressources.
- Suppressions : 32 classes internes (lambdas) ; aucune ressource.

**Conflits à fusionner** (P : classes modifiées par plusieurs parties) :
- JMGO ∩ auteur : 89 (dont `App`, `GeneralPage`, `VideoPage`, `SettingBroadcast`, `DashboardDialog`, `LightBean`, `PictureModeBean`, `BrightnessBean`, `ColorBean`, `NoiseBean`, `SystemUtil`, pages Bluetooth/Wi-Fi/Système, `CommonDialog`, `LifecycleDialog`, `ProjectionPage24`).
- JMGO ∩ moi : 18 (`App`, `LifecycleDialog`, `GeneralPage`, `ThreeDData`, `ThreeDimensionNewCfg`, `SignalPage`, `SignalAdvCfg`, `LowLatencyModeCfg25`, `StreamingLowLatencyModeCfg`, `ShortcutsCfg`, `CommonDialog`, `VideoFloatingWindow`, `Align*`, `BTMusicAutoPlaySettingsKt`, `Entrance`).
- Auteur ∩ moi : 8.
- Ressources : `values/strings.xml`, `colors`, `dimens`, `ids`, `public.xml`, `values-zh-rCN/strings.xml`, `layout/colorful_auto_temp_guide.xml` modifiés par JMGO et l'auteur.

## 4. À part : température, ventilateur, luminosité, iris, laser, DLP, HDR (liste seulement, rien à ajouter)
- **Iris** : ouverture dynamique (index 0x214, `support_dynamic_aperture`, `aperture_count`) ; textes « réglage non pris en charge dans ce mode » modifiés ; liens avec modes d'image « standardoverlap » (iris non réglable).
- **Luminosité / DLP** : « Contraste auto » (0x3b1) en exclusion mutuelle avec AI Dynamic Black ; « Adjusting brightness is not available in this image mode » ; `LightCfg70`, `LightBean` modifiés.
- **HDR / Dolby** : mappage dynamique, gain/taille d'écran, global dimming (0x381), Dolby Vision Gaming, Dolby DV luminosité.
- **Couleur** : CCT/Duv, auto-adaptation à la couleur du mur (`video_color_temp_auto`).
- **Signal** : HDMI 4K@120 Hz, affichage VRR/Fps.
- **Température / ventilateur / laser** : aucun nouvel index ni écran trouvé ; `show_mcu_version` seulement (affichage de version MCU, A). Je n'ai trouvé aucune écriture thermique ajoutée par JMGO dans ce qui est listé.

## 5. Nouveaux modules (rôle probable, DÉDUIT des noms et chaînes, rien à porter)
- **`com.ktcp.launcher.open` (70 classes) + `third/tencent/*Impl`** : client « open SDK » d'un lanceur Tencent (ktcp) : expose réglages, batterie, signal et page de réglages à ce lanceur, activé par `persist.vendor.support_ktcp_os`. Inutile pour F1 sans ce lanceur.
- **`a2dpsink`** (26 classes) : le projecteur reçoit l'audio d'un téléphone (A2DP sink), service de lecture, alarmes Bluetooth, délai d'entrée.
- **`projectionsync` + `ImageOverlay*`** : synchronisation d'affichage entre deux projecteurs (empilement/superposition, permission `CONTROL_PEER_DISPLAY`).
- **Widgets** (`PortraitGridView`, `PortraitModeLayout`, `DuvView2`, `EysTipsDialog`, `FullScreenAgreementDialog`, `CommonDialog2`) : interface du mode portrait, de la courbe Duv, des boîtes de dialogue d'accord.

## 6. Recommandation argumentée

- **(c) Rester sur F1 en l'état — recommandé maintenant.** Les nouveautés dépendent d'index DLP et de propriétés que votre firmware 1.1.31.25 ne définit pas ; les porter dans F1 produirait des menus masqués ou non fonctionnels, et ne pourrait pas être vérifié avant la mise à jour du firmware. Aucune différence n'est un correctif de sécurité prouvé.
- **(a) Porter les changements JMGO dans F1 — à reprendre après installation du nouveau firmware**, en version ciblée : d'abord les textes modifiés (tableau 2.2) et les fonctions utiles dont les index existent sur le nouveau firmware, ensuite les écrans. Coût élevé : 89+18 classes à fusionner à la main, `public.xml` à recalculer, ressources à traduire (56 nouvelles chaînes). Risque modéré, contrôlable par patch distinct.
- **(b) Utiliser l'officiel directement et le retoucher — déconseillé.** L'officiel est système (uid système, mises à jour avec la clé plate-forme, que je ne possède pas : une version retouchée ne pourrait pas être signée avec la même identité), et les fonctions de l'auteur (JMGO Temp, quick actions, Frame Packing, Color Range visible) seraient à recréer. La mise à jour de l'officiel lui-même par JMGO est la voie propre pour obtenir ses nouveautés.

Prochaines vérifications utiles, sur votre appareil et en lecture seule, si vous souhaitez le portage : version du firmware et des propriétés `vendor.jmgo.support_*` après mise à jour (`adb shell getprop | grep jmgo`), liste des paquets système (`adb shell pm list packages -f | grep jmgo`).

## 7. Limites de fiabilité
- Comparaisons sur smali décodé par la même version d'apktool ; des différences peuvent venir de la recompilation JMGO (lambdas renumérotées), pas d'un changement fonctionnel : la mention « 1 352 modifiées » n'est pas « 1 352 fonctionnalités ».
- Les index DLP ont été extraits par motif (constante précédant `ApiDlpManager.get/set`) ; la liste des 5 nouveaux index est donc un minimum, et l'absence dans le service du firmware est vérifiée par présence de la constante dans `JmGODlpManagerService`, pas par exécution.
- Aucune fonction n'a été exécutée ni testée.
