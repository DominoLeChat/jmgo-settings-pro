# Guide de diagnostic HLG — lecture seule (à exécuter par vous)

**Statut enregistré :** firmware installé = **1.1.31.25 (KD11CN)**, identique à l'archive analysée (confirmé par vous). Les **valeurs de configuration actives restent à vérifier** : ce guide sert à les relever. Je n'exécute rien et je n'ai aucun accès à l'appareil.

## Règles
- Seules commandes de **lecture** : `getprop <nom>`, `grep`, `ls -l`, `dmesg`, `logcat -d`. Ce sont des outils Android/Linux standards ; **les noms de propriétés, chemins et motifs de recherche ci-dessous viennent du firmware analysé** (fichiers `build.prop`, `dataIndex_*.ini`, `mik.ko`, `DolbyVisionService`, `libmtkapp.so`).
- **Interdits :** `setprop`, `settings put`, `service call`, écriture sysfs, remount, redémarrage, `logcat -c`, `dmesg -c`, tout changement de réglage. Ne modifiez aucun réglage pendant le test.
- Si une commande est refusée (permission, SELinux, outil absent), **sautez l'étape** ; je ne propose aucun contournement.
- Un résultat vide ou négatif **ne prouve rien** sauf mention contraire.

## A. Modèle, version, mode HDR
| # | Commande | Ce qu'elle démontre | Limites |
|---|---|---|---|
| A1 | `getprop ro.product.vendor.model` | Modèle déclaré (attendu : `KD11CN`, vu dans `vendor/build.prop`). | Valeur déclarée, pas une preuve matérielle. |
| A2 | `getprop ro.build.display.id` ; `getprop ro.build.version.incremental` | Version réellement chargée (attendu : `…1.1.31.25…` / `1.1.31.25`). | Idem ; confirme la version, pas les réglages. |
| A3 | `getprop jmgo.mode.hdr` | Valeur **active** de la propriété qui filtre le menu HDR (le firmware analysé contient `close,auto`). | Une valeur vide signifie « non définie » : Settings utilise alors sa valeur par défaut interne. Ne dit rien du HLG. |
| A4 | `getprop jmgo.option.video` ; `getprop jmgo.option.video2` | Jetons actifs des pages Vidéo (dont `hdr`). | Idem. |
| A5 | `getprop jmgo.enable.edid` ; `getprop jmgo.edid.latest` | Réglages de sélection EDID côté Settings (firmware analysé : `true`, `true`). | Ne dit pas quelle EDID est servie. |

## B. Configuration réellement sélectionnée (candidate vs active)
| # | Commande | Ce qu'elle démontre | Limites |
|---|---|---|---|
| B1 | `dmesg \| grep -E "Project Model ID\|DataIndexPath\|DataIndex File Path"` | Messages du module noyau `mik.ko` (chaînes trouvées : « Project Model ID is 0x… DataIndex File Path is … » et « DataIndexPath=… ») : **fichier `dataIndex_N.ini` choisi au démarrage**. C'est le seul indice direct de la configuration *active* au niveau carte. | Peut exiger des droits (restriction `dmesg`) ; le tampon noyau peut avoir été écrasé depuis le démarrage ; absence de ligne = non concluant. |
| B2 | `ls -l /vendor/tvconfig/platform/index/` | Liste les `dataIndex_N.ini` présents (chemin tiré de `mik.ko` : `/vendor/tvconfig/platform/index/dataIndex_%d.ini`). | Montre l'existence/dates, pas lequel est utilisé. |
| B3 | `grep -n "m_pIniEdidCfgFile\|m_pHdmiMap_File" /vendor/tvconfig/platform/index/dataIndex_*.ini` | Fichiers EDID/mappage HDMI référencés par chaque candidat (firmware analysé : tous → `edid_cfg_dolbyvision.ini`). | Configuration **candidate** ; à rapprocher de B1 pour savoir lequel est actif. |
| B4 | `grep -n -A8 "PictureModeForHlgModeEnable" /vendor/tvconfig/platform/data/misc/ConfigDefaultValue.ini` puis le même sur `/vendor/tvconfig/platform/data/misc/sa/ConfigDefaultValue.ini` | Valeur `Enable` des deux copies présentes dans le firmware. Chemins déduits du dossier de `hdmi_map.ini` cité par `dataIndex`. | Copies « livrées » ; je ignore laquelle est lue au runtime et s'il existe une copie persistante modifiée. |
| B5 | `ls -l /vendor/tvconfig/platform/data/misc/ConfigDefaultValue.ini /vendor/tvconfig/platform/data/misc/sa/ConfigDefaultValue.ini` | Dates/tailles, pour détecter une copie différente de celle de l'archive. | Pas de somme de contrôle de l'archive à comparer ici (je peux vous donner celle du firmware analysé si utile). |
| B6 | `grep -n "HDMI_EDID_File\|eEdidVersion\|^\[HDMI_EDID" <fichier cité par B3>` | Sections et fichiers EDID candidats, version EDID de chaque section. | Ne dit pas quelle section sert quelle entrée physique (non démontré). |

