# I1 — portage de l'officiel 8.1.1158 (firmware 1.1.52.6) dans F1

`JMGO Settings+ v1.18 beta-I1`, versionCode **3837** (F1 3833), paquet `com.jmgo.setting.clone`, **même certificat que F1** (`b05da421…543e`). Base : copie de F1 (commit `943e2e08`, `/workspace/work/I1`). F1, G1, G2, H1, E et leurs livrables sont intacts. **I1 n'est pas testée sur l'appareil** (aucun adb, aucune installation). SHA-256 : testsigned `fc8a71d6f08f9e5b7965c58a37716062029442f914692fb7e2db086acc08c4ed`, unsigned `c7ef036c69516d5a7dca20a2ac3a5e847b9da2656ef191e784e69e5baaa73e0d`.

## Méthode (prouvée par outil)
Fusion à trois voies par classe (ancien officiel 8.1.987 → nouvel officiel 8.1.1158, appliquée sur F1), avec ids de ressources normalisés par nom puis recalculés pour F1. 1 352 classes modifiées par JMGO : 1 246 reprises telles quelles (F1 identique à l'ancien officiel), 78 fusionnées sans conflit, 289 classes nouvelles (dans `smali_classes4`), 4 fusionnées à la main (`App`, `VideoPage`, `SystemUtil`, `ProjectionPage24`, avec vos crochets conservés), 24 gardées en version F1. Ressources : 104 ajoutées, 40 modifiées, 249 nouveaux ids dans `public.xml` (ids des ressources existantes inchangés).

## Ce qui est porté
MEMC Extreme Speed, CCT/Duv avancé, gain et taille d'écran HDR, mappage HDR dynamique, zoom sans perte (libellés), positionnement IA (écran + page de projection fusionnée), textes et libellés (31 chaînes ajoutées en anglais, 8 libellés modifiés traduits, aucune clé technique traduite). Portés avec les **conditions d'accès de l'officiel** (donc masqués sur votre firmware tant que les propriétés manquent) : global dimming, HDMI 4K@120 Hz, anti-moiré 120 Hz, classes ktcp (initialisation gardée par `parseSupportTencentOpenSdk`).
Modifications conservées : traduction, clavier russe et donation retirés, crédits, météo, widgets, Frame Packing, Color Range, JMGO Temp (crochets `SettingsPlusPicture3827`, `LaserIdleController` conservés).
**JMGO Temp** (affichage seul) : si `DMD_TEMPERATURE_CHECK_CONFIG` a au moins 3 valeurs, « arrêt » = [1] (75 °C) et « baisse de luminosité » = [2] (73 °C, nouvelle clé JSON `dmd_derate`, non affichée dans l'écran, à demander si vous la voulez) ; sinon comportement actuel. Aucune écriture, aucune alerte ni seuil modifiés. Les seuils restent appliqués par le firmware (`TemperaturePolicy`/`JmGOSystemCheckThread`).

## Exclus
- **Iris dynamique** : aucun code (versions F1 de `ApertureAdjustBean/Data/Cfg` et lambdas conservées).
- **Empilement d'images** : classes présentes mais rendues inertes (`ImageOverlayData` ne considère jamais le service de synchro installé) ; aucun appel au service signature.
- **A2DP sink** : classes absentes, appel d'initialisation retiré de `App`, composants non déclarés.
- Service `OpenClientService` (ktcp) **non déclaré** dans le manifeste (exposé, inutile sans la propriété) ; permissions `com.jmgo.*` et de diffusion système non ajoutées (niveau signature). Seule activité ajoutée : `AiLocationAgreementActivity`.

## NON fait — à décider avec vous
1. **Contraste auto** : non porté. `LightCfg70` (page Luminosité) est modifiée par JMGO *et* par l'auteur (5 zones en conflit, dont la luminosité étendue/zéro laser) : fusion ambiguë, je n'ai pas deviné. Version F1 conservée.
2. **Entrée mode portrait** (`GeneralPage`, 42 zones en conflit) et **raccourcis** de `DashboardDialog` / `LifecycleDialog` / `DashboardService` : JMGO a modifié ces classes, les conflits avec votre navigation/tableau de bord sont lourds : version F1 conservée (donc entrée portrait absente ; de toute façon `0x430` et la propriété sont absents du firmware).
3. **Réglage « masquer »** par fonction : **non implémenté** (coût). Seules les conditions d'accès de l'officiel (propriétés/jetons du firmware) masquent des entrées ; MEMC, CCT/Duv et HDR gain/taille n'ont pas d'interrupteur propre.
4. Autres classes JMGO gardées en version F1 (conflits hors périmètre) : `A2dpProfile`, `HidProfile`, `BluetoothLiveData90`, `SystemData`, `SystemInfoCfg`, `SystemPage`, `ScrollMixView`, `CeilingModeReceiver`, `AudioPage`, `BuildConfig`.

## Vérifié / compilé / à tester
- **Prouvé dans le code** : aucun conflit résiduel ; contrôle statique de liaison (toute méthode d'une classe de l'application appelée existe, hors `com.jmgo.middleware` fourni par le système) ; ids de ressources de l'APK = ids de `public.xml` = constantes smali (échantillon) ; patchs rejoués sur F1 reproduisent I1 octet pour octet.
- **Compilé** : apktool 3.0.3, zipalign, apksigner v1/v2/v3 ; même certificat que F1 et versionCode supérieur → installable en **mise à jour** par-dessus F1 (non essayé).
- **À tester sur appareil (rien ne l'a été)** : démarrage, toutes les pages Vidéo/Projection/Signal ; apparition (ou non) des nouvelles entrées selon les propriétés réelles ; que chaque fonction portée marche réellement avec le firmware 1.1.52.6 (effet natif de `0x564`/`0x585` non établi) ; absence de plantage dans les 1 300 classes reprises de l'officiel ; JMGO Temp : « arrêt DMD » = 75.

## Checklist manuelle courte
1. Installer I1 par-dessus F1, ouvrir Settings+ : pas de plantage, onglet Général en tête, plus de Support.
2. Vidéo › Avancé : couleur (CCT/Duv « avancé »), luminosité HDR (mappage dynamique, gain/taille d'écran), MEMC : noter les entrées visibles et leur effet.
3. Projection : entrée de positionnement IA / déclenchement auto, zoom (libellé « Lossless Zoom »).
4. Vérifier que Frame Packing, Color Range, météo, widgets (ordre conservé après redémarrage) sont inchangés.
5. JMGO Temp : seuil d'arrêt DMD affiché = 75 °C (et non 7).
6. Si une fonction se comporte mal : noter laquelle, revenir à F1 (APK conservés).
Patchs : `90-I1-a-ressources-textes`, `91-I1-b-portage-officiel`, `92-I1-c-jmgotemp-dmd-affichage` ; script `scripts/build_I1.sh` ; notes de reprise `/workspace/work/I1_NOTES.md`.
