# L3 — icône « ON en pause » (AI DBL 2.0) + raccourci « Gaming mode ON/OFF » (rapport court)

APK : `/workspace/out/JMGO_SettingsPlus_L3.apk` — `com.jmgo.setting.clone`, versionCode **3854**, « JMGO Settings+ L3 », même clé que L1/L2 (`b05da421…543e`, v1+v2+v3, aligné).
SHA-256 : `00a2cc60cc580deec49596706ad3d46b26ac800169314aa706d3a9331e31e025`
Dossier : `/workspace/work/L3` (L2 intact, SHA inchangé). Différences avec L2 : `scripts/L3/hooks.diff` + 3 fichiers neufs (`GamingMode`, `GamingMode$Run`, `ic_gaming_mode.xml`).

## 1. Icône « ON en pause » (AI DBL 2.0 uniquement)

**Comment l'icône est dessinée (prouvé, lecture du code)** : la ligne `aiBlack2` de VideoPage est un `ConfigItem` de type interrupteur. Le pictogramme est le `CheckedTextView checkedText` ; son état visuel dépend uniquement de `setChecked()` (sélecteur `state_checked`). « Grisé » = `ConfigItem.setFocusable(false)` → `alpha 0,4` + `setEnabled(false)` sur toute la ligne (pas de drawable dédié). `setAIBlack2Status()` décide : focusable = (mode d'image ≠ office overlap) ET VRR ≠ 1 ET haute fréquence ≠ 1 ; checked = `DynamicBlack == 1`.

**Ce que je modifie** : une seule instruction dans `VideoPage.setAIBlack2Status()` : si `DynamicBlack ≠ 1` mais `AutoRestore.pausedOn()` est vrai, la ligne est cochée (ON) — donc ON grisé pendant un blocage VRR/haute fréquence/office overlap. Aucun drawable, aucun état « selected », aucun clic changé : la ligne reste non cliquable quand elle est grisée (aucune écriture pour « forcer » l'option).
`pausedOn()` = mémoire AutoRestore `want=ON` ET coupure auto reconnue en attente (`auto=1`). Mémoire OFF (coupure manuelle) ou restauration abandonnée (Contrast Auto, luminosité, iris coupé) → OFF réel. Quand cet état change, AutoRestore demande un simple rafraîchissement de l'interface (même `VideoCompData.updateUI()` que l'app utilise déjà).
Hors périmètre : aucune autre option, ni la page avancée de luminosité (même interrupteur AI DBL, non modifié).

## 2. Raccourci « Gaming mode ON/OFF »

**Où vit la liste (prouvé)** : dans CETTE APK, pas dans une autre application JMGO. Deux sélecteurs : `RemoteCompactPicker` (écran « boutons de la télécommande » de Settings+) et `QuickActionPicker` (page des boutons de couleur/app). Enregistrement d'une action = pseudo-paquet `__quick.xxx__` ↔ nom d'action (`QUICK_PREFIX`/`QUICK_VALUE` dans `RemoteKeyBridge`, `QuickActionPicker.actionToPseudoPackage/pseudoToAction`). Exécution : `RemoteKeyBridge.quick()` puis `QuickActionExecutor.executeAction()`.

**Ajouté** : entrée « Gaming mode ON/OFF » (icône manette vectorielle `ic_gaming_mode`, id 0x7f0807d5) dans les deux sélecteurs, pseudo `__quick.gaming_mode__` ↔ action `GAMING_MODE_TOGGLE`, exécution par `GamingMode.dispatch()` (thread dédié, anti-double appui).

**Appels (les mêmes que les interrupteurs de l'interface)** : VRR `LowLatencyData.changeVrrMode` (VideoPage$29) ; ALLM `changeAllmMode` (VideoPage$28) ; haute fréquence `AisrData.changeAutoRate` (VideoPage$20) ; faible latence `changeAutoLowLatencyLevel/Mode` (LowLatencyModeCfg25). Aucune écriture directe, rien sur seuils, thermique, ventilateur, moteur, lasers.

**Vérifié dans le firmware 1.1.52.6**
- VRR : `JmGOTvInputSrcService.setVrrMode` → `GameModeControl.setVrrMode` (existe). Il active aussi la haute fréquence et la faible latence « jeu » (0x570) = 1 si elle était à 0.
- Haute fréquence : `JmGOTvSettingService.setAutoHighRefreshRate` (existe).
- ALLM : `JmGOTvInputSrcService.setAllmMode` / `getAllmMode` (existe).
- Faible latence : **« Extreme » n'existe pas sous ce nom.** Valeurs firmware (`LowLatencyControl`) : niveau 0 OFF, 1 NORMAL, **2 ULTRA_FAST** (libellé de l'interface : « Ultra Speed ») ; mode auto (0x540) : 0 fermé, 1 appareils de jeu HDMI, 2 tous les HDMI ; niveau auto (0x541) : 1 / 2. J'ai donc pris **Ultra Speed = niveau 2** et mode « tous » (2).
- **Contraintes firmware qui imposent l'ordre** : (i) activer ALLM ferme d'abord la faible latence jeu (0x570) et est **refusé** si VRR/haute fréquence est actif ; (ii) la faible latence jeu > 0 est refusée tant qu'ALLM est actif ; (iii) la fermer est refusée tant que VRR/haute fréquence est actif. Ordre ON : [prélude seulement si ALLM off + 0x570 > 0 + VRR/HFR actifs : HFR off, VRR off] → ALLM → niveau 2 → mode 2 → VRR → HFR. Ordre OFF : HFR → VRR → ALLM → mode 0 (le firmware remet alors le niveau à 1).

