# Inventaire — résumé, candidats et incertitudes

Base analysée : variante D (identique à C pour l'UI, sauf clavier météo). Rien n'est activé. Détail : `FEATURES.fr.md` / `FEATURES.csv` (138 fonctions : 68 « cachées par condition », 40 « présentes dans un menu », 10 « dépendantes d'un service/matériel », 11 descriptives sensibles, 8 code probablement inutilisé, 1 testée par vous).

## Constat structurant
1. Presque tout le masquage vient de **propriétés système du firmware** (`jmgo.option.*`, `jmgo.enable.*`, `vendor.jmgo.*`) lues par `ConfigParseKt`. Le code connaît plus de fonctions que les valeurs par défaut n'en affichent. Ce qui est réellement visible sur votre appareil dépend des valeurs de ces propriétés, que je ne connais pas.
2. Les ajouts « Settings+ » (classes `recovery/`) sont en général **non masqués** dans les menus, mais conditionnés par le modèle `Build.MODEL == KD11CN`, des permissions (WRITE_SECURE_SETTINGS, superposition, accessibilité) et des services OEM. Les écritures matérielles passent en plus par `PortabilityHardwareGate` (modèle + firmware 1.1.31.12) : cette protection ne doit pas être contournée.
3. Backend 3D/image/son réellement utilisé : binder OEM (`OemSoundBinderClient` / `OemDlpBinderClient` / `OemInputSourceBinderClient` via `SafeTVManagerImpl`). Les backends Costar et JmGO TV du code ne sont jamais instanciés.

## Candidats les mieux étayés à faible risque (par ordre de pertinence)
| Rang | ID | Pourquoi | Réserve |
|---|---|---|---|
| 1 | SP-ABOUTEXTRAS | Lignes d'information en lecture seule, gates = simples booléens `parse*` | Utilité limitée ; valeurs affichées dépendent du firmware |
| 2 | ACT-PICTURE / ACT-AUDIO / ACT-PROJECTION / ACT-SYSTEM | Le registre d'actions de Settings+ expose déjà HSV, basse lumière bleue, ALLM, VRR, AISR, uniformité, MEMC, etc. : **possible sans aucune modification** si les sélecteurs les listent | À vérifier sur appareil dans le sélecteur de touches/tableau de bord |
| 3 | GEN-theme | Choix de thème d'interface (jeton `theme`, dont « blue » absent par défaut) : purement UI | Dépend du jeton ; non testé |
| 4 | SYS-name | Renommer l'appareil (jeton `name`) | Service OEM de nom d'appareil à vérifier |
| 5 | BTN-REMAP | Fonction phare de Settings+ (réattribution des touches) gouvernée par le jeton `cusapp` | Moyen : accessibilité + capture de touches ; réversible (restauration par défaut) |
| 6 | IMG-hsv, IMG-lowBlueLight, IMG-aisr, IMG-allm, IMG-vrr, IMG-MODES | Pages stock masquées par jetons, backends déjà utilisés par les actions rapides | Moyen : écrit des réglages OEM ; tester un à un |
| 7 | SIG-EDID, IMG-COLORRANGE | Réglages HDMI utiles pour la compatibilité | Moyen : peut changer le comportement HDMI |

À **ne pas** exposer sans décision explicite : calibration (trapèze/focus/PTZ/gyroscope), laser/thermique/ventilateurs/protections, récupération/réinitialisation, ADB/débogage USB, mise à jour GitHub, envoi de diagnostic.

## Points à connaître (observations factuelles)
- **Diagnostic** (`SettingsPlusDiagnostics`) : envoi de journaux vers un serveur HTTPS sur adresse IP brute `94.176.3.93` ; destinataire non vérifié. Ne l'utilisez pas sans l'avoir examiné.
- **Mise à jour** (`N3GithubUpdater`) : télécharge et propose d'installer un APK depuis GitHub (SHA-256/signature contrôlés par le code).
- **Transfert depuis le téléphone** : serveur HTTP local temporaire, accès par jeton dans l'URL, sans mot de passe.
- Hôtes météo : api.open-meteo.com, geocoding-api.open-meteo.com, api.met.no (non testés).

## Incertitudes principales
1. Valeurs réelles de `jmgo.option.{video,video2,general,hangye,sys,audio,projection,projectionS,traadv,net,3dpage,labfun}` et `jmgo.enable.*` sur votre firmware.
2. Sémantique de quelques champs déduite du nom seulement (« à confirmer ») : lap, eleven, ftc, uwb, glare, player, sensitivity, fourteen, major.
3. Présence/réponse des services OEM (binder) pour chaque réglage, et des bibliothèques natives (Air Mouse, Dolby, AI).
4. Appel par réflexion/nom de classe des 8 classes classées « probablement inutilisées » (non exclu).
5. Quelle UI (VideoPage vs VideoModule) est active dans chaque cas pour les écrans en double.
6. Les jetons sont extraits par motif Smali : une erreur d'association jeton -> champ reste possible.

## Informations appareil utiles (fournies par vous, si vous le souhaitez)
- `Build.MODEL` et version du firmware (le code attend KD11CN et 1.1.31.12 pour les écritures matérielles).
- Valeurs des propriétés ci-dessus (par vos propres moyens ; je n'accède pas au projecteur).
- Captures des pages Réglages > Vidéo, Général, Système, Audio, Projection, Réseau, et liste proposée par le sélecteur d'actions des touches.

Je n'active rien : indiquez les **ID** à traiter (ex. `GEN-theme`, `SP-ABOUTEXTRAS`) et je prépare une variante E, sans toucher aux catégories sensibles.
