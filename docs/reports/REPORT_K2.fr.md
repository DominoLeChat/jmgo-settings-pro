# K2 — K1 + fonctions du firmware chinois 1.1.52.6 + mises à jour maîtrisées

APK : `JMGO_SettingsPlus_v1.19_beta-K2-testsigned.apk`, SHA-256 `146bda8cfa610d87e5e1d1345287086f5e0b99eb4a24e4520d39a4b952d8f45f` (non signé : `2c2795bf6336fd7a94fc144fee9fe72dc84c9aac220c77255344ba928a9ceca5`). Paquet `com.jmgo.setting.clone`, versionCode **3842** (K1 : 3841), **même certificat** (`b05da421…543e`, v1/v2/v3 vérifiés) → installation en mise à jour. Aucun ancien fichier modifié ; arbre de travail `/workspace/work/K2`. **Rien n'a été installé ni testé sur l'appareil.**

## Méthode
Fusion à trois voies (officiel 8.1.987 → 8.1.1158, appliquée sur K1, ids de ressources recalculés par nom) : 1 256 classes reprises telles quelles, 73 fusionnées, 211 nouvelles ; 5 fusions à la main (`VideoPage`, `SystemUtil`, `ProjectionPage24`, `LightCfg70`, plus `App` laissée à K1) ; **18 classes JMGO gardées en version K1** (conflits lourds, hors périmètre) : `GeneralPage`, `LifecycleDialog`, `DashboardDialog` (+2), `DashboardService` (+1), `SystemPage`, `SystemInfoCfg`, `SystemData`, `AudioPage`, `A2dpProfile`, `HidProfile`, `BluetoothLiveData90`, `CeilingModeReceiver`, `ScrollMixView`, `BuildConfig` (leurs évolutions JMGO ne sont pas intégrées). Exclus : A2DP sink, ktcp/Tencent, empilement d'images (classes présentes mais **inertes**). Porte numérique `FwGate` : modèle KD11CN **et** `Build.VERSION.INCREMENTAL ≥ 1.1.52.6` (comparaison par composants).

## Tableau des options
| Option | Classe | Statut | Condition d'affichage | Commande(s) du firmware 1.1.52.6 | Défaut |
|---|---|---|---|---|---|
| HDR taille d'écran / gain, mappage dynamique | A | **portée** (pages officielles `HdrToneMapCfg`, `HdrDynamicMapCfg`, `HdrScreenSizeCfg/GainCfg`; l'ancienne page K1 reste en repli) | jeton `jmgo.option.brightness ∋ sp` **et** FwGate | TV `0x502` (mappage), TV string `0x564` « taille:gain » (60–300 / 5–20) | état du firmware, rien écrit au démarrage |
| Gain d'écran Dolby Vision | A | **portée** (page DV) | FwGate | TV string `0x561` | idem |
| MEMC Extreme Speed | A | **portée** | **FwGate seul** (le jeton `speedMemc` n'existe pas dans 1.1.52.6 : l'entrée est forcée par la version, comme demandé) | DLP `0x3b3` | idem |
| CCT / Duv avancé | A | **portée** | jeton `colortemperture ∋ advanced` (présent) | TV string `0x585`, `AwbCctDuvController` | idem |
| Contrast Auto | B | **portée** | propriété `support_contrast_auto=true` **et** FwGate | DLP `0x3b1` / `0x3b2` | désactivé |
| Iris dynamique | B | **portée, expérimentale** | **FwGate seul** (`support_dynamic_aperture=false` du firmware est ignoré, sur votre demande) ; texte d'avertissement « EXPERIMENTAL » | DLP `0x214` | désactivé |
| Positionnement IA automatique | B | **portée** (écran `AiLocationCfg` + accord de confidentialité) | `support_auto_location_fusion=true` **et** FwGate | DLP `0x3b0` | désactivé |
| Global dimming Dolby | B | **portée mais masquée** | propriété `support_global_dimming` absente **et** index `0x381` absent du service 1.1.52.6 | — | — |
| Mode portrait, 4K@120, anti-moiré 120 Hz | — | non actifs (propriétés/index absents) | — | `0x430` absent | — |
Aucune de ces options n'est activée par l'application : les seules écritures sont dans les gestionnaires d'action de l'utilisateur (vérifié : `changeAutoTrigger`, `setContras`, `setDAper`, `setSpeedMEMC`, `setScreenGain/Size`, `setGlobalDimming`). Rien n'est écrit au premier démarrage ni après mise à jour. **Aucune écriture dans les seuils, protections thermiques, ventilateur, lasers ni valeurs min/max** (les plages 60–300 / 5–20 sont celles du firmware). Tous les index DLP nouveaux utilisés (`0x214`, `0x3b0`, `0x3b1`, `0x3b3`) existent dans `JmGODlpManagerService` de 1.1.52.6 ; `0x381` et `0x430` n'existent pas (options masquées).