Besoin éventuel de root : `/vendor/...` est en général lisible ; `dmesg` peut ne pas l'être. Si refusé, ne tentez rien d'autre.

## C. Indice du type HDR détecté avec une source HLG
Procédure : lancez d'abord un contenu **HLG connu** depuis la source, notez l'heure, **sans toucher aux réglages**, puis lisez :

| # | Commande | Ce qu'elle démontre | Limites |
|---|---|---|---|
| C1 | `logcat -d -v time \| grep -E "DolbyVisionService\|showHDROrHLGToast"` | `DolbyVisionService` (TvServices) journalise « showHDROrHLGToast » quand il affiche la bannière **« HDR10 ou HLG »** : preuve que le service a reçu un événement HDR10/HLG. | **Ne distingue pas HDR10 de HLG** (même message `MSG_HDR10_OR_HLG`). Tampon `logcat` volatil ; lecture possiblement limitée selon permissions. |
| C2 | `logcat -d \| grep -E "SCC_VID_HDR_EVNT\|HLGEnable"` | Si le journal natif `libmtkapp` atteint `logcat`, ligne « SCC_VID_HDR_EVNT current picture mode:…, HDR10Enable:…, HDR10PlusEnable:…, HLGEnable:… » : indicateurs HDR au moment de l'événement. | **Je n'ai pas démontré** que ce journal natif passe par `logcat` ; absence de résultat = non concluant. Ne donne pas non plus le type détecté (indicateurs de configuration). |
| C3 | Dans Settings+ : page Vidéo, bouton **« Dolby Vision »** (diagnostic de Settings+) | Affiche les capacités rapportées par **Android** (`Display.getHdrCapabilities`) : lignes « HDR10 », « HLG »… | **Capacités de l'écran côté Android ≠ EDID annoncée à la source ≠ format détecté sur l'entrée.** Ne remplacez pas l'une par l'autre. |

Je n'ai trouvé dans le firmware aucune commande/propriété documentée qui donne directement « le type HDR détecté » en lecture seule hors de ces indices. Je n'en invente pas.

## D. EDID annoncée à une source HDMI (à lire depuis la **source**)
Ne se lit pas fiablement depuis le projecteur (je ne propose aucun chemin de lecture local). Lisez-la **côté source** :
- **Source = PC** connecté à l'entrée HDMI du projecteur : lire l'EDID du « moniteur » vu par le PC avec un lecteur d'EDID de votre système (Linux : fichier `edid` du connecteur DRM + décodeur EDID ; Windows : outil d'inspection d'EDID), puis décoder.
- **Source = lecteur/boîtier** : certains affichent les capacités HDR du « téléviseur » détecté ; c'est l'**interprétation de la source**, pas l'octet EDID brut.
- **Alternative matérielle** : lecteur/analyseur EDID HDMI.

À relever dans l'EDID décodée : bloc **CTA-861 → HDR Static Metadata (tag étendu 0x06)** → octet « Supported EOTFs » : bit 0 SDR, bit 1 HDR traditionnel, bit 2 ST 2084 (PQ), **bit 3 HLG**. Repères issus des fichiers du firmware : `0x0F` = HLG annoncé ; `0x07` = HLG non annoncé (fichiers `JMGO_EDID*_DV_3D`).

