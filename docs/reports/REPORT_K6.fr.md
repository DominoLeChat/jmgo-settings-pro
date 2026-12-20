# K6 — rapport court

APK : `/workspace/out/JMGO_SettingsPlus_v1.19_beta-K6.apk` — `com.jmgo.setting.clone`, versionCode **3846**, SHA-256 `80d9d98fdfbd390afd350f53c3cb74750487f4f8cd6c409f8450d8d62af80f55`, même certificat de test (`b05da421…543e`).
K6 = K5 + corrections ci-dessous. Iris, Dolby Vision (taille/gain), HDR : non touchés. K5 (dossier et APK) intact : le dossier source K5 a été remis à l'état livré (4 DEX + `resources.arsc` de la reconstruction identiques à l'APK K5 livré).

## 1. CCT/Duv — cause PROUVÉE (statique)
L'écran « Température de couleur » (`ColorTemperatureCfg25`) choisit son action avec un `packed-switch` sur les ids de vues. Un `packed-switch` suppose des ids **consécutifs** :
- officiel : `advanced, cfg, cool, layout, nature, user, warm` = `0x7f0a013a … 0x7f0a0140` ;
- K4/K5 : `cool…warm` = `0x134…0x138` (ids K1 conservés), `advanced` = `0x927` (ajouté à la fin) → la table ne contenait plus les bons ids.
Conséquence : le clic sur « Custom » (`user`, `0x137`) ne correspondait à aucun cas, rien ne s'ouvrait (idem Cool/Nature/Warm : le réglage de température ne s'appliquait pas non plus).
Correctif : table réécrite en `sparse-switch` avec les ids réels de K6, mêmes cibles que l'officiel (clic « Custom » → écran Duv si l'option contient `advanced`, sinon écran de réglage ; « Advanced Settings » → écran de réglage).
**Même défaut trouvé et corrigé ailleurs (3 tables)** : mode Dolby Vision (`DolbyVisionModeCfg$onViewCreated$1` : « Game » absent, les autres décalés) et modes d'image (`PictureModeCfg`, `PictureModeCfg$onViewCreated$1` : décalage d'un cran à partir de « User » ; « Standard overlap » absent).
Page ancienne `ColorTempCfg` (pas atteignable depuis VideoPage) : « Custom » y est caché par l'officiel sauf si l'option vidéo contient `ctUser` ou appareil `H710` — code identique à l'officiel, non modifié.
Entiers du stub : le CCT ne dépend que de **0x584**. Firmware 1.1.52.6 : `get(0x584)` → `AwbCctDuvController.getCustomCct`, `set(0x584,valeur,_)` → `setCustomCct` (CCT personnalisé du mode d'image courant). Routé via `OemSoundBinderClient.getTvValue/setTvValue` (codes 2/1 = `get`/`set`, vérifiés dans `IJmGOTvSettingService$Stub`). `getCct()` officiel renvoie toujours 0 (« please add interface ») : pas de relecture utilisée par l'officiel.
Non routés (ne concernent pas le CCT) : 0x582 = mur de couleur (autoTemp), 0x583 = signal vidéo présent, 0x563 = statut Dolby Vision (le stub renvoie 0).
Garde-fou : `parseColorTem()` ajoute `advanced` si la propriété ne le contient pas et que `FwGate.ok()` (KD11CN ≥ 1.1.52.6 ; `build.prop` du firmware = `cool,nature,warm,user,advanced`). Journal : `K6Cct` (valeur brute lue).

## 2. MEMC Extreme Speed — explication (logique officielle INCHANGÉE ; seul un journal ajouté)
`setSpeedMEMCStatus` (identique à l'officiel) rend l'option cliquable seulement si **les 5** conditions sont réunies :
| Valeur (journal) | Sens dans le code | Bloque ? |
|---|---|---|
| antiRainbowMoire = true | anti-arc-en-ciel ≠ 1 (désactivé) ; exigé « true » | non |
| lowLatency = true | mode faible latence = 1 ou 2 (libellés « General »/« Speed », à confirmer) ; exigé « true » | non |
| autoRate = true | AISR « auto rate » actif ; exigé « true » | non |
| threeDMode = true | 3D = NONE ; exigé « true » | non |
| source HDMI ou HDMI2 | **non journalisé en K5** ; doit être « false » | **seul critère restant** |
aiBlack2, mode d'image MOVIE, isOfficeOverlap, vrrMode, autoHighRefreshRate viennent de `setAIBlack2Focusable` (ligne « AI Black 2 ») : ils ne commandent pas MEMC (le champ `speedMEMC` n'est touché que par `setSpeedMEMCStatus` et `onViewCreated`).
Donc, si le journal ci-dessus est exact, la seule cause possible est la **source courante = HDMI1 ou HDMI2** (valeur lue par `getTvValue(0x3ea)`). Pour l'activer : changer la source vers une entrée autre que HDMI1/HDMI2 (ex. interface Android/stockage). K6 journalise : `VideoPage: extremeMemc: sourceIsHdmi1or2(blocks) = true/false`. Je ne modifie pas la logique.

## 3. Region Guard
- Statique : `GeneralPage` de K5 = version K1 (identique à K1/K2/K3, vérifié) ; `onViewCreated` → `addCloneItems` (appel ligne 4749) → `CustomGeneralItems.addCustomItems` → `RegionGuardUi.attach`. Le chemin est présent ; le panneau n'a aucune condition de visibilité.
- Journal K5 : aucune ligne `RegionGuard` → `attach` n'a pas atteint sa branche d'ajout. Je ne peux pas prouver pourquoi (cause non établie : sortie anticipée/exception avant la fin de `onViewCreated`, ou page autre que `GeneralPage`).
- K6 : pose indépendante de la fin de `onViewCreated` (`view.post` lancé dès le début de la méthode) + traces `RegionGuard` : `schedule: … reached` (onViewCreated atteint), `addCustomItems: entered`, `attach: entered`, `attach: adding panel…`, `deferred attach: running`. Garde-fou inchangé : service désactivé par défaut, texte d'explication anglais, bouton « Stop Region Guard ».
- **À tester** : si aucune ligne `schedule:` n'apparaît, la page Général affichée n'est pas `GeneralPage` (autre classe) — dites-le moi avec la sortie.

## 4. Plan B sans rebuild (adb)
Prouvé par le manifeste : `RegionGuardVpnService` (exporté, permission `BIND_VPN_SERVICE`), `RegionGuardConsentActivity` et `RegionGuardBootReceiver` (**non exportés**). Depuis `adb shell` (uid 2000) on ne peut donc **pas** les démarrer directement. Avec `adb root` (si autorisé sur ce firmware) :
```
adb root
adb shell am start -n com.jmgo.setting.clone/com.jmgo.setting.recovery.RegionGuardConsentActivity
```
→ si Android n'a pas encore l'accord VPN : la boîte système « Demande de connexion » apparaît, il faut **accepter (OK)** ; l'activité enregistre alors `region_guard_enabled=true` et démarre le service. Pour éviter la boîte : `adb shell appops set com.jmgo.setting.clone ACTIVATE_VPN allow` (non testé).
Arrêt : `adb shell am force-stop com.jmgo.setting.clone` coupe le VPN mais l'indicateur reste activé (redémarrage au prochain boot/mise à jour) ; arrêt durable = bouton « Stop Region Guard » de l'interface, ou Réglages VPN : `adb shell am start -a android.settings.VPN_SETTINGS` puis déconnecter. Éviter `pm clear` (efface tous les réglages).

## 5. Contrôles (K6)
| Contrôle | K1 | K4 | K5 | K6 |
|---|---|---|---|---|
| Tables `switch` sur ids de ressources (nouveau, vs officiel) | 0/63 | 4 défauts/65 | 4 défauts/65 | **0/65** |
| Liaison / types / layouts | — | réf. | réf. (110 / 161 historiques) | identique à K5, 0 nouvelle |
| Assets manquants | 2 (historique) | 3 | 2 | 2 (historique) |
| Ressources inconnues | 2 (float) | 2 | 2 | 2 (float) |
Compilé : apktool 3.0.3, zipalign (aligné), apksigner (même certificat), `aapt2 badging` : 3846.

## À tester (non exécuté)
1. CCT : Réglage d'image → Couleur → Température de couleur : Cool/Nature/Warm changent la température ? « Custom » s'ouvre ? « Advanced Settings » s'ouvre ? Journal `K6Cct`.
2. Modes d'image et modes Dolby Vision : chaque mode sélectionné est bien celui appliqué.
3. MEMC : ligne `extremeMemc:` ; changer de source.
4. Région Guard : lignes `RegionGuard`.
Procédure :
```
adb logcat -b crash -c
adb logcat -c
# tester
adb logcat -b crash -d
adb logcat -d -s K6Cct RegionGuard VideoPage JmgoOemTvProbe
```