## Iris dynamique : ce que fait réellement le firmware 1.1.52.6 (lu dans le code, non testé)
- À l'**activation** (`DynamicAperturePolicy.setEnabled`) : l'iris est ramené au **premier cran** (F/2 = position 0, ce qui peut déclencher un recalage contre la butée), l'événement `display.dynamic_aperture` est émis, puis le firmware **active automatiquement l'AI DBL** (`auto_enable_dynamic_black=true`). À la **désactivation** : il remet un cran et **coupe l'AI DBL** (`auto_disable_dynamic_black=true`).
- Ensuite le moteur est piloté **par le firmware** à chaque mise à jour de luminosité d'image (seuil 3,9 %), moteur 0 seul (objectif, sans capteurs de butée), positions 148 / 100 / 1 selon l'APL (<20, 20–70, >70) ; cadence non bornée par l'application.
- Le firmware **désactive tout seul** l'iris dynamique quand : le mode « courant noir » passe à 2 ; le mode de luminosité devient 14 ; le mode d'image devient « overlap » (office/standard). Et il remet le mode de luminosité à −1 s'il vaut 14 à l'activation.
- Interactions : **AI DBL** (activé avec lui), **Contrast Auto** (le firmware coupe Contrast Auto quand DBL est actif ; Contrast Auto coupe DBL quand on l'active), **global dimming** (absent).
- **Exclusion reproduite dans l'application** : activer l'iris dynamique est refusé tant que Contrast Auto est actif, et activer Contrast Auto est refusé tant que l'iris dynamique est actif (message à l'écran). Contrast Auto/DBL : exclusion mutuelle du firmware conservée (mutex officiel).
- **Contrast Auto** : n'actionne ni l'iris ni un moteur : courbe gamma de compensation de luminosité, saturation basse, « dark enhancement », via le service système `JmGOAutoBrightness` (service de luminosité automatique par lumière ambiante). Classé B par prudence.

## Region Guard (conservé, désactivé par défaut)
- **Rôle** : service VPN local (TUN 10.111.222.x). **Domaines interceptés : uniquement `sorstek.com` et ses sous-domaines.** Les requêtes sont résolues localement vers une passerelle HTTP locale qui répond **« région OK »** (`/microservice-tmu/tmu/regional/v1/check`, `/machine/channel_transregional_check`, `/machine/industry_transregional_check`) pour `gateway.sorstek.com`, `dev.gateway.sorstek.com`, `dev.sorstek.com`, `hy.sorstek.com` et `120.76.102.51:9999`, et **503 pour tout autre appel vers sorstek.com** : les services cloud JMGO sous ce domaine sont indisponibles tant que c'est actif. Une règle Intent Firewall (service OEM) masque l'écran d'avertissement régional `com.jmgo.mtc`.
- **OTA** : le service de mise à jour officiel (`com.jmgo.update` 1.1.711, extrait du firmware) ne contient **aucune référence à sorstek.com** (il utilise holatek.cn / jianguo.tv) → pas bloqué par Region Guard, mais je ne peux pas le prouver pour tous les serveurs.
- **DNS autre** : transmis normalement ; **correction K2** : les requêtes sans rapport avec la région sont maintenant envoyées d'abord aux **serveurs DNS de votre réseau**, et à 1.1.1.1 / 8.8.8.8 seulement en repli (K1 les envoyait toujours à 8.8.8.8/1.1.1.1). Seul le DNS passe par le VPN (routes : 10.111.222.1/3 et 120.76.102.51) ; le reste du trafic ne passe pas par le VPN.
- **Fiabilité** : autorisation VPN demandée par `VpnService.prepare` (écran Android), refus sans plantage (option remise à OFF) ; service **au premier plan avec notification** ; redémarrage au **démarrage** (`BOOT_COMPLETED`, `LOCKED_BOOT_COMPLETED`) **et après mise à jour de l'APK** (`MY_PACKAGE_REPLACED`, ajouté) si l'option est activée ; relance du service (`START_STICKY`) ; les sockets de transfert sont créés par requête, donc la reprise après coupure réseau est automatique pour le DNS.
- **Écran** : dans Général, panneau « Network filter (Region Guard) » : interrupteur, état (actif/inactif, compteurs de DNS interceptés / réponses locales), **explication en anglais** (ajoutée) et **bouton « Stop Region Guard »** (ajouté), bouton vers les réglages VPN toujours actif d'Android.
- **Honnêteté** : « aucune donnée envoyée à l'extérieur » n'est **pas** tenable à la lettre : les autres requêtes DNS quittent l'appareil vers le DNS de votre réseau (comme d'habitude) ; seules celles vers `sorstek.com` restent locales. **Non vérifiable sans l'appareil** : que cela empêche réellement un nouveau blocage régional, la reprise après coupure réseau, la compatibilité avec un autre VPN actif, le comportement de l'IFW sur ce firmware.

