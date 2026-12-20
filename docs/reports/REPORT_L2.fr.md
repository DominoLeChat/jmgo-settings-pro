# L2 — réactivation automatique d'AI Dynamic Black Level 2.0 (rapport court)

APK : `/workspace/out/JMGO_SettingsPlus_L2.apk` — `com.jmgo.setting.clone`, versionCode **3853**, « JMGO Settings+ L2 », même clé que L1/K6 (`b05da421…543e`, v1+v2+v3, aligné).
SHA-256 : `e43cddaaebaf2cf5bc03072f8535b79b983ab2a4d82a32ecf1644c834a641105`
Dossier : `/workspace/work/L2` (L1 intact). Différence avec L1 : 3 classes nouvelles (`AutoRestore`, `AutoRestore$Tick`, `AutoRestore$Set`) + 3 lignes d'appel (App.onCreate et les 2 interrupteurs AI DBL) — `scripts/L2/hooks.diff`.

## 1. Analyse (prouvé par lecture du code app et du firmware 1.1.52.6)

**Qui coupe AI DBL ? Le firmware, pas l'application.** L'app n'écrit 0x380 (AI DBL 2.0) que depuis 2 interrupteurs (page Video, page avancée) via `BrightnessData.setDynamicBlack` → `BrightnessBean` → `ApiDlpManager.set(0x380, v)`. `setAIBlack2Status()` ne fait que griser (setFocusable) et relire l'état.

Chaîne complète (firmware, `hippo`, KD11CN) :
- VRR on : `JmGOTvInputSrcService.setVrrMode` → `JmGOTvSettingService.setAutoHighRefreshRate(1,1)`.
- Mode faible latence / préréglages jeu : `GameModeControl` → `setAutoHighRefreshRate(mHighRefreshRate)`.
- `setAutoHighRefreshRate` émet l'événement `display.highRefreshRate=true` (`LinkageManager`) → `DynamicBlackByDlpLinkageProfile.dynamicBlackHighRefreshRateLinkageResolver` → si AI DBL actif : `DynamicBlackPolicy.setEnabled(false)` → **valeur réellement écrite à 0** (DLP + `Settings.System dynamic_black_enabled`). Ce n'est donc pas un simple grisage.
- Le résolveur ne traite **que `true`** : à la désactivation de VRR/HFR rien ne remet AI DBL. C'est le bug (identique à l'app d'origine).
- Le mode d'image « office overlap » ne coupe pas la valeur : il grise seulement (côté app).

**Interactions firmware**
- Iris dynamique on (`DynamicAperturePolicy.setEnabled(true)`, avec écriture) → AI DBL forcé à on (`autoEnableDynamicBlack`). Iris off → AI DBL forcé à off (`autoDisableDynamicBlack`). `resume()` après veille n'y touche pas.
- VRR on avec iris actif : seul AI DBL est coupé ; l'iris n'écoute pas l'événement `display.dynamicBlack` (`DynamicApertureLinkageProfile` n'écoute que blackCurrent / brightnessMode / pictureMode) → l'iris reste. C'est ce que vous constatez.
- **AI DBL coupé à la main, iris actif** : `display.dynamicBlack=false` → aucun résolveur ne réagit (Contrast Auto et réglage d'ouverture ne réagissent qu'à `true`). Donc **l'iris reste actif, AI DBL reste coupé, rien ne le remet de force**. La réactivation ne contredit rien : un coup manuel = choix « inactif ».
- AI DBL on (par vous ou par L2) : le firmware coupe Contrast Auto, coupe l'anti-arc-en-ciel, force le mode de luminosité normal et la luminosité à 100, et peut ramener l'ouverture statique au premier cran. D'où les garde-fous ci-dessous.

