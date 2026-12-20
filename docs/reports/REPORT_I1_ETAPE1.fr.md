# I1 — étape 1 : inventaire sur le NOUVEAU firmware (aucune modification)

## Firmware
- Archive : `/workspace/new-firmware/fb3995fd…zip` (SHA-256 `fda22072…7365`), non modifiée. Extraite dans `/workspace/firmware_new/` (outer/, ota/, img/, rootfs/, smali/, lists/ ; outils copiés et adaptés, l'ancien `/workspace/firmware` est intact).
- **Version : `ro.build.version.incremental=1.1.52.6`**, `ro.build.display.id=KD11CN_an64_cd-userdebug 14 UQ1A.240105.004.A1 1.1.52.6 dev-keys`, patch de sécurité 2026-06-05, build du 2026-11-20. Ancien : 1.1.31.25, patch 2026-04-05. Même appareil, Android 14.
- L'application Settings du nouveau firmware (`/system_ext/app/JmGOSetting_OS8.0`) est **identique octet pour octet** à l'APK fourni (SHA-256 `47ccbf02…`, 8.1.1158). Le middleware a été renommé `hippo_KD11CN_KD21CN_K983CN.apk` (ancien : `hippo_KD11CN_1.1.31.24`). Nouveau paquet système : `JmGOProjectionSync` (`com.jmgo.projectionsync` 1.1.06, uid système, priv-app).

## Différences de configuration (propriétés `jmgo`, système+vendor+product+odm)
Ajoutées : `jmgo.option.colortemperture=cool,nature,warm,user,advanced`, `jmgo.option.brightness` +`sp`, `vendor.jmgo.aperture_count=2`, `vendor.jmgo.support_contrast_auto=true`, `vendor.jmgo.support_auto_location_fusion=true`, `persist.vendor.jmgo.auto_projection_fusion=1`, `vendor.jmgo.projection_sync.enabled=true`, `vendor.jmgo.support_allm_menu=true`, **`vendor.jmgo.support_dynamic_aperture=false`**. Supprimées : `jmgo.option.3dpage` (le défaut du code, identique dans F1 et l'officiel, s'applique : `leftright,topbottom,blue,guide`), `miIot` dans `jmgo.guide.step`. **Non définies** (valeur par défaut du code = faux/masqué) : `support_global_dimming`, `portrait.support`, `antirainbow_use_third_page`, `jmgo.hdmi.support.4k120hz`, `hdmi_show_share`, `persist.vendor.support_ktcp_os`, jetons `option.signal/location/portrait/projectonmode`. Ce sont les valeurs des fichiers de build ; une valeur `persist.*` éventuelle sur l'appareil reste à lire.

## Index DLP du service du nouveau firmware (`JmGODlpManagerService`, cases get/set)
Ajoutés par rapport à 1.1.31.25 : `0x214` (→ `DynamicAperturePolicy` : iris), `0x215` set (→ `setDlpPattern`, non utilisé par l'application), `0x3b0` (→ `MoveDetectorPolicy` : détection de déplacement), `0x3b1` et `0x3b2` set (→ `AutoAdjustContrastPolicy`), `0x3b3` (→ `JmGOTvSettingService.get/setHighRefreshMemc`). **Absents** : `0x381` (global dimming) et `0x430` (portrait) : un index inconnu renvoie -1 (aucune action). TV : chaînes `0x564` (paramètre écran HDR gain/taille) et `0x585` (Duv personnalisé) gérées par `JmGOTvSettingService`, nouvelles aussi.

## Tableau
Légende : PROUVÉ (lu dans le code des deux côtés) / ABSENT / NON ÉTABLI. « Arrêt » = fonction touchant iris, luminosité, moteur ou nécessitant une validation de votre part.

| Fonction | Chemin (UI → clé/index → service → backend) | Dans le nouveau firmware | Portable dans F1 | Risque | Décision proposée |
|---|---|---|---|---|---|
| Iris dynamique | `ApertureAdjustBean` 0x214 → `DynamicAperturePolicy` → `setApertureGear`/`MotorDevice` | index PROUVÉ, mais **`support_dynamic_aperture=false`** : désactivée sur KD11CN | techniquement oui | **iris/moteur** | **Ne pas porter** (arrêt) |
| Global dimming Dolby | `PictureModeBean` 0x381 | **ABSENT** (index et propriété) | non utile | luminosité | Ne pas porter ; rien à retirer en F1 (n'existe pas) |
| Gain/taille d'écran HDR | `BrightnessBean` → `ApiPictureManager.setString(0x564, …)` → `JmGOTvSettingService.setString` | index TV PROUVÉ (nouveau) ; effet natif NON ÉTABLI ; condition d'affichage (mappage HDR dynamique) à lire | oui (API déjà dans F1) | réglage d'image HDR ; lien avec luminosité matérielle **non établi** | **Candidat** : à valider par vous |
| Mappage HDR dynamique, libellés | `setHdrTmoLevel` existant, `vendor.jmgo.support.dynamic.tmo=true` | PROUVÉ (inchangé) | oui (textes/UI) | faible | Porter les textes |
| Contraste auto | `LightBean` 0x3b1/0x3b2 → `AutoAdjustContrastPolicy` | index PROUVÉ, `support_contrast_auto=true` ; la politique appelle `setBrightnessCompEnable`, `setDarkPart`, `setLowLevelSaturation`, `notifyAutoBrightnessRemote` | oui | **touche la luminosité** (compensation de luminosité) | **Arrêt** : à décider par vous |
| MEMC « Extreme Speed » | `NoiseBean` 0x3b3 → `setHighRefreshMemc` (TV) ; bascule en 1080p | index PROUVÉ ; condition d'affichage non lue (NON ÉTABLI) | oui | résolution/MEMC ; ni iris ni luminosité | Candidat |
| CCT / Duv (réglages avancés) | `DuvAdjustCfg`, jeton `advanced` → `ApiPictureManager.setString(0x585)` → `AwbCctDuvController` (valeurs stockées dans `Settings.System`) | jeton + 0x585 PROUVÉS (nouveaux) ; effet natif sur le blanc NON ÉTABLI | oui | balance des blancs ; pas de luminosité/iris prouvé | Candidat |
| Positionnement IA auto | `AiLocationBean` 0x3b0 → `MoveDetectorPolicy` (diffusion d'un ajustement) ; `support_auto_location_fusion=true`, `auto_projection_fusion=1` | index PROUVÉ ; effets moteurs : NON ÉTABLI | oui (interrupteur) | peut déclencher un ajustement de projection (**moteur**) | **Arrêt** : à décider par vous |
| Mode portrait | `PortraitData` 0x430 | **ABSENT** | non utile | — | Ne pas porter |
| Empilement d'images / synchro | `ImageOverlay*`, service `jmgo_projection_sync` (`JmGOProjectionSync`) | service PROUVÉ (nouveau, uid système) ; permissions `PROJECTION_SYNC`, `CONTROL_PEER_DISPLAY`, `PROJECTION_POWER_MENU` de niveau **signature/privilégié** | **non** (F1 ne peut pas les obtenir) | — | Ne pas porter |
| HDMI 4K@120 Hz | `jmgo.hdmi.support.4k120hz` | propriété **non définie** | — | — | Ne pas porter |
| Anti-moiré 120 Hz | `vendor.jmgo.antirainbow_use_third_page` | **non définie** | — | — | Ne pas porter |
| Zoom sans perte | `ZoomCfg24` (classe déjà présente) | libellé modifié seulement | oui (texte) | — | Porter le texte |
| A2DP sink | `JmGOA2dpSinkService` (Settings, uid système), index 0x106 déjà présent | props `a2dp.sink` identiques à l'ancien firmware ; besoin de droits système NON ÉTABLI pour F1 | probablement non | — | Ne pas porter (à valider) |
| Son amélioré / DTS Virtual:X | chaînes seules | NON ÉTABLI | — | — | Rien |
| Pont Tencent (ktcp) | `persist.vendor.support_ktcp_os` | non définie | — | — | Ne pas porter |
| `jmgo.option.brightness` + `sp` ; `support_allm_menu` | rôle dans l'application : NON ÉTABLI | présents (firmware) | — | luminosité (option « brightness ») | Pas d'action tant que non établi |

## Ce qu'il me manque / à lire avant le portage
1. Conditions d'affichage exactes de chaque entrée candidate (HDR écran, MEMC Extreme Speed, CCT/Duv) : lecture par fonction dans les classes officielles.
2. Effet natif de `0x564`/`0x585` : hors de mon périmètre statique (démon TV), NON ÉTABLI.
3. Propriétés **réelles** de votre appareil (`persist.*` peuvent surcharger) : `adb shell getprop | grep -E "jmgo.*(support|option)"`, lecture seule, par vos soins.
4. Température DMD (étape 2) : `getDmdTemperature` est identique entre les deux firmwares (fonction `[4]`) ; elle est aussi appelée par `TemperaturePolicy` (à analyser : usage de protection ou non) ; le calcul « modifié par JMGO » est à retrouver côté application.
5. Les arrêts ci-dessus (contraste auto, positionnement IA, iris dynamique) demandent votre décision.