**État et bouton**
- « Gaming mode ON » = VRR 1, haute fréquence 1, ALLM 1, mode auto > 0 et niveau 2. « OFF » = VRR 0, HFR 0, ALLM 0, mode auto 0, faible latence active (0x40f) = 0.
- État mixte = considéré OFF → le bouton passe à ON (comme proposé). Seul un ON complet bascule vers OFF.
- Toast anglais « Gaming mode ON » / « Gaming mode OFF » ; si une valeur n'atteint pas la cible : « … (partial) » et le détail est dans le journal.

**Interactions**
- AI DBL : la coupure vient de l'événement firmware `display.highRefreshRate` (déjà analysé en L2). `GamingMode` n'écrit jamais 0x380 ; `AutoRestore` n'écrit jamais les 4 réglages ; pas de boucle possible. Au retour à OFF, c'est AutoRestore qui réactive (≈3 s après la levée de toutes les conditions).
- Mode d'image / MEMC : le chemin faible latence appelle `reevaluateHighRefreshMemc` côté firmware (MEMC peut être réévalué). Je n'ai pas trouvé de changement de mode d'image dans ces chemins, mais ce n'est pas prouvé → à observer.
- Écart avec l'interface : le choix « Ultra Speed » ouvre normalement un dialogue de confirmation (« la correction d'image est remise à l'état initial… »). Le raccourci ne l'affiche pas : l'effet est le même.

## 3. Prouvé / compilé / à tester

| | |
|---|---|
| **Prouvé (lecture)** | dessin de la ligne AI DBL ; liste des raccourcis dans cette APK ; chaîne d'enregistrement/exécution ; appels identiques à l'interface ; existence de VRR, ALLM, HFR, faible latence et valeur 2 « Ultra Speed » dans le firmware ; contraintes d'ordre ALLM / faible latence / VRR / HFR. |
| **Compilé** | apktool 3.0.3, zipalign, apksigner v1/v2/v3, même certificat ; `ic_gaming_mode` présent (id 0x7f0807d5, aapt2). |
| **Contrôles statiques** | liaison : 113 erreurs, identiques à L1/L2, 0 nouvelle ; types observateurs : 160, identiques à L2 ; tables switch : 65, 0 défaut ; manifeste : 36 composants, 0 classe manquante (inchangé) ; ressources : ids inconnus 2 (préexistants) ; assets : 2 noms préexistants (inchangés) ; seulement 7 fichiers modifiés + 3 nouveaux. |
| **Non vérifiable hors appareil** | vérification ART du smali écrit à la main ; `SUPPORT_AUTO_GAMEMODE` / `SUPPORT_VRR` (config projet) ; ALLM + Ultra Speed simultanés (aucun garde-fou vu sur la voie auto, mais non confirmé) ; la faible latence n'est réellement active qu'avec une source HDMI ; délais entre commandes (0,3–0,7 s) choisis sans mesure ; les options VRR/ALLM/HFR/faible latence doivent être affichées sur votre appareil (propriété `jmgo.option.video` non confirmée). |

## 4. Scénarios de test
Journaux : `adb logcat -b crash -c; adb logcat -c` avant, puis `adb logcat -b crash -d` (vide) et `adb logcat -d -s GamingMode AutoRestore`.

a) **Icône** : AI DBL actif, VRR on → la ligne passe grisée mais **cochée** (ON) ; journal « icon: shown as ON (greyed) ». Couper AI DBL à la main (avant) puis VRR on/off → la ligne reste **OFF**. VRR off → AI DBL revient, ligne normale.
b) **Raccourci** : assigner « Gaming mode ON/OFF » à un bouton (liste du sélecteur des boutons). Appui 1 : lire la ligne « after: vrr=1 highRefreshRate=1 allm=1 lowLatencyMode(0x540)=2 level(0x541)=2 » et le toast. Appui 2 : « vrr=0 … allm=0 … mode=0 » et « active(0x40f)=0 ».
c) **AI DBL** : AI DBL actif → appui ON (AI DBL se coupe, icône ON grisée) → appui OFF → AutoRestore « restored (normal command) » ~3 s plus tard.
d) **Départ mixte** : ex. VRR on seul, ou ALLM on seul, puis un appui → doit aller à ON complet ; noter « prelude: » dans le journal si ALLM était refusé sinon.
e) **Redémarrage** : entre ON et OFF → l'état est relu depuis le firmware (rien n'est mémorisé par le raccourci) ; AutoRestore recharge sa mémoire.
f) Si un toast affiche « (partial) » : envoyer la ligne « after: » (valeur refusée par le firmware).
