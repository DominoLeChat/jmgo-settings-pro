# K2 — Partie 1 : inventaire (aucun code écrit)

Sources : russe v1.19 (= base de K1), Settings officiel chinois 8.1.1158 (livré avec le firmware **1.1.52.6**) et 8.1.987 (livré avec **1.1.31.25**), K1.
**Contradiction à lever** : votre message dit « mon firmware 1.1.31.25 », mais vous aviez dit plus tôt avoir installé le nouveau. Je donne les deux colonnes.

## Ce qui est masqué dans le russe
- **HDR dynamique + taille d'écran** : présent dans le russe ET dans K1 (classes `HdrScreenControls/HdrScreenParams`), mais **masqué par une condition de version** : `Build.MODEL == "KD11CN"` **et** `Build.VERSION.INCREMENTAL` égal **exactement** à `"1.1.52.6"` (`HdrScreenParams.supported`). Pourquoi : l'auteur n'a validé la fonction que sur ce firmware ; la commande n'existe pas avant.
- Comparaison par références de chaînes (1030 libellés de l'officiel 8.1.987 contre K1) : **aucune autre option du stock n'a été retirée** (seules 2 chaînes inutilisées). Les options « Contraste dynamique / local / statique / partitions IA » de l'onglet luminosité (`PictureBrightSettingsCfg`) sont identiques au stock dans K1 (même code, conditions du stock).
- Autres conditions de l'auteur : texte seul selon la langue (`ru`) ; `FineVolume`, `Dolby MS12`, etc. limités à KD11CN.

## Tableau des options (A = traitement d'image logiciel, B = commande matérielle ou doute → vous demande)
| Option | Russe | Chinois 8.1.1158 | K1 | Clé / appel | Firmware 1.1.31.25 | Firmware 1.1.52.6 | Classe | Effet réel |
|---|---|---|---|---|---|---|---|---|
| HDR mapping Original/Standard/Dynamic | oui | oui | oui | `setTvValue(0x502)`, prop `vendor.jmgo.support.dynamic.tmo=true` | oui | oui | A | niveau de tone mapping |
| **HDR dynamique : taille d'écran + gain** | oui (masqué hors 1.1.52.6) | oui | oui (masqué) | `setTvString(0x564, "taille:gain")` → firmware range `Settings.System hdr_tmo_screen_size/gain` puis paramètre « PanelMax » du TMO | **ABSENT** (aucun gestionnaire de 0x564 : sans effet) | **oui** | A | paramètre du tone mapping HDR dynamique et Dolby Vision ; valeurs : taille **60–300** (pas 10), gain **5–20** (affiché 0,5–2,0). Pas de moteur, laser ni luminosité matérielle |
| Gain d'écran Dolby Vision | non | oui | non | `getTvString/setTvString(0x561)` | ABSENT | oui | A | même principe, pour Dolby Vision |
| MEMC « Extreme Speed » | non | oui | non | DLP index `0x3b3` → `setHighRefreshMemc` | ABSENT | oui | A | MEMC haute vitesse, force 1080p, exclusif avec anti-arc-en-ciel |
| CCT / Duv (couleur avancée) | non | oui | non | jeton `jmgo.option.colortemperture` ∋ `advanced` + TV string `0x585` | ABSENT | oui | A | balance des blancs (valeurs stockées en `Settings.System`) |
| Contraste dynamique / local / statique | oui (stock) | oui | oui | `setDynamicContrast`, `setLocalContrast`, contraste | oui | oui | A | traitement d'image MediaTek |
| **Contrast Auto** (« ContrastAuto », onglet luminosité, nouveau) | non | oui (`LightCfg70`) | non | DLP `0x3b1` (activer) / `0x3b2` (ajuster) → `AutoAdjustContrastPolicy`, prop `vendor.jmgo.support_contrast_auto=true` | ABSENT | oui | **B (doute)** | **n'actionne pas l'iris, pas de moteur, pas de laser** : courbe gamma de compensation de luminosité + saturation basse + « dark enhancement » via le service `autobrightness.server`. Se **coupe automatiquement** si AI DBL est actif ou si le mode de luminosité change (exclusion mutuelle avec AI DBL). Je le classe B car `setBrightnessCompEnable` agit sur la compensation de luminosité de l'afficheur, sans que je puisse prouver qu'il ne touche pas la puissance de source |
| Positionnement IA auto (déclenchement au déplacement) | non | oui | non | DLP `0x3b0` → `MoveDetectorPolicy` | ABSENT | oui | **B** | peut déclencher un recalage de projection (moteurs de focus/trapèze) |
| Iris dynamique | non | oui | non | DLP `0x214` | index présent seulement 1.52.6, mais `support_dynamic_aperture=false` | idem | **B** | moteur 0 de l'iris à positions 148/100/1 sans butée, active/coupe AI DBL, lié au mode de luminosité et au courant noir |
| Global dimming Dolby | non | oui | non | DLP `0x381` | ABSENT | ABSENT | B | restreint luminosité/iris/DBL ; sans backend |
| Mode portrait | non | oui | non | `0x430` | ABSENT | ABSENT | — | sans backend |
| HDMI 4K@120, anti-moiré 120 Hz, ktcp | non | oui | non | propriétés `jmgo.hdmi.support.4k120hz`, `antirainbow_use_third_page`, `support_ktcp_os` | absentes | absentes | A | masquées par l'officiel faute de propriété |
| Empilement d'images, A2DP sink | non | oui | non | permissions signature | — | — | — | exclus (hors périmètre) |
| Zoom sans perte (libellé), textes modifiés | non | oui | partiel | chaînes | — | — | A | texte seulement |

## Réponses ciblées
- **« HDR dynamique avec taille d'écran » sur 1.1.31.25** : **ne peut pas fonctionner** (la commande `0x564` n'existe pas dans ce firmware ; aucun gestionnaire, aucune valeur lue/écrite). Sur 1.1.52.6 elle fonctionne selon le code du firmware : valeurs 60–300 / 5–20.
- **« Contraste dynamique »** : si vous parlez du réglage du stock (`Dynamic contrast`, page Luminosité avancée), il est **déjà dans K1**, classe A, sans iris ni DBL. Si vous parlez de **Contrast Auto** (nouveau, officiel chinois 1.1.52.6), c'est ce que décrit la ligne ci-dessus : traitement gamma/saturation, **ni iris ni DBL activé** (au contraire, il coupe AI DBL).
- Permissions : aucune nouvelle (les appels passent par le client binder déjà utilisé par K1).

