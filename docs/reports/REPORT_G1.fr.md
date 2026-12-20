# G1 — DBL réappliqué au démarrage (gardé) + JMGO Temp à 30 s

Version : `JMGO Settings+ v1.18 beta-G1` (versionCode 3834 ; F1 = 3833). Base : F1 (commit `943e2e08`), copie `/workspace/work/G`. **F1, E et tous les livrables antérieurs sont intacts** (`SHA256SUMS` vérifié avant mise à jour). Même clé de test (`/workspace/keys/test.jks`, certificat `b05da421…543e`). Firmware supposé 1.1.31.25. **G1 n'a pas été testée sur le projecteur.**

## Journal des changements (patch `60-G1-dbl-boot-sync.patch`, 6 fichiers)
1. **Nouveau `DblBootSync`** (appelé une fois par `App.onCreate`, thread daemon, pas de boucle) :
   - uniquement sur `Build.MODEL == KD11CN` et si le processus démarre dans les 10 min après le démarrage du système ;
   - **2 tentatives au plus**, à ≥ 45 s puis ≥ 120 s d'uptime ;
   - avant chaque écriture, 4 lectures existantes de Settings+ : valeur mémorisée `get(0x380)==1` ; luminosité `get(0x200)==100` ; mode `get(0x64)==−1` ; engrenage d'iris `get(0x213)` compris entre 1 et 5 (donc **strictement inférieur à F/6**). Si une condition manque : **aucune écriture** et journal ;
   - unique écriture : `OemDlpBinderClient.set(0x380, 1)` (le chemin déjà prévu par le bouton, protégé par `PortabilityHardwareGate`) ;
   - journaux `JMGO_DBL_SYNC` : valeurs lues, raison du saut, résultat du `set`. Aucune donnée sensible. Le bouton reste seul maître de l'état (rien n'est ré-écrit si la valeur mémorisée est 0).
2. **JMGO Temp : cadence de fond 5 s → 30 s**, toujours en lecture seule (`JmgoTempTelemetryKeeper$1` et boucle de `Monitor` ; textes d'information mis à jour). La cadence en direct (1 s quand l'écran JMGO Temp est ouvert) n'est pas changée.
3. Numéro de version 3834 / `-G1`.
Ventilateur : **option A, rien n'est retiré ni modifié.**

## Vérifié dans le code (statique)
- Écritures liées au ventilateur : exactement celles de l'audit (originales JMGO, sur action utilisateur) `0x70` (`FanBean.setFanLevel`, `AdvancedData.setFanLevel`) et `0x12b` (`GeneralBean.setDustRemoval`). Liste complète : `AUDIT_thermal_writes_G1.txt`. Aucune écriture sysfs/propriété/exec thermique ; `io.github.jmgotemp`, tableau de bord, `Laser*` et `DblBootSync` n'ouvrent aucun fichier en écriture ni ne lancent de processus.
- `DblBootSync` ne contient qu'un seul `set(II)Z`, sur l'index `0x380`.
- Les seuils de garde reprennent les conditions des résolveurs du firmware (`display.dynamicBlack` ⇒ mode −1, luminosité 100 ; iris ≥ F/6 ⇒ retour à F/2) : avec ces gardes la liaison n'a, en théorie, rien à modifier.
- Aucune différence de ressources avec F1 ; le patch s'applique sur F1 et reproduit exactement G.

## Compilé
apktool 3.0.3 (reconstruction forcée) ; zipalign ; apksigner v1/v2/v3 ; même certificat que F1 ; APK ré-décodé : `DblBootSync` présent, appel dans `App.onCreate` présent, intervalle 30 s présent.
(Remarque : une première construction avait réutilisé un cache et gardé le numéro de version F1 ; elle a été détectée et refaite avec `-f` — les empreintes ci-dessous sont celles de la bonne.)

## À tester sur appareil (rien n'a été confirmé)
- Le correctif DBL n'a **aucune lecture de l'état réel de la puce** : l'effet est non vérifiable par l'application ; il dépend du DLP prêt à 45/120 s (hypothèses H1/H2 du rapport précédent).
- Si le bouton est ON mais la luminosité n'est pas à 100 (par exemple limitée par le firmware) ou si le mode ≠ −1 ou l'iris ≥ F/6, **aucune écriture n'a lieu** (voulu) : le DBL peut alors rester éteint.
- Un redémarrage du DLP en cours d'usage n'est pas couvert.

## Checklist de test
1. Mettre le DBL sur ON dans Vidéo › AI Dynamic Black 2.0 (luminosité 100, iris < F/6) ; redémarrer le projecteur.
2. Attendre 2 à 3 minutes sans toucher aux réglages ; sur une scène sombre, constater visuellement si le DBL agit (bouton resté ON).
3. Vérifier que luminosité, mode de luminosité et iris sont inchangés après le démarrage.
4. (Optionnel, lecture seule) `logcat -d` filtré sur `JMGO_DBL_SYNC` : doit montrer `scheduled…`, puis deux lignes `attempt=1/2 … write ok=true` (ou la raison du saut). Ne pas utiliser `logcat -c`.
5. Refaire le test avec le bouton OFF : les journaux doivent indiquer `stored=0 … skip` et aucune écriture.
6. Ouvrir JMGO Temp : les lectures s'affichent normalement ; l'historique de fond avance toutes les 30 s.
7. Contrôler que F1 reste intacte pour un retour arrière (versionCode 3833 < 3834 : réinstallation avec downgrade).

## Fichiers
`JMGO_SettingsPlus_v1.18_beta-G1-unsigned.apk`, `…-G1-testsigned.apk`, `60-G1-dbl-boot-sync.patch` (depuis F1), `scripts/build_G1.sh`, `AUDIT_thermal_writes_G1.txt`, `SHA256SUMS`, `REPORT_G1.fr.md`, `REPORT_G_AUDIT.fr.md` (audit préalable).