Informations à noter avec chaque lecture (la sélection EDID dépend de ces éléments dans le firmware) : **entrée HDMI physique utilisée** (1 ou 2), **version EDID** choisie dans les réglages (1.4 / 2.0 / 2.1 / auto), **état VRR** (le service refuse de changer d'EDID quand le VRR est actif), **état Dolby Vision**, et si l'entrée était **active/sélectionnée** pendant la lecture (non démontré si cela change l'EDID servie).

## E. Piste statique finale — `c_scc_vid_set_hdr_eotf` / `c_scc_vid_set_hdr_enable`
Analyse statique (aucune bibliothèque chargée ni exécutée).
- **Nature des fonctions.** Dans `libmediatek_tv_services.so`, `c_scc_vid_set_hdr_eotf` et `c_scc_vid_set_hdr_enable` sont de simples renvois (une instruction de branchement) vers `x_scc_vid_set_hdr_eotf` / `x_scc_vid_set_hdr_enable` (couche `scc`, `x_scc.c`). Ces `x_…` transmettent **sans conversion** un argument à une commande générique SCC : `enable` → code `0x20015E`, `eotf` → code `0x20015F` (constantes lues dans le code ; leur signification fine n'est pas établie).
- **Appelants.** Seuls `libmtkapp.so` et `libmediatek_tv_services.so` contiennent ces noms (recherche sur toutes les partitions extraites). Dans `libmtkapp.so` :
  - `c_scc_vid_set_hdr_eotf` : **un seul appel** (0x5d084c), dans le gestionnaire d'événement **`_acfg_cust_evt_handle_chg_timing`** (`acfg_custom.c`, changement de timing), après un contrôle sur la chaîne `snk_MainDisp` ; arguments : handle global + **un octet lu dans une variable locale du gestionnaire** (origine non résolue). → **application d'un paramètre dérivé d'un événement de timing**, pas un choix utilisateur.
  - `c_scc_vid_set_hdr_enable` : **trois appels** dans `acfg_video.c` (0x304ec8 et 0x304ee4 sur deux handles ; 0x31a8ec après contrôle `snk_MainDisp`) ; argument = booléen (valeur de configuration ≠ 0), appels sautés si certains octets globaux sont non nuls. → **application d'une valeur de configuration stockée** aux chemins vidéo. (Nom exact des fonctions englobantes non fiable : le journal de ces fichiers réutilise une chaîne de nom partagée.)
  - `c_scc_vid_set_hdr_level` : 2 appels (non étudiés, hors périmètre demandé).
- **Chemin vers Java/JNI/Binder.** `libmtkapp.so` exporte 1 178 points d'entrée `a_mtktvapi_*` mais **un seul groupe est lié à la vidéo** : `a_mtktvapi_videoinfo_{get,set}_{value,data}`. **Aucun lien démontré** entre eux (ou le binder OEM, ou `a_mtktvapi_config_set_value`) et les deux fonctions : leurs seuls appelants connus sont les gestionnaires internes ci-dessus. Aucun outil constructeur documenté trouvé.
- **Conclusion.** Ces fonctions servent à **appliquer au pipeline vidéo** (a) le résultat d'événements de timing/détection et (b) une configuration HDR stockée ; **aucun choix manuel HLG n'est démontré**. La preuve s'arrête : (1) à l'origine de l'octet EOTF dans `_acfg_cust_evt_handle_chg_timing` ; (2) à la nature du paramètre `enable` (rapport avec `g_video__vid_hdr` non démontré) ; (3) à toute éventuelle voie `videoinfo_set_*` → SCC non analysée. Rien n'est exploitable en l'état ; je ne crée ni pont natif ni APK expérimental.

## F. Iris
En pause, comme demandé : aucune boucle de commande moteur, aucune modification de Dynamic Black ou des protections. Étude existante conservée (`FIRMWARE_ANALYSIS.fr.md` §4, §8.5).

## G. Ce qu'il faut me renvoyer
Sorties brutes de A1–A5, B1–B6 (même vides, avec la mention « refusé/absent » le cas échéant), C1–C3 avec l'heure de lecture et la source utilisée (HLG confirmée comment), et pour D : l'octet « Supported EOTFs » avec l'entrée HDMI, la version EDID, l'état VRR et Dolby Vision. Je comparerai aux candidats du firmware et conclurai sur l'EDID/configuration **active** sans rien modifier.
