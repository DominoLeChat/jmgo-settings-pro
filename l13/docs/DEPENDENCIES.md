# Dépendances

## Fournies dans l'archive
| Élément | Version / empreinte | Origine |
|---|---|---|
| apktool | 3.0.3, SHA-256 `dbf930b0…9423` | GitHub iBotPeaches/Apktool v3.0.3 (voir `tools/SOURCE.txt`). Le paquet `apktool` du système échoue sur les noms de classe contenant `$` : utiliser ce jar. |
| r8 / D8 | 8.0.40 | Google Maven (sha1 vérifié) |
| android-34.jar | platform-34-ext7_r03 | dl.google.com (sha1 vérifié) |
| frameworks/1.apk | SHA-256 `5dd98401…f3d7` | framework-res du firmware JMGO (requis par apktool, `usesFramework ids: 1`) |
| Base amont | `reference/…hotfix_base.apk` SHA-256 `b1140a1b…99d7` | hotfix de l'auteur (1.19-hotfix-en9), signé avec une autre clé |

## À installer sur la machine (NON fournis)
- JDK 17 (`java`, `javac`, `jar`) — testé : OpenJDK 17.0.21
- Build-tools Android : `zipalign`, `apksigner` 0.9, `aapt2` (build-tools récents)
- `zip`, `python3` ≥ 3.9 (testé 3.11.2), `bash`, `diff`

## NON inclus (volontairement)
- **Clé de signature** `keys/test.jks` (CN=TEST ONLY, certificat SHA-256 `b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e`) et ses mots de passe. Sans elle, `sign.sh` ne peut pas produire une mise à jour installable par-dessus L13.
- Arbre smali du framework firmware (`work/K3/fwsmali`, ~300 Mo) : seulement utilisé par `scripts/K4/verify.py` pour résoudre les classes du framework. Optionnel : `JMGO_FWSMALI=<dossier>` ; sans lui, `check.sh` rapporte 121 erreurs de liaison dont 8 « nouvelles » (faux positifs : classes du framework non résolues) ; avec lui : 113, 0 nouvelle, 160 erreurs de types, 0 nouvelle (valeurs du REPORT_L13). Reconstructible par décodage (baksmali) des jars framework du firmware 1.1.52.6.
- Référence du contrôle des switch (`SWITCH_REF`) : arbre apktool décodé de `JMGO_SettingsPlus_L2.apk` (ancienne version, non incluse). `check.sh` saute ce contrôle si absent.
- Firmware complet (archive OTA, rootfs extrait), APK officiels Settings (8.1.987 du firmware 1.1.31.25 ; 8.1.1158 = SHA-256 `47ccbf02…4cc6` du firmware 1.1.52.6), beta russe v1.19 (`6d84f14d…`), anciennes variantes A…L12. Utiles seulement pour de nouvelles comparaisons officiel/mod.

## Dépendances à l'exécution (appareil)
Projecteur JMGO KD11CN, firmware 1.1.52.6 (le mod est signé avec une clé de test, pas la clé plate-forme). Services firmware utilisés : DLP/hippo (`DynamicBlackPolicy`, index DLP 0x380 = AI DBL), `Settings.System dynamic_black_enabled`, binder OEM (`OemSoundBinderClient`). Broker MQTT optionnel (désactivé par défaut) configuré dans l'application.

## Vérification de reproductibilité (faite à l'export)
Archive extraite dans un dossier vierge, `scripts/build.sh` (≈ 27 s) puis `scripts/compare.sh` : 3728 entrées, 0 différence (CRC/taille, hors META-INF) avec `out/JMGO_SettingsPlus_L13.apk`. `scripts/check.sh` : manifeste 36 composants/0 manquant, types 160/0 nouvelle.
