# L1 — rapport (analyse du hotfix, retouches, contrôles, test)

APK : `/workspace/out/JMGO_SettingsPlus_L1.apk` — `com.jmgo.setting.clone`, versionCode **3852**, versionName « JMGO Settings+ L1 », signé avec la **même clé que K6** (`b05da421…543e`, v1+v2+v3, aligné) → mise à jour directe de K6, sans désinstaller.
SHA-256 : `159d5a3eb4158ff7a1f63974e5b2526b08d0ba374c57393a8e14d61cf41d5e63`
Dossier : `/workspace/work/L` (hotfix décodé dans `HF`, jamais modifié ; K6 et tous les anciens fichiers intacts).

## 1. Analyse du hotfix
| | Hotfix | Ancienne base russe v1.19 |
|---|---|---|
| Paquet / version | `com.jmgo.setting.clone`, versionCode **3851**, `1.19-hotfix-en9` | 3840, `v1.19 beta` |
| SHA-256 | `b1140a1b4cbf7961da6673a89a8f3ce59994006da9ffb206ee9582566aa499d7` | `6d84f14d…` |
| Signataire | « JMGO Settings local build », cert `fb508d35…6dec` (≠ ma clé) | — |
- **Classes** : 13 515 (+267 ajoutées, 162 modifiées, 0 supprimée). Ajouts : bibliothèque `com.jmgo.vendor.middleware` (copie du middleware JMGO, descripteurs AIDL d'origine), pages HDR/Duv/IA, `Plus`/`Tr` (traduction), `ProtectionSettingsActivity`, `DriverTest`. **Ressources** : +23 fichiers (layouts HDR/Duv/IA/portrait…), 33 modifiés. Assets/libs natives : inchangés (donc **pas de `lensAuto.json`**).
- **Ce que le hotfix a déjà résolu** : gestionnaire d'image (le stub `SafePictureManagerImpl` n'est plus utilisé : `ApiPictureManager` passe par `JmGOPictureManager` du middleware, service `jmgomiddle-01`, descripteur `com.jmgo.middleware.tv.IJmGOTvSettingService` — prouvé statiquement ; stub gardé seulement en secours) ; tables switch (auteur : clés triées et nommées, 0 défaut) ; HDR taille/gain, Dolby Vision, CCT/Duv, Contrast Auto, positionnement IA ; parseInt des pages HDR (regex).
- **Ce que le hotfix n'a pas fait** : iris dynamique, MEMC Extreme Speed, anglais forcé (anglais seulement si la langue système est l'anglais ; sinon ru/zh/autres), suppression clavier russe/don/OTA/GitHub, `parseInt` protégé dans DV, Region Guard fiable.

