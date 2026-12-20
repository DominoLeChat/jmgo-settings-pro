# K5 — rapport court

APK : `/workspace/out/JMGO_SettingsPlus_v1.19_beta-K5.apk` — paquet `com.jmgo.setting.clone`, versionCode **3845**, SHA-256 `44c52f0e9b594ce1a9a24aed8375d1ab93e1142020b2ae0e6be1911de823d209`, même certificat de test (`b05da421…543e`). K4 et anciens fichiers non modifiés (K5 = copie de K4 + 10 fichiers touchés).

## Cause racine trouvée (points 2, 3, 4)
`ApiPictureManager` utilise `SafePictureManagerImpl` (stub de l'auteur) : **`getString()` renvoyait toujours `""` et `setString()` ne faisait rien**. Les chaînes TV 0x561 (Dolby Vision taille:gain), 0x564 (HDR taille/gain) et 0x585 (Duv custom) n'ont donc jamais atteint le firmware, ni en lecture ni en écriture. Prouvé par lecture du smali ; le service du firmware 1.1.52.6 gère ces trois ids (`JmGOTvSettingService.getString/setString`).
Correctif : pour ces 3 ids seulement, `getString/setString` passent par `OemSoundBinderClient.getTvString/setTvString` (déjà utilisé par le code HDR de l'auteur). Les autres ids restent inertes.

## Fonction par fonction
| Fonction | Statut | Preuve / reste à tester |
|---|---|---|
| Iris dynamique | corrigé | `lensAuto.json` ajouté aux assets (vérifié dans l'APK). À tester : focus sur l'option sans crash. |
| Sous-menu Dolby Vision | corrigé | lambda réécrit : valeur vide ou invalide → affiche vide, plus de crash. Commande 0x561 « taille:gain » conforme au firmware. À tester : valeurs réelles affichées. |
| HDR taille/gain | corrigé (cause = stub) | lecture/écriture 0x564 maintenant effectives ; plages et conditions = code officiel inchangé. À tester : sauvegarde, relecture. |
| CCT/Duv « Custom » | probable | clic câblé et classes `DuvAdjustCfg` présentes ; le blocage venait de 0x585 vide. **Non prouvé** que cela suffit. À tester. |
| MEMC Extreme Speed | **inchangé** | Pas un manque de firmware (0x3b3 présent). Le grisage vient de `VideoPage.setSpeedMEMCStatus` (logique officielle) : il faut anti-arc-en-ciel ≠ 1, faible latence, AISR auto, source ni HDMI ni HDMI2, 3D off. Valeurs journalisées : `adb logcat -s VideoPage` (« antiRainbowMoire = … »). Je n'ai pas prouvé quelle condition échoue chez vous. |
| Region Guard (menu Général) | **non résolu** | `GeneralPage` est identique à K1/K2/K3 et appelle bien `RegionGuardUi.attach`. Cause de l'absence non prouvée. Ajout d'une trace `RegionGuard: attach: adding panel…` : `adb logcat -s RegionGuard`. |
| Contrast Auto | inchangé | fonctionne selon vous. |

## Vérifications (script K5 : `verify_assets.py`, `verify_res.py`)
- Assets : K1 2 manques (`gaussblue.png`, `manifest.json`, bruit historique) ; K4 3 manques (+ **lensAuto.json**) ; K5 2 (comme K1).
- Ressources (ids `0x7f…` dans le smali JMGO vs `public.xml`) : K1, K4, K5 propres (2 « inconnus » = constantes float).
- Liaison/types/layouts : K5 identique à K4 (110 erreurs historiques, 161 types historiques, 0 nouvelle).
- Conversions : `parseInt/valueOf` des classes DV, Brightness, PictureMode, ConfigParse, Zoom, et `parseDouble` Duv/Zoom/ConfigRead passent par `SafeNum` (0 si vide/invalide). Restent non modifiées : réseau/Bluetooth/jnimstar/Px2Dp (non liés aux fonctions portées).
- Contrôle des fichiers firmware : aucun chemin absolu utilisé par les classes portées ; ids 0x561/0x564/0x585/0x582/0x563 présents dans `JmGOTvSettingService`.

## Limites
Rien n'a été exécuté. Le `getInt/setInt` du stub reste à 0 (0x582, 0x563, 0x429 inchangés) : ces fonctions-là restent non fonctionnelles et je ne les ai pas activées.
Valeur par défaut DV/HDR invalide : l'écran affiche vide, pas de valeur inventée.

## Procédure de test
```
adb logcat -b crash -c
adb logcat -c
# tester : iris dynamique, Dolby Vision, HDR taille/gain, CCT Custom, MEMC, menu Général
adb logcat -b crash -d
adb logcat -d -s RegionGuard VideoPage JmgoOemTvProbe JmGOPictureManagerImpl
```