## Mises à jour
- **GitHub** : `N3GithubUpdater` remplacé par une coquille vide (`attach`/`attachSystemPage` ne font rien) : plus de vérification, téléchargement, notification ni installation ; classes internes supprimées ; **permission `REQUEST_INSTALL_PACKAGES` et fournisseur de fichiers retirés** du manifeste. Aucun autre accès réseau de l'APK n'installe de code (météo, rapport de diagnostic au développeur, transfert depuis le téléphone qui ne fait qu'écrire un fichier, Region Guard : vérifié par recherche de `PackageInstaller`/`DexClassLoader`/intents d'installation).
- **« Blocage OTA (beta) »** : retiré. Il écrivait la propriété système **`jmgo.update.ota.enable = 0`** (directement ou par `setprop` via le service OEM) et la réappliquait à chaque démarrage : il **empêchait les mises à jour OTA officielles**. Les OTA JMGO ne sont pas touchées. Si vous l'aviez activé avec K1, la propriété revient normalement au redémarrage (non persistante, non vérifié).

## Vérifié / compilé / à tester
- **Prouvé dans le code/outils** : manifeste (34 composants, toutes les classes existent) ; aucune référence aux composants supprimés ; tous les ids de ressources du code sont dans `public.xml` ; 0 méthode/classe d'application manquante (liaison statique) ; hash-switch : 0 régression (23 écarts préexistants identiques à l'original) ; aucun texte cyrillique ni chinois dans les nouveaux écrans (restent des journaux de débogage chinois) ; index DLP utilisés vérifiés dans le firmware.
- **Compilé** : apktool 3.0.3 du premier coup, zipalign, apksigner v1/v2/v3, décodage de contrôle OK.
- **À tester** (rien ne l'a été) : lancement, chaque option ci-dessous, Region Guard, absence de plantage dans les ~1 300 classes reprises de l'officiel.

## Checklist de test
1. Installer par-dessus K1/K : lancement sans plantage.
2. **HDR** : Vidéo › Luminosité avancée › HDR : mappage « Dynamic », réglage de la **taille** (60–300) et du **gain** (0,5–2,0), effet visible en HDR/Dolby Vision.
3. **Dolby Vision** : gain d'écran dans la page Dolby Vision (visible seulement en mode DV).
4. **MEMC Extreme Speed** : entrée Vidéo ; vérifier que la définition passe à 1080p.
5. **CCT/Duv** : Vidéo › Température de couleur › Advanced.
6. **Contrast Auto** (page Luminosité) : activer ; essayer d'activer l'iris dynamique (doit être refusé) ; activer AI DBL (doit couper Contrast Auto).
7. **Iris dynamique (expérimental)** : page Ouverture ; activer **avec prudence** : observer le moteur ; vérifier que l'AI DBL s'allume ; désactiver et vérifier le retour.
8. **Positionnement IA** : Projection › entrée « AI position » ; accord de confidentialité ; déclenchement au déplacement.
9. **Region Guard** : Général › panneau : activer (dialogue VPN), vérifier notification, redémarrer le projecteur (doit redémarrer le service), bouton Stop, refuser la permission (pas de plantage), DNS normal pendant l'activation.
10. Mises à jour : Système › À propos : plus de ligne GitHub ; « Credits » présent ; aucun blocage OTA.
## Procédure adb en cas de plantage (lecture seule)
`adb logcat -d | grep -E "AndroidRuntime|FATAL EXCEPTION|com.jmgo.setting.clone"` ; `adb logcat -d -s AndroidRuntime:E JMGO_N5SUM_UPDATER RegionGuard DynamicAperture ApertureAdjustBean LightBean` ; `adb shell dumpsys package com.jmgo.setting.clone | grep -E "versionCode|versionName"` ; `adb shell getprop ro.build.version.incremental` ; Region Guard : `adb shell dumpsys connectivity | grep -i -A3 vpn` ; `adb shell settings get global always_on_vpn_app`. Ne pas utiliser `logcat -c`.
Fichiers : APK, `K2-1.19-features.patch` (par rapport à l'état K1), `scripts/K2/*`, `SHA256SUMS`, notes `/workspace/work/K2/NOTES.md`.