## 2. Retouches : état dans le hotfix → action en L1
| Retouche | Hotfix | L1 |
|---|---|---|
| Interface en anglais, toute langue système | partielle | **fait** : chaînes par défaut = anglais complet (fusion `values-en`, 0 caractère chinois/russe), 81 dossiers de langue vidés, `Locale` figée sur l'anglais (`App`, `SettingsPlusLocaleText`) → les branches « ru » de `Plus/Tr` sont inertes |
| Clavier russe retiré | présent | **fait** (classes, manifeste, appel `App` ; clavier système intact) ; clavier météo = lettres latines (touche « RU / EN » devenue « EN » inerte) |
| Onglet don | présent | **fait** (`Support*` retirés, `NavOrderBridge`) ; crédits dans À propos |
| Météo France | Tcheliabinsk | **fait** : ville par défaut Paris (48.8566/2.3522), °C, Open-Meteo (source de l'auteur), recherche en anglais |
| Widgets : ordre sauvegardé | présent (auteur) | inchangé (`UnifiedDashboardStore`, `commit()`) |
| GitHub / REQUEST_INSTALL / FileProvider | code mort + permissions | **retirés** (stub inerte) |
| Blocage OTA | présent + menu « Protection » | **retiré** (contrôleur, UI, récepteur boot, `ProtectionMenuEntry/Activity`) |
| Écritures thermique/ventilateur | — | aucune ajoutée (balayage : seuls des libellés) |
| Iris dynamique | absent | **porté** |
| MEMC Extreme Speed | absent | **porté** |
| Region Guard | écran dans « Protection » | **activité autonome** + service K6 |

## 3. Fonction par fonction
| Fonction | Prouvé (statique) | Compilé | À tester |
|---|---|---|---|
| Anglais forcé | défaut sans CJK/cyrillique ; locales vidées ; `Locale` figée | oui | passer la langue système en FR/RU/ZH : tout reste anglais |
| Clavier/don/OTA/GitHub retirés | 0 référence restante ; manifeste = hotfix − composants retirés (diff exact) | oui | À propos : crédits ; pas de clavier Settings+ dans les claviers |
| Météo Paris | coordonnées + ville par défaut | oui | chercher « Lyon » |
| HDR Dynamic Mapping taille/gain | page auteur, condition `sp` présente dans le firmware ; plages 60–300 et 5–20 (regex `HdrScreenParams`), E/S 0x564 via `OemSoundBinderClient` | oui | pas de 10, gain 0,5–2,0, sauvegarde |
| Gain d'écran Dolby Vision | commande 0x561 conforme ; lambda DV réécrit sans crash sur chaîne vide (`SafeNum`) | oui | valeurs affichées |
| CCT/Duv (Cool, Nature, Warm, Custom, Advanced) | table valide (5 entrées, clés triées) ; Custom → Duv si l'option contient `advanced`, sinon écran de réglage ; repli `advanced` si la propriété manque ; journal `K6Cct` | oui | Custom/Advanced s'ouvrent |
| Contrast Auto | auteur (0x3b1) + garde-fou : refusé si iris dynamique actif | oui | exclusion avec l'iris |
| Iris dynamique | groupes `ApertureAdjustmentCfg`/`ApertureAdjustBean`/`ApertureAdjustData` (K6, éprouvés), layout + 6 drawables + chaînes + `lensAuto.json`, `SystemUtil.getLimitAperIndex`, `parseSupportDaper` = `FwGate` ; actif seulement sur action de l'utilisateur ; refusé si Contrast Auto actif | oui | focus sur l'option sans erreur ; animation |
| MEMC Extreme Speed | classe autonome `MemcSpeedItem` (DLP 0x3b3) ; **logique de disponibilité = `setSpeedMEMCStatus` officielle, inchangée** (5 conditions, dont source ≠ HDMI1/HDMI2) ; réévaluée à chaque changement des 5 données | oui | ligne affichée ; grisée si source HDMI1/2 (normal) |
| Positionnement IA | auteur, `support_auto_location_fusion=true` | oui | page s'ouvre |
| Global dimming | **exclu** (`vendor.jmgo.support_global_dimming` absente, défaut faux) | — | — |
| Region Guard | voir §6 | oui | démarrer/arrêter |

## 4. Défauts connus : vérification
1. Mélange de versions : liaison classes/méthodes/champs 0 nouvelle erreur vs hotfix ; types d'observateurs 0 nouvelle erreur ; groupes copiés complets (classe + `$` + lambdas). Deux lambdas orphelines du hotfix (`n0`, `o0`, jamais instanciées, méthode absente) supprimées.
2. Stub d'image : corrigé par le hotfix ; en secours 0x561/0x564/0x584/0x585 routés par `OemSoundBinderClient`.
3. Assets/ressources : `lensAuto.json` ajouté ; 0 id inconnu.
4. Tables switch : 65 tables, 0 défaut (4 tables de l'auteur ont moins d'entrées que l'officiel, p. ex. « Standard overlap » absent).
5. Conversions : 0 `parseInt/parseDouble/valueOf` brut dans les classes portées (`SafeNum`).
6. Region Guard indépendant de toute page.
7. MEMC grisé selon la source : comportement officiel, non modifié.

## 5. Contrôles K1 / K6 / L1
| Contrôle | K1 | K6 | hotfix | L1 (APK décodé) |
|---|---|---|---|---|
| Liaison (erreurs historiques) | 110 | 110 | 115 | 113 — **0 nouvelle vs hotfix** |
| Types d'observateurs | 160 | 161 | 162 | 160 — 0 nouvelle |
| Layouts / vues personnalisées | 4 | 4 | 4 | 4 (historiques) |
| Assets manquants | 2 | 2 | 2 | 2 (`gaussblue.png`, `manifest.json`, historiques) |
| Ressources inconnues | 2 | 2 | 2 | 2 (constantes float) |
| Tables switch en défaut | 0/63 | 0/65 | 0/65 | **0/65** |
| Composants manifeste sans classe | 0 | 0 | 0 | 0 |
Les 5 erreurs de liaison propres au hotfix (hors chemin des fonctions) : `CostarSoundManager`, `SysSoundManager`, 3 méthodes `LinkPropertiesWrapper` du middleware (réseau), non touchées.
Chaîne de démarrage : composants, filtres et permissions identiques au hotfix, sauf les retraits ci-dessus et `RegionGuardActivity` + `MY_PACKAGE_REPLACED` sur le récepteur Region Guard.

## 6. Region Guard
Activité autonome « Region Guard » (icône LAUNCHER + LEANBACK_LAUNCHER) : état, compteurs, explication en anglais (VPN local ; DNS `sorstek.com` intercepté pour les contrôles de région ; autres requêtes vers votre DNS), boutons **Start** (demande l'autorisation VPN d'Android : **accepter**), **Stop**, **Android VPN settings**. Désactivé par défaut ; redémarrage automatique au boot et après mise à jour une fois activé.
```
adb shell am start -n com.jmgo.setting.clone/com.jmgo.setting.recovery.RegionGuardActivity
```

## 7. Observations sur le code du hotfix (non modifiées)
- `DriverTest` : récepteur exporté (permission `DUMP`, donc `adb shell`) qui appelle des méthodes par réflexion — outil de test de l'auteur.
- `WirelessAdb5558BootReceiver` / `WirelessAdb5558Service` : ADB sans fil au démarrage (déjà dans les versions précédentes).
- Si le blocage OTA beta avait été activé sur l'appareil, la propriété `jmgo.update.ota.enable` peut garder sa dernière valeur : lecture seule `adb shell getprop jmgo.update.ota.enable` ; je n'écris rien.
- Limite : l'iris/Contrast Auto exclusifs : le curseur peut rester visuellement sur « on » après un refus (un message s'affiche) jusqu'au rafraîchissement.

## 8. Procédure de test
```
adb logcat -b crash -c
adb logcat -c
# tester : langue système FR/RU/ZH, Video (MEMC, iris, HDR, DV, CCT), page Region Guard, météo
adb logcat -b crash -d
adb logcat -d -s RegionGuard VideoPage K6Cct JmgoOemTvProbe JMGO_PLUS_DRIVER
```