## Partie 3 (déjà analysée, rien modifié)
- **Mises à jour GitHub** : `N3GithubUpdater` (vérification, téléchargement, SHA-256, installation via PackageInstaller), appelé depuis `SystemPage`. **Seul** chemin du réseau vers une installation de code (les autres accès : météo Open-Meteo/MET, rapport de diagnostic envoyé au développeur, serveur local de transfert qui n'installe pas). À neutraliser.
- **« Blocage OTA (beta)»** : écrit la propriété système **`jmgo.update.ota.enable`** à 0 (directement ou en exécutant `setprop` par le service OEM `com.jmgo.systemapi`), la **réapplique à chaque démarrage** (`OtaGuardBootReceiver`) → **empêche les mises à jour officielles JMGO** (`com.jmgo.update`). Par défaut désactivé, mais je le **retire** (entrée Général, récepteur de démarrage et code), car il peut bloquer l'OTA.
- **Region Guard** : service **VPN local** (interface TUN, réseau 10.111.222.x) qui **intercepte tout le DNS** de l'appareil (relais 1.1.1.1/8.8.8.8) et **répond localement, avec de fausses réponses « région OK »**, aux requêtes de contrôle régional du cloud JMGO (domaines `*.sorstek.com` : `…/channel_transregional_check`, `…/regional/v1/check`) ; un module associé (`RegionalWarningController`) bloque l'écran d'avertissement régional `com.jmgo.mtc` par une règle d'Intent Firewall via le service OEM. Effet : contourner le verrou/avertissement « appareil hors de sa région d'achat » pour les fonctions cloud JMGO ; contrepartie : tout le DNS passe par l'application, et les réponses sont simulées. **Par défaut déjà désactivé** (`region_guard_enabled=false`, consentement VPN requis). Intérêt pour vous : seulement si JMGO affiche un avertissement ou bloque le cloud à cause de la région (vous êtes en France). Je le **laisse présent mais désactivé par défaut**, sauf avis contraire.

## Décisions dont j'ai besoin avant de coder
1. **Quel firmware est installé** (1.1.31.25 ou 1.1.52.6) ? Si 1.1.31.25 : aucune fonction du chinois 1.1.52.6 ne marche (classe A comprise) ; je les porterais alors « dormantes » (visibles seulement si le firmware ≥ 1.1.52.6) ou je ne porte rien.
2. **Classe A à porter** (sur firmware ≥ 1.1.52.6) : HDR taille/gain (condition de version assouplie : ≥ 1.1.52.6 au lieu de « = »), gain d'écran Dolby Vision, MEMC Extreme Speed, CCT/Duv. OK ?
3. **Classe B (pas sans votre accord)** : Contrast Auto, positionnement IA automatique, iris dynamique, global dimming : je ne les porte pas, sauf accord explicite.
4. Region Guard : le garder (désactivé par défaut) ou le retirer ?
