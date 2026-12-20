# Analyse du firmware JMGO KD11CN — rapport intermédiaire (HLG, iris dynamique)

> **Mise à jour :** formulations trop affirmatives corrigées ; analyse native et complément au **§8** (à lire en priorité en cas de divergence).

Analyse **hors ligne et statique** : aucun binaire du firmware exécuté, aucun montage, aucun flash, aucun accès à l'appareil. Aucune APK n'a été modifiée pour cette analyse. Variante E : construite, **non testée** ; D : validée sur appareil.

## 1. Identité du firmware et compatibilité
- Archive `d4af8dca9b814e10954c54e698a25266.zip` (SHA-256 `d9dc89d0a726efe6b0aa2cbe2c0927d1eef41c724325ddd4627544f89ff56ca8`) = `update_config.json` + `update_jmgo.zip`. Contenu : OTA **A/B complète** (`ota-type=AB`, aucune opération `SOURCE_*`/diff, pas de `pre-build` : ce n'est pas une OTA différentielle).
- `post-build=JMGO/KD11CN_an64_cd/KD11CN:14/UQ1A.240105.004.A1/1.1.31.25:userdebug/dev-keys` ; `pre-device=KD11CN` ; Android 14, patch 2026-04-05 ; plate-forme MediaTek (ro.jmgo.platform=mt9681), DLP `dlpc8445`.
- Compatibilité : modèle **KD11CN = celui attendu par Settings+**. Version : cette OTA est **1.1.31.25**, alors que `PortabilityHardwareGate` de Settings+ cite 1.1.31.12 et que l'APK hippo embarqué porte « 1.1.31.24 ». **La version installée sur votre projecteur est inconnue** : tout ce qui suit décrit ce firmware ; à confirmer sur votre appareil.
- PDF 4PDA : non lus (inutiles) ; les noms cités (`ApertureWithDynamicByDlpLinkageProfile`, `DynamicBlackByDlpLinkageProfile`, `DISPLAY_APERTURE_GEAR_CONFIG`, `DYNAMIC_BLACK_CONFIG`) ont été vérifiés directement dans le firmware (§4).

## 2. Validation de l'extraction (rien d'extrapolé)
- `payload.bin` : SHA-256 = valeur officielle de `payload_properties.txt` (FILE_HASH) ; `unzip -t` de l'archive interne OK.
- 8 images extraites (system, system_ext, product, vendor, tvconfig, tvservice, 3rd_a, factory_a) : **taille et SHA-256 identiques à ceux du manifeste** pour chacune (`lists/verify_images.log`). Les extractions de partitions sont donc complètes et exactes.
- Partitions non extraites (hors besoin) : boot, bootdata, dtbo, linux_rootfs_a, mboot, optee, owl, satf, vbmeta*. Je ne tire aucune conclusion à leur sujet.
- Lecteur EROFS maison : validé par CRC ZIP sur les APK/JAR extraits (framework.jar, services.jar, TvServices, hippo, SystemApi, middleware.jar : 0 erreur), tailles = tailles d'inode, ELF magic OK ; `vendor` extrait en entier : 1 665 fichiers, 0 erreur. Limite : EROFS n'a pas de CRC par fichier ; pour les fichiers non-ZIP la preuve est l'identité de l'image + la taille.
- Interprétation en smali (baksmali 2.5.2) des services : middleware.jar, hippo, SystemApi, TvServices. Aucun désassembleur ARM : les bibliothèques natives n'ont été lues que par leurs chaînes/symboles (§3.4, limite).

## 3. HLG

### 3.1 Niveaux établis (distingués)
| Niveau | Constat | Preuve |
|---|---|---|
| 1. Déclaration de capacité | Oui côté plate-forme : couleur-format HLG, 20 modes d'image HLG (`HLG_PIC_MODE1..20`), niveaux de tone-mapping `[hlg_level]`, clés `…_HLG` dans les tables PQ. | `tvconfig/bsp/common/HDR/HDR.ini` ; `PQ_general/{Color,ColorRemapping,OsdMapping,PictureMode}.ini` ; `TvServices` : `EnumVideoColorFormat.E_MTK_FAPI_VIDEO_COLOR_FORMAT_HLG`, `EnumVideoPictureMode.HLG_1..20`, `APP_CFG_PIC_MODE_HLG_STORE` |
| 2. Annonce EDID | **Oui dans les sections HDMI_EDID_1 et _2** (EOTF bit HLG = 1 dans le bloc HDR static metadata). **Non dans les sections HDMI_EDID_3 et _4** (fichiers Dolby Vision `JMGO_EDID*_DV_3D` : ST2084 seulement, EOTF 0x7). Configuration candidate : `edid_cfg_dolbyvision.ini` (référencée par `dataIndex_{1..4}.ini`) ; choix actif : voir §8. Quelle EDID sert à quel port physique : non établi. | `bsp/board/BD_KD11CN_H2P3_S/edid_cfg_dolbyvision.ini`, `bsp/common/EDID_BIN/*.bin` (analyse EOTF) |
| 3. Détection du signal | Oui : type vidéo HLG (`VIDEOINFO_HDR_TYPE_HLG = 2`) remonté par le framework MediaTek ; toast « HDR/HLG » dans `DolbyVisionService` ; module noyau d'analyse HDR (`kdrv_hdr_dataparser.ko`). | `TvServices` : `MtkTvAVModeBase`, `MtkTvVideoInfoBase`, `DolbyVisionService.showHDROrHLGToast` |
| 4. Traitement automatique | Oui, par la pile PQ MediaTek selon le format détecté. Le fichier par défaut contient `[PictureModeForHlgModeEnable] Enable=0` ; **sa portée exacte est précisée au §8** (ce n'est pas démontré comme désactivant le traitement HLG) (aussi dans `sa/ConfigDefaultValue.ini`). | `tvconfig/platform/data/misc/ConfigDefaultValue.ini` |
| 5. Sélection/forçage manuel | **Aucun contrôle HLG-spécifique trouvé dans les chemins analysés (absence de preuve, pas preuve d'absence).** Le seul réglage HDR exposé est global : `set(0x11)` = niveau HDR (0 off, 1 auto, 2 low, 3 medium, 4 high), lecture `0x3f9` ; ce firmware n'affiche que `jmgo.mode.hdr=close,auto`. Un niveau de tone-mapping existe (`0x502`/`0x35`). Le framework MediaTek expose des constantes de détection (`VIDEOINFO_HDR_TYPE_*`) **sans setter** de type HDR. | `system build.prop` (`jmgo.mode.hdr`) ; `hippo` `ConstValDef$TvSet.ID_HDRMODE`, `JmGOPictureManager.setHdrMode` ; `TvServices` (aucun `setHdrType`/force) |

### 3.2 Chemin réellement suivi (de Settings au pilote)
Settings(+) `HdrBean.setHdr` → `OemSoundBinderClient.setTvValue(0x11, niveau)` → service binder `jmgomiddle-01` / `IJmGOTvSettingService.set(III)` (`JmGOTvSettingService`, hippo) → pour les IDs non traités localement (dont 0x11 et 0x18) : `mIJmGOTvSettingLowLevel.set(III)` = `JmGOTvSettingNative` → JNI `libtv_setting_api(_impl).so` → API MediaTek (`a_mtktvapi_config_set_value`, clés `g_video__vid_hdr`, `g_video__vid_tmo_level`, `g_video__picture_mode`, `g_fusion_picture__hdmi_rgb_range`…).
- **Hypothèse non démontrée** : l'association « ID 0x11 → clé `g_video__vid_hdr` » est inférée par les noms de clés présents dans la bibliothèque ; je n'ai pas désassemblé la table native (pas d'outil ARM) et je n'ai exécuté aucun binaire.
- Les valeurs HDR du MediaTek (`ACFG_VID_HDR_OFF/ON`) ne contiennent aucune valeur « HLG ».

### 3.3 Conclusion HLG
- **Aucune commande manuelle HLG avec chemin fonctionnel prouvé dans les chemins analysés** : HLG est géré automatiquement (détection + PQ) sur ce firmware, et l'option dédiée « modes d'image HLG » est **désactivée par configuration** (`Enable=0`). Les 20 `PICTUREMODE_HLG_*` sont des *emplacements de stockage de réglages* par format, pas une commande de forçage.
- Rien n'est donc exposable « dans Settings seul » comme mode HLG : **pas de variante APK produite**. Exposer ou activer les modes HLG exigerait de modifier `ConfigDefaultValue.ini` (partition `tvconfig`, signée/flashée) : **hors périmètre** (flash).
- Point à vérifier (non prédictif) : certaines sections EDID de la configuration candidate n'annoncent pas HLG ; la correspondance sections ↔ entrées HDMI et ce que votre source transmet réellement ne sont **pas établis** (§8). Ne pas modifier l'EDID.
- Seule piste « Settings seul » réelle mais **non HLG** : afficher les niveaux HDR Low/Medium/High aujourd'hui masqués par `jmgo.mode.hdr=close,auto` (valeurs 2/3/4 gérées côté firmware ; effet réel sur HLG inconnu). Non demandé, non fait.
- Tests matériels nécessaires pour aller plus loin : relever sur l'appareil la propriété `jmgo.mode.hdr`, l'EDID effective par port, et le comportement d'un signal HLG réel (par vos propres moyens).

## 4. Iris dynamique — faisabilité

### 4.1 Ce qui existe réellement dans ce firmware (KD11CN)
Source : `hippo_KD11CN_1.1.31.24.apk` (service système `com.jmgo.middleware`), `assets/KD11CN/hippo_configs.xml`, `system/build.prop`.
1. **Iris mécanique à engrenages discrets, pilotée manuellement.** Moteur de diaphragme ID 2 (`DISPLAY_BRIGHTNESS_APERTURE_ID=2`), 6 positions `DISPLAY_APERTURE_GEAR_CONFIG` : f/2,0→0 ; f/3→8 ; f/4→16 ; f/5→24 ; f/6→32 ; f/7→36. Commande : `BaseDisplayPolicy.setApertureGear(float)` (refuse toute valeur hors table), appelée par le service DLP (ID `0x213`, liste `0x212`) et par les règles de liaison. Aucune boucle automatique ne pilote ce moteur à partir du contenu.
2. **Table luminosité-mode → position** : `BRIGHTNESS_MODE_APERTURE_POSITION` (modes 15, 16, 22, 23 → position 0) = positions *fixées lors d'un changement de mode*, non dynamiques.
3. **« Dynamic Black » = fonction du contrôleur DLP**, pas un iris. `DynamicBlackByDlpPolicy.setEnabled` envoie `SharkClient$DisplayClient.setFunctionParam([3, on/off])` au démon/pilote DLP, mémorise `Settings.System.dynamic_black_enabled`, et prévient `BlackCurrentPolicy`. Les méthodes d'histogramme/OSD de cette classe sont des constantes (algorithme **dans le DLP**). Réglage par défaut : `DYNAMIC_BLACK_CONFIG = 18, 50, 0, 100, 0` = [APL bas, APL haut, ratio bas, ratio haut, **défaut = désactivé**]. La variante hôte `DynamicBlackPolicy` (thread APL → ratio de luminosité) n'est **pas** celle chargée (`CONFIG_DYNAMIC_LOAD_POLICIES` charge `…DynamicBlackByDlpPolicy` et `BlackCurrentWithAperturePolicy`).
4. **Modulation de la source lumineuse** : `BlackCurrentWithAperturePolicy` / `BLACK_CURRENT_WITH_APERTURE_CONFIG` réduit le courant de la source (R,G,B,C par valeur d'ouverture) en scènes sombres ; **catégorie courant laser : descriptif seul**.
5. **Contraste/tone-mapping logiciel** : `ID_DYNAMIC_CONTRAST 0x31`, `DARK_ENHANCEMENT`, `vid_local_contrast` (pile PQ MediaTek) : distincts de l'iris.
6. **Profils de liaison** : `ApertureWithDynamicByDlpLinkageProfile` n'implémente **aucun algorithme d'iris dynamique** ; ce sont des règles de cohérence (résolveurs `display.aperture`, `display.brightness`, `display.brightnessMode`, `display.dynamicBlack`) qui, par exemple, désactivent Dynamic Black ou plafonnent la luminosité selon l'ouverture, avec l'avertissement « Brightness can not be greater than … when aperture gear is greater than or equal to F/… ». `DynamicBlackByDlpLinkageProfile` gère l'exclusion avec l'anti-arc-en-ciel et la luminosité.
7. Dans Settings : « AI Dynamic Black » (`jmgo.option.brightness=aiBlack,…`, écrit `OemDlpBinderClient.set(0x380)`), `aperture`/`aiB2` dans `jmgo.option.video2` et `jmgo.option.dashboard` : configuration **présente dans ce firmware** (dont votre version peut différer, puisque vous constatiez l'absence de la fonction).

### 4.2 Verdict de faisabilité
- **Pas de « mode iris dynamique constructeur complet »** : l'iris est un actionneur à 6 crans manuels ; la dynamique APL existe seulement sous forme de *Dynamic Black* exécuté par le DLP (modulation de lumière/contraste), activable par un simple interrupteur et sous protections (liaisons ouverture/luminosité, courant, températures `aperture_temperatures`/`TemperaturePolicy`).
- **Exposer l'existant dans Settings seul** : possible en principe pour (a) le réglage d'ouverture manuelle et (b) l'interrupteur Dynamic Black / AI Dynamic Black, via les jetons `jmgo.option.*` déjà utilisés par Settings (même technique que Color Range) — **seulement si votre firmware/ configuration les masque** ; rien n'est à créer côté service. À décider par vous ; non fait ici.
- **Un iris dynamique piloté par APL n'existe pas** : il faudrait créer l'algorithme (mesure APL, filtrage, cadence, hystérésis, coordination avec Dynamic Black du DLP, 3D, HDR/DV, modes d'image, limites de luminosité). Étude seule, **je ne livre pas d'implémentation**.

### 4.3 Étude de faisabilité d'un iris dynamique créé (non implémenté)
- Interfaces disponibles : `setApertureGear(float)` discret ; lecture des gears ; liaisons de sécurité ; `getHistogramData/getOsdInfo` côté natif (`libjmgo_display_jni.so`) pour une mesure APL/histogramme **fournie par le DLP** (la variante hôte `DynamicBlackPolicy` montre la structure APL→ratio, mais n'est pas chargée).
- Éléments manquants/risques : mouvement moteur discret (6 positions, usure et bruit si activé en continu), absence de temps de réponse/hystérésis documentés ; couplage avec la limite luminosité (`APERTURE_BRIGHTNESS_LIMIT_CONFIG {5.99, 44}`) et le courant source (`BLACK_CURRENT_WITH_APERTURE_CONFIG`) — toute boucle doit **respecter** ces limites sans les modifier ; interaction 3D/HDR/DV non vérifiée (aucune garde explicite repérée) ; conflit possible avec Dynamic Black du DLP (déjà traité par les liaisons).
- Un algorithme ne doit **pas** s'appuyer sur une capture d'écran. Validations matérielles nécessaires avant toute tentative : plage mécanique, temps de déplacement, comportement en 3D/HDR/DV, températures, durée de vie, absence de conflit avec Dynamic Black.

## 5. Ce qui est possible dans Settings seul / ce qui exige autre chose
| Objet | Settings seul | Exige autre chose |
|---|---|---|
| HLG manuel | Non (aucune commande) | Modification config PQ (`tvconfig`, flash) ou nouvelle API système : hors périmètre |
| Niveaux HDR low/medium/high | Oui, technique des jetons (non HLG-spécifique) | — |
| Color Range | Fait dans E (propriété `jmgo.enable.colorRange=false` **confirmée** dans ce firmware) | Test matériel de E |
| Ouverture iris manuelle / Dynamic Black | Possible si masqués (jetons `aperture`, `aiB2`, `aiBlack`) ; services existants | Choix de votre part ; tests matériels |
| Iris dynamique piloté par APL | Non | Algorithme à créer + validations matérielles (étude seule) |

## 6. Confirmations obtenues dans ce firmware sur nos variantes
`jmgo.enable.colorRange=false` (E), `jmgo.option.3dpage=leftright,topbottom` sans `blue` (C), `jmgo.mode.hdr=close,auto`, `jmgo.option.video2=aperture,arm,aiB2`, `jmgo.option.general` contenant `cusapp`. Aucune de ces constatations ne prouve le comportement sur votre appareil.

## 7. Incertitudes
Version installée sur votre projecteur ; table native ID→clé MediaTek (non désassemblée) ; consommateur binaire exact des clés `PictureModeForHlgModeEnable`/`PictureModeHLG` (absent des fichiers extraits : parseur non localisé) ; port↔EDID ; implémentation du démon « shark »/DLP (hors firmware analysé) ; partitions non extraites.

Journaux et outils : `/workspace/firmware/{tools,lists}` ; fichiers extraits sous `/workspace/firmware/{img,rootfs,full,smali,hippo_assets}`.

## 8. Complément — analyse ciblée HLG (lecture seule)
Outils : `pyelftools` 0.33 et `capstone` 5.0.x (roues officielles PyPI, SHA-256 comparés aux condensés publiés par PyPI : intégrité du téléchargement, pas authentification indépendante), installés en espace utilisateur (`/workspace/firmware/pylib`). Désassemblage statique uniquement ; **aucun binaire du firmware exécuté**. Partition `linux_rootfs_a` extraite en plus (taille et SHA-256 conformes au manifeste ; 867 fichiers lus, 0 erreur).

### 8.1 Corrections de formulation
- `PictureModeForHlgModeEnable=0` ne prouve **pas** que le traitement HLG est désactivé (voir 8.2 : le consommateur est identifié et sa portée est plus étroite).
- Les sections `HDMI_EDID_1..4` ne sont **pas démontrées** correspondre à des prises physiques (8.3).
- L'absence d'annonce HLG dans certaines EDID **ne permet pas de prédire** ce que votre source envoie.
- « Aucun mode manuel trouvé » = absence de preuve dans les chemins analysés, **pas** preuve d'absence totale (support HLG possible côté firmware/pilotes non couverts).

### 8.2 Piste 1 — consommateur de `PictureModeForHlgModeEnable` (prouvé)
- Fait : la clé est lue par `libmtkapp.so` (`linux_rootfs_a/lib/`, ARM 32 bits), module `vendor/mediatek/tv/alita/tvapi/dev/app_util/config/` : la fonction d'analyse du fichier INI (`acfg_parse_ini`, trace `[ACFG_PARSE_INI_LOG]`, code vers 0x3c0648) lit `PictureModeForHlgModeEnable:Enable` (défaut interne = 3) et stocke l'octet dans une variable globale ; le journal suivant affiche `b_g_hlg_is_enabled:%d` (xref 0x3c32b4). La même fonction lit `PictureModeHLG:PictureMode[%d]` (« Get HLG picture mode default value form ini failed »).
- Fait : `_acfg_app_resume_fct` (`acfg.c`, 0x27b574) compare le type HDR détecté (valeurs 1 = HDR10, 2 = HLG, 5 = HDR10+, cohérentes avec `VIDEOINFO_HDR_TYPE_*`) ; pour le type HLG (2) il lit le **même** octet global (même index GOT 0x75a8 que l'écriture, symbole exporté `b_g_hlg_is_enabled`) et, s'il est non nul, prend la branche 0x27ba20 qui lit un enregistrement de config (id 0xd5c) ; sinon branche générique (id 0xd56). Un journal `SCC_VID_HDR_EVNT … HDR10Enable / HDR10PlusEnable / HLGEnable` accompagne l'événement.
- Interprétation (hypothèse étayée, non prouvée jusqu'au bout) : l'indicateur choisit si le HLG utilise **son propre enregistrement de mode d'image** (`IDX_VID_HLG_LAST_VAL`, `acfg_HLGLastValue`) au lieu du chemin générique à la reprise après événement HDR. Il **ne conditionne pas la détection** du HLG ni (à ce stade) le tone-mapping.
- Où la preuve s'arrête : correspondance ids 0xd5c/0xd56 ↔ `IDX_VID_HLG_LAST_VAL`/chemin générique non démontrée ; contenu des deux branches non suivi jusqu'à l'application effective des réglages PQ ; valeur effective de l'INI sur votre appareil (fichier `ConfigDefaultValue.ini` « candidat » vs copie persistante éventuelle) inconnue.

### 8.3 Piste 2 — configuration EDID/carte pour KD11CN
- Candidates (démontré) : 4 fichiers `platform/index/dataIndex_{1..4}.ini` référencent tous `…/BD_KD11CN_H2P3_S/edid_cfg_dolbyvision.ini` (et `Customer_1.ini`, `Customer_Module.ini`) ; `edid_cfg_no_dolbyvision.ini` existe mais n'est référencé par aucun `dataIndex` du firmware analysé.
- `platform/data/misc/hdmi_map.ini` : `count = 2`, `HDMI1→driverId 1`, `HDMI2→2`, `HDMI3→1`, `HDMI4→2`. Interprétation possible mais **non démontrée** : deux entrées physiques, sections EDID 3/4 = jeu alternatif des mêmes pilotes. Quelle section s'applique à quelle entrée, et quand, reste à tracer.
- Branches version/VRR (démontré côté Java) : `JmGOTvSettingService.setEDIDType` écrit la version EDID (`funcId 6` → `g_fusion_picture__hdmi_edid_version` ; ini : 1 = 1.4, 2 = 2.0, 3 = auto, 4 = 2.1) et refuse de changer d'EDID quand le VRR est actif ; désactiver le VRR bascule vers une variante sans champ VRR. Chaque section propose plusieurs fichiers (`_1_4`, `_2_0`, `_2_1`), la version choisit le fichier.
- Annonce HLG (bit EOTF 3) : présente dans les fichiers `Mstar_EDID1/2…` et `JMGO_EDID*_DTSHD(_ALLM[_VRR])`, absente dans les fichiers `JMGO_EDID*_DV_3D`. **Configuration active réelle non démontrée** (sélection au démarrage par le service TV ; non tracée jusqu'au code natif qui consomme `edid_cfg_*.ini`). Aucune EDID modifiée.

### 8.4 Piste 3 — chemin natif HDR (prouvé jusqu'à l'API MediaTek)
- `JmGOTvSettingNative.nativeSet` (`libtv_setting_api.so`, 0xa5c) → `native_setImpl` (`libtv_setting_api_impl.so`, 0x23b1) : table `tbh` sur `funcId−1`.
- **funcId 0x11 (HDR)** → `native_setHdrMode` (0x290c) : `a_mtktvapi_config_set_value(-1, "g_video__vid_hdr", valeur reçue **inchangée**, 3)`. L'hypothèse du §3.2 devient un fait.
- **funcId 0x18 (Color Range)** → `native_setColorRange` (0x2aa2) : clé `g_fusion_picture__hdmi_rgb_range` ; valeur Settings 0 → 1, 1 → 2, autre (2 = Auto) → 0. Observation utile pour E : la signification MediaTek des valeurs 1/2 n'est **pas** établie ici, donc la correspondance entre « level1/level2 » et les libellés « 0-255 / 16-235 » reste non prouvée.
- funcIds routés vers le gestionnaire par défaut (« Match ERROR ») : 0x2, 0x3, 0x7, 0x22–0x25, 0x28, 0x29, 0x32, 0x33, 0x35, 0x36, 0x38–0x3a, 0x3d–0x40, 0x44–0x47 (dont 0x28 = HDRSTATUS et 0x35 = TMO côté set natif).
- Aucune commande de **forçage/sélection HLG** dans cette table : seul `g_video__vid_hdr` (valeur brute) existe pour l'HDR ; valeurs sémantiques (0 off, 1 auto, 2–4 niveaux) fixées côté Settings.
- Primitives de plus bas niveau repérées (symboles de `libmtkapp.so`/`libmediatek_tv_services.so`) : `c_scc_vid_set_hdr_enable`, `c_scc_vid_set_hdr_eotf`, `c_scc_vid_set_hdr_level`, `c_scc_vid_get_hdr_type`, `a_common_setting_is_hdr_item_hidden`. **Aucun chemin Java/JNI/binder OEM vers `…set_hdr_eotf` n'a été établi** (pas d'export JNI HDR/EOTF dans `libmtkapp.so` ; côté Java seulement la constante `VIDEOINFO_TYPE_HDR_EOTF_TYPE`). Il s'agit d'une piste restante, pas d'une commande utilisable.

### 8.5 Iris (conclusion reformulée)
**Aucun pilotage mécanique dynamique identifié dans les chemins analysés.** Distinctions maintenues : (1) iris mécanique = 6 crans, positionnés par `setApertureGear` (commande manuelle/règles de liaison) ; (2) modulation DLP/laser = « Dynamic Black » (fonction du contrôleur DLP, `setFunctionParam([3,on/off])`) et courant source par `BlackCurrentWithAperturePolicy` ; (3) contraste/tone-mapping logiciel = pile PQ MediaTek (`vid_local_contrast`, `0x31`). Étude de faisabilité §4.3 conservée ; pas de nouvel algorithme.

### 8.6 Validation — ce que les contrôles prouvent et ne prouvent pas
- Les SHA-256 des images confirment qu'elles sont **reconstruites conformément au manifeste** ; ce n'est pas une authentification indépendante du firmware (le manifeste provient de la même archive ; pas de vérification de signature OTA ici).
- Les CRC ZIP, tailles d'inode, magic ELF et lectures sans erreur valident seulement les fichiers lus ; ils **ne valident pas à eux seuls toutes les fonctions du lecteur EROFS maison** (autres layouts/cas non exercés).

### 8.7 Hypothèses, pistes restantes
- H1 : l'indicateur `Enable` ne gouverne que le choix du mode d'image mémorisé pour HLG (étayée).
- H2 : sections EDID 3/4 = jeu alternatif pour les mêmes entrées physiques (non démontrée).
- H3 : un forçage EOTF HLG existerait seulement dans la couche SCC native (non reliée à Settings).
- Pistes restantes : relier `_acfg_app_resume_fct` (ids 0xd5c/0xd56) à `IDX_VID_HLG_LAST_VAL` ; tracer la lecture de `edid_cfg_*.ini` et le choix de section au démarrage ; chercher un appelant Java/JNI de `c_scc_vid_set_hdr_eotf`.

### 8.8 Test de lecture seule sur l'appareil qui départagerait (par vos propres moyens ; je n'y accède pas)
1. Lire (sans écrire) `getprop jmgo.mode.hdr` et la version `ro.build.display.id`/`ro.build.version.incremental` pour confirmer que le firmware installé est bien comparable.
2. Lire l'INI effectivement chargé : contenu de `/vendor/tvconfig/platform/data/misc/ConfigDefaultValue.ini` (section `PictureModeForHlgModeEnable`) et d'éventuelles copies persistantes.
3. Lire l'EDID exposée sur chaque entrée HDMI (fichiers `…/edid` côté pilote, lecture seule) et vérifier le bit EOTF HLG (octet 1 du bloc HDR static metadata : 0x0F = HLG annoncé, 0x07 = non) pour relier sections ↔ entrées et départager H2.
4. Avec une source HLG connue, noter le format affiché/détecté par l'application (journal `SCC_VID_HDR_EVNT … HLGEnable`) sans changer aucun réglage.
Aucune de ces lectures n'est exécutée ici.

## 9. Statut du firmware et dernière piste statique
- **Firmware installé confirmé par l'utilisateur : 1.1.31.25 (KD11CN)**, identique à l'archive. Les **valeurs de configuration actives** (propriétés, INI chargés, EDID par entrée) restent **non vérifiées** ; guide de relevé en lecture seule : `HLG_DIAGNOSTIC.fr.md`.
- `mik.ko` choisit le fichier `/vendor/tvconfig/platform/index/dataIndex_%d.ini` au démarrage (messages « Project Model ID … DataIndex File Path … ») : la sélection active se lit dans ces journaux noyau, pas dans les fichiers.
- `c_scc_vid_set_hdr_eotf` / `c_scc_vid_set_hdr_enable` : renvois vers `x_scc_vid_set_hdr_*` (commandes SCC `0x20015F` / `0x20015E`) ; appelants uniquement internes à `libmtkapp.so` (gestionnaire de changement de timing pour l'EOTF ; application de configuration vidéo pour `enable`). **Aucun chemin Java/JNI/Binder démontré, aucun choix manuel HLG démontré** ; la preuve s'arrête à l'origine de l'octet EOTF et au lien avec `g_video__vid_hdr` (détail : `HLG_DIAGNOSTIC.fr.md` §E).
