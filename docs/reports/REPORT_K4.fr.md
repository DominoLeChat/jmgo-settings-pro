# K4 — correction du ClassCastException (classes courtes de versions différentes)

APK : `JMGO_SettingsPlus_v1.19_beta-K4-testsigned.apk`, SHA-256 `9e284fbad59a32879f36371908cc2f8384c26f48961e0a6d7804fab75ca3d0d8` (non signé : `527686aeea6e19c0501ed57ed9d3c62310e28c59338e8df7b7c1ae4f1682f8be`). Paquet `com.jmgo.setting.clone`, versionCode **3844**, même certificat (`b05da421…543e`, v1/v2/v3 vérifiés). Arbre `/workspace/work/K4` ; aucun ancien fichier modifié. **Non installée, non lancée.**

## 1. Cause confirmée (prouvée)
Les classes d'observateurs obfusquées de `module/general` sont **renumérotées à chaque build** : K1 et JMGO ont les mêmes noms `x`, `y`, `z`… avec un contenu différent (31 des 39 noms courts diffèrent). Ex. : `z` de K1 convertit en `LedBean`, `z` de JMGO convertit en `FanBean`. K3 gardait `GeneralPage` de K1 (qui enregistre `z` sur le LiveData de la LED) mais contenait 14 petites classes JMGO (dont `z`, `x`) et 25 de K1 : d'où `LedBean cannot be cast to FanBean`. Mon vérificateur ne voyait rien : mêmes noms, mêmes constructeurs.

## 2. Règle appliquée : deux « lignées » isolées par construction
K4 part de **K1** (11 672 classes identiques à K1 + 940 classes d'auteur/K1 modifiées par moi) et n'y ajoute la version JMGO que pour les fonctions demandées, par **fermeture de dépendances** depuis les classes d'intégration (HDR, DV, MEMC, CCT/Duv, Contrast Auto, iris dynamique, positionnement IA, portes `ConfigParseKt`) :
- **groupe entier remplacé en place** (classe + toutes ses `$…`, jamais une classe isolée) si la classe réelle diffère de K1 : 74 groupes (559 classes) ;
- **classes JMGO nouvelles** sans équivalent K1 : 132 ;
- **classes courtes JMGO qui entrent en collision avec un nom K1 différent : copie renommée `…_n4`** (53 classes), références réécrites uniquement dans le code JMGO : K1 garde son `z`, JMGO utilise `z_n4` → **plus aucune collision possible** ;
- les groupes que K2/K3 gardaient en K1 pour conflit (`LifecycleDialog`, `GeneralPage`, `DashboardDialog`, `DashboardService`, `SystemPage`, `PageFrameLayout`, …) restent **entièrement K1** ; 53 petites classes K1 devenues orphelines après remplacement sont retirées ; `R$…` remplacé en place.
Tout le reste (pages Wi-Fi, Bluetooth, Son, Système…) reste K1. Tableau complet **classe → origine → raison** : `K4_classes_origin.csv` (origine : `K1`, `K1+edit` = classes d'auteur/modifiées, `NEW-inplace`, `NEW-new`, `NEW-renamed`). La colonne « raison » attribue chaque classe JMGO à la première fonction qui l'atteint (approximation) : HDR/Hdr* 535 classes, positionnement IA 185, MEMC 20, Contrast Auto/iris 3, couches portrait 1.
- **Collisions** (même nom, bytecode différent K1/JMGO) présentes dans K4 : 1 374 noms, dont **1 099 gardés en K1** (aucun appelant JMGO ne les utilise de façon incompatible) et 275 remplacés par JMGO avec leur groupe ; **aucune classe courte/synthétique n'est liée à la mauvaise lignée**. Les classes JMGO appellent 66 classes **réelles** K1 qui diffèrent de JMGO (`App`, `ApiDlpManager`, `ConfigItemKt`, `GeneralPage`, `ThreeDBean`…) : leurs membres existent (vérifié), pas de renommage possible pour des classes réelles partagées.
- **Paquets mixtes** : 28 paquets contiennent K1 et JMGO (ex. `module/video` : K1 228 / en place 191 / renommées 36 ; `module/projection24` : 29 / 58) ; sans collision de nom.

## 3. Vérificateur renforcé (`scripts/K4/`)
`verify.py` (liaison : classes, méthodes + descripteurs, champs, super-classes/interfaces y compris le `framework.jar` 1.1.52.6, méthodes abstraites) + **`verify_types.py` (nouveau)** : types génériques des **observateurs** (`Observer<T>` enregistré sur un `LiveData<U>`, avec repli sur le cast de `onChanged`, suivi du type des registres), cohérence cast/appels, `verify_layouts.py` (classes des vues des layouts). Référence = APK russe d'origine (110 écarts historiques).
| Arbre | liaison : nouveaux écarts | observateurs : incohérences |
|---|---|---|
| K1 | 0 | 0 |
| K3 (l'erreur de ce journal) | 0 (donc invisible) | **4** (`FanData/x`, `LedData/z`, `StandByData/p`, `ShutdownDelayData/…`) |
| **K4 (source)** | **0** | **0** |
| **K4 (APK décodé)** | **0** | **0** |
Layouts : 4 cas historiques identiques à K1. Manifeste : 34 composants, toutes les classes existent. Ids de ressources du code tous présents. Chaîne de démarrage (App, SettingService, MainActivityTest, accessibilité, Region Guard, ADB 5558, SettingBroadcast, LifecycleDialog ; 7 à 2 930 classes atteignables) : **aucun écart de liaison**. Limite : la détection de `check-cast` suivi d'appels est heuristique (1 faux positif connu, hérité de JMGO) ; l'analyse statique ne voit ni la réflexion ni le comportement réel.

## 4. Fonctions
Inchangées par rapport à K3 (HDR taille/gain + mappage, gain DV, MEMC, CCT/Duv, Contrast Auto avec exclusion, iris dynamique expérimental, positionnement IA, Region Guard avec bouton Stop, OTA-guard retiré, GitHub neutralisé, traduction, clavier/donation, météo France). Seule différence de comportement vs K2/K3 : tout ce qui n'est pas indispensable à ces fonctions est **exactement K1**.

## 5. Prouvé / compilé / à tester
- **Prouvé (outils)** : cause ; K4 propre aux deux vérificateurs ; chaînes de démarrage sans écart ; collisions isolées.
- **Compilé** : apktool 3.0.3, zipalign, apksigner v1/v2/v3, décodage de contrôle.
- **À tester sur l'appareil** (rien n'a été lancé) : ouverture sans plantage (Réglages, Général, Vidéo, Luminosité, Projection), puis chaque option (checklist de `REPORT_K2.fr.md`).

## 6. Commandes de test (journal propre)
```
adb logcat -b crash -c
# lancer / ouvrir Settings+ (3 essais)
adb logcat -b crash -d
```
Si besoin d'un contexte plus large (lecture seule) : `adb logcat -d | grep -E "AndroidRuntime|FATAL EXCEPTION|ClassCastException|NoSuchMethodError|NoClassDefFoundError|VerifyError|com.jmgo.setting.clone"`.
Fichiers : APK, `K4_classes_origin.csv`, `scripts/K4/` (construction, vérificateurs, graines), `SHA256SUMS`.
