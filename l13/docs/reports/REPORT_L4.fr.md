# L4 = L3 + correctif de l'ordre OFF (haute fréquence qui restait à 1)
APK `/workspace/out/JMGO_SettingsPlus_L4.apk`, versionCode 3855, même paquet/clé (`b05da421…543e`). SHA-256 `d97e753db76045e24634e318b5ec801f2505a3ae21a5e07d3974b708f7e739b2`. Seul `GamingMode.doOff` change (`scripts/L4/fix.diff`).

## Diagnostic (prouvé : journal + firmware 1.1.52.6)
- Journal : « before: vrr=1 hfr=1 … » puis « after: vrr=0 hfr=1 allm=0 mode=0 ». La commande OFF de la haute fréquence a été émise (L3 la lançait en premier) mais n'a pas pris.
- Chaîne : `AisrData.changeAutoRate(false)` → `ApiPictureManager.setAutoHighRefreshRate(0)` → firmware `JmGOTvSettingService.setAutoHighRefreshRate(0)` = `(0, ctx=0)`. L'événement `display.highRefreshRate=false` est émis, puis le test : **si le paramètre de sauvegarde vaut 0 et que le VRR vaut 1 → retour immédiat, rien n'est écrit** (ni `jmgo_auto_high_refresh_rate`, ni timing). L3 éteignait la HFR pendant que le VRR était encore actif → refus silencieux ; le VRR off qui suivait ne touche pas la HFR (`GameModeControl.setVrrMode(0)` ne fait que notifier).
- Pas de réactivation par le firmware ou l'application : aucun écouteur ne rallume la HFR sur `false` (le seul résolveur de `display.highRefreshRate` ne traite que `true` et agit sur AI DBL). Cause = refus pour ordre, pas rallumage.

## Correctif
Ordre OFF : **VRR → HFR** → ALLM → mode faible latence 0, puis vérification : si la HFR reste à 1, jusqu'à 3 nouvelles tentatives (VRR remis à 0 si besoin, via les mêmes appels de l'interface, trace « retry: »). Séquence ON inchangée (octet pour octet).

## Prouvé / compilé / à tester
- Prouvé : refus firmware quand VRR=1 ; ordre corrigé conforme ; AutoRestore ne reçoit aucune modification (il réactive AI DBL ≈3 s après que VRR, HFR, faible latence soient tous levés : c'est ce que le correctif débloque).
- Compilé/contrôlé : liaison 113 et types 160 identiques à L3, manifeste, tables switch (65, 0 défaut), ressources, assets inchangés ; seul fichier modifié : `GamingMode.smali` (+ version). Smali non vérifié par ART hors appareil.
- À tester : ON puis OFF ; ligne « after: vrr=0 highRefreshRate=0 allm=0 lowLatencyMode(0x540)=0 », toast « Gaming mode OFF » sans « (partial) », puis « AutoRestore: restored (normal command) » ≈3 s après. Aussi OFF depuis état mixte (HFR seule, VRR seul). Journal : `adb logcat -d -s GamingMode AutoRestore`.
