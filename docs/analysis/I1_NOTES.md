# I1 — notes de progression (reprise après interruption)
Base: copie /workspace/work/I1 de /workspace/work/F (F1, commit 943e2e08). Réf.: OLDd (8.1.987), NEW (8.1.1158), BASE (beta), F (F1).
Décisions: iris dynamique EXCLU; JMGO Temp affichage DMD [1]/[2] si >=3 valeurs; exclus: empilement d'images, A2DP sink; ports gated: global dimming, portrait, 4K120, anti-moiré, ktcp.
Méthode: fusion 3 voies symbolique (ids de ressources -> @@type/name@@), outil /workspace/work/merge/port.py.
## Progression
- [ ] mesure des conflits
- [x] mesure: 1352 classes JMGO-modifiées: 1251 F==OLD (prendre NEW), 78 fusion propre, 23 conflits (liste /workspace/work/merge/conflicts.json). Outil: merge/port.py (norm/denorm ids).
Plan: (1) ressources + public.xml (nouveaux ids F1), (2) smali fusionné + nouvelles classes en smali_classes4, (3) manifeste (+AiLocationAgreementActivity, +OpenClientService; PAS a2dp), (4) exclusions: a2dpsink (classes+appel App), ImageOverlayData inerte (isAppInstalled=false), DAper = garder versions F (ApertureAdjustBean/Data/Cfg+lambdas), LightCfg70 sans hunks dAper, (5) JMGO Temp DMD [1]/[2], (6) textes EN, version 3837 (I1), build+signe.
Conflits: GeneralPage(42), LifecycleDialog, DashboardService*, DashboardDialog*, Bluetooth*, System* => garder F (à signaler), App/VideoPage/LightCfg70/SystemUtil => main.
- [x] res: fusionnées dans I1 (public.xml +249 ids, strings EN ajoutées, layout guide). Prochain: step2_smali.py (merge/port.py)
- [x] step2_smali.py exécuté: 1246 take NEW, 78 merged, 289 nouvelles classes (smali_classes4), 24 gardées F. A faire à la main: App, VideoPage, LightCfg70, SystemUtil; puis exclusions, manifeste, JMGO Temp, build
- [x] step3_hand: VideoPage(ours hook), SystemUtil(both), App(+initOpenSDK, sans a2dp); LightCfg70 gardée F (contraste auto NON porté: conflit ambigu)
- [x] manifeste (+AiLocationAgreementActivity, pas OpenClientService), ImageOverlayData inerte
- [x] JMGO Temp: Monitor.dmdShutdown/dmdDerate (affichage seul)
- [x] 1er build I1 OK (I1_unsigned.apk, vc 3837). Prochain: contrôle de liaison smali, signature, patchs, rapport
- [x] I1 construit+signé (vc 3837), linkcheck OK. Reste: patchs par thèmes, SHA256SUMS, rapport, checklist
- [x] ProjectionPage24 fusionnée; patchs 90/91/92 régénérés; APK final reconstruit