**Autres options qui se coupent seules (non modifiées)** : Contrast Auto (quand AI DBL passe on, ou mode d'image office overlap / mode de luminosité), anti-arc-en-ciel (quand AI DBL passe on), iris dynamique (mode de luminosité 0xe, mode d'image office overlap/standard overlap, courant noir), AI DBL (luminosité ≠ 100, mode de luminosité, ouverture statique trop grande), MEMC (grisé HDMI1/2, comportement officiel), luminosité (limitée par l'ouverture).

## 2. Conception (implémentée)

`AutoRestore` : thread de travail privé, un cycle toutes les 1,5 s (lectures DLP/TV seulement, aucun service, aucune permission nouvelle). Démarré dans `App.onCreate` (processus principal, déjà relancé au boot par les récepteurs existants).

- **Choix utilisateur ≠ état courant.** `want` (0/1/inconnu) est modifié **uniquement** par : un clic sur l'interrupteur AI DBL (2 pages), une activation par l'iris (tant que l'iris reste on), ou l'extinction de l'iris (→ `want=0`, pas de réactivation). Une coupure automatique ne change pas `want`.
- **Coupure automatique reconnue** seulement si AI DBL passe 1→0 sans clic et qu'une condition de blocage est vraie dans les 6 s qui suivent (VRR, haute fréquence, faible latence, office overlap). Toute autre cause (ouverture, luminosité, anti-arc-en-ciel…) → **pas** de réactivation.
- **Réactivation** quand : `want=1`, coupure auto reconnue, **toutes** les conditions levées pendant 2 cycles consécutifs (anti-rebond ≈ 3 s), lecture des conditions réussie. Écriture = la commande normale `BrightnessData.setDynamicBlack(1)` (met aussi l'interface à jour). Vérifiée au cycle suivant, 3 essais max puis abandon.
- **Abandons volontaires** (journalisés) : Contrast Auto activé entre-temps ; luminosité (DLP 0x64/0xdf) modifiée pendant le blocage (AI DBL on la remettrait à 100) ; extinction de l'iris.
- **Persistance** : `SharedPreferences k6_autorestore_v1` (want, auto, derniers états, instantanés) → survit au redémarrage. **Premier démarrage** : `want` inconnu → l'état actuel est pris comme choix, donc aucune réactivation d'une option jamais activée.
- **Déclencheur** : sondage (et non observateur) car VRR / faible latence / HFR sont des valeurs TV sans notification commune ; fonctionne page fermée tant que le processus vit (service d'accessibilité et d'écoute de notifications déjà présents). Choisi pour sa simplicité et son absence de nouveau composant.
- **Périmètre** : AI DBL 2.0 uniquement. Iris dynamique, Contrast Auto, positionnement IA, moteur, lasers, ventilateur, seuils : jamais écrits. Les constantes (index 0x380, conditions) sont isolées ; l'étendre à une autre option demande de dupliquer la machine d'état, rien n'est fait sans votre accord.

## 3. Prouvé / compilé / à tester

| | |
|---|---|
| **Prouvé** (lecture du code) | chaîne VRR/low-latency → `display.highRefreshRate` → coupure écrite à 0 ; absence de résolveur de réactivation ; iris force/coupe AI DBL ; coupure manuelle ne coupe pas l'iris ; seules écritures 0x380 de l'app = 2 interrupteurs. |
| **Compilé** | apktool 3.0.3, zipalign, apksigner v1/v2/v3, même certificat ; décodage de contrôle OK. |
| **Contrôles statiques** | liaison : 113 erreurs = **identiques à L1** (préexistantes, 0 nouvelle) ; types observateurs : 160 = identiques à L1 ; tables switch sur ids : 65, 0 défaut ; manifeste : 36 composants, 0 classe manquante (inchangé) ; ressources/assets inchangés ; classes touchées : seulement 4 fichiers modifiés (3 lignes) + 3 nouveaux. |
| **Non vérifiable hors appareil** | vérification ART du smali écrit à la main ; valeurs exactes lues (VRR=1, AHFR=1, 0x40f=1 pour « actif », 0x3b1=1) déduites du code de l'app ; fiabilité des lectures au démarrage ; le sondage n'existe que tant que le processus vit. |
| **À tester** | scénarios ci-dessous. |

## 4. Scénarios de test (journal : `adb logcat -d -s AutoRestore`)

Avant : `adb logcat -b crash -c; adb logcat -c`. Après : `adb logcat -b crash -d` (doit être vide) puis `adb logcat -d -s AutoRestore`.

a) AI DBL on → VRR on : « went off … looking for a blocking condition » puis « switched off by the firmware because of conditions=1 » → VRR off : ≈3 s après « restored (normal command) » puis « restore verified ».
b) Même chose avec haute fréquence (conditions=2) et faible latence (conditions=4) ; combinés : pas de restauration tant qu'un seul reste actif (le journal ne montre pas « restored » avant la dernière levée).
c) AI DBL coupé à la main → VRR on puis off : « user toggled … no automatic restore pending » et AI DBL reste coupé.
d) Redémarrage entre chaque étape (avec AI DBL coupé auto par VRR, redémarrer, couper VRR) : l'état est rechargé (« started … state loaded ») et la restauration a lieu. Après première installation : « baseline: first run… » et aucune action.
e) Iris : iris on (AI DBL forcé on) → VRR on : DBL se coupe, **l'iris reste** → VRR off : DBL revient. Puis iris off (log « dynamic aperture turned off… no restore ») → VRR on/off : DBL ne revient pas. Aussi : iris actif, AI DBL coupé à la main, VRR on/off : DBL reste coupé et l'iris reste actif.
f) Contrast Auto : après coupure auto de DBL, activer Contrast Auto, lever VRR : « Contrast Auto is on … restore dropped », Contrast Auto inchangé.
g) Luminosité : après coupure auto, changer la luminosité, lever VRR : « brightness settings changed … restore dropped ».

## 5. À savoir
- Comme AI DBL on impose luminosité 100 / mode normal / anti-arc-en-ciel off (comportement firmware identique à un clic manuel), la restauration est abandonnée si vous avez changé la luminosité pendant le blocage ; l'anti-arc-en-ciel n'est pas contrôlé (index non confirmé).
- Si une valeur lue n'a pas la sémantique supposée (ex. faible latence jamais « 1 »), le pire cas est une restauration qui n'a pas lieu (comportement identique à L1), jamais une écriture en plus.
- Ce correctif agit sans interrupteur dédié (c'est la correction d'un bug) ; il ne s'active qu'après un choix ou une coupure automatique constatés. Dites-moi si vous voulez un interrupteur OFF par défaut.
