# L13 — Gaming mode avec AI DBL (APK 3864)
APK /workspace/out/JMGO_SettingsPlus_L13.apk — SHA-256 8463e5cc0f2d7cb04efcbd89f263433686be44d25cdd69843555662b1e93aaf3 — même paquet/certificat (b05da421…543e). Diff : scripts/L13/L13.diff + GamingDbl.java. L11/L12 intacts.

## 1. « system debug is not open » (lecture seule, rien ouvert)
`DumpHippo.dump` lit la propriété en lecture seule `ro.boot.system_debug` et exige 1. C'est un drapeau de sécurité JMGO (« jmgo security control policy », init.jmgo.rc) fourni au démarrage par le chargeur d'amorçage (stockage `system_debug`), qui active `persist.vendor.adb.shell`/console. Le firmware ne l'écrit que pour le remettre à 0 : `OtherDevicePolicy.masterClear()` (réinitialisation d'usine) → `enableJmgoSecure()` écrit `system_debug=0`. Aucun réglage, séquence de touches ni propriété modifiable depuis l'interface ou adb shell n'existe dans le code lu ; l'ouvrir suppose un outil/atelier JMGO et un redémarrage. Pas sûr et pas sans effet durable (flag persistant, ouvre aussi le débogage système/console, `call set` écrit des index DLP bruts). Non ouvert, non contourné.

## 2. Contraste Auto de L12 (cause probable)
`GamingContrast.on` s'abstenait si : AI DBL (0x380) = 1, iris = 1, mode office overlap, ou état illisible, après seulement ≈ 0,5 s. Cause la plus probable : la lecture de 0x380 (`Settings.System dynamic_black_enabled`, mise à zéro par la politique quand l'événement haute fréquence est traité) valait encore 1 juste après l'écriture de la haute fréquence, ou l'iris était actif (réglage habituel avec AI DBL). Ligne à chercher : `adb logcat -d -s GamingMode | grep "ContrastAuto: "` (« skip: AI DBL 2.0 is on » ou « dynamic iris is on »). Non prouvé sans le journal. Plus appliqué en L13 (retrait demandé).

## 3. Changements L13 (par rapport à L12)
- Gaming mode : retour au code de L11 (4 lignes d'accroche ajoutées seulement), Contraste Auto retiré. Correctif ventilateur de L12 conservé.
- AI DBL en dernier (`GamingDbl`) : mémorise l'état d'avant (AI DBL et AutoRestore) ; après VRR, ALLM, faible latence et haute fréquence, attend 2,5 s, vérifie les exclusions gardées (overlap, iris, Contraste Auto), écrit AI DBL comme l'interrupteur (BrightnessData.setDynamicBlack(1) + AutoRestore.userSet(1)), attend 1,2 s et journalise la relecture (valeur mémorisée, pas une preuve).
- Réapplication : observateur sur `dynamic_black_enabled` (événementiel, sans boucle) ; un événement qui coupe AI DBL déclenche, après 2,5 s de temporisation (regroupement), une vérification : arrêt si vous avez coupé AI DBL vous-même (want=0) ou si une exclusion s'applique ; au plus 3 réapplications par 10 min, au moins 20 s entre deux écritures, un seul écrivain (verrou) ; au-delà, abandon jusqu'à la prochaine bascule.
- OFF : arrêt de l'observateur avant la séquence OFF actuelle ; ensuite, si AI DBL était éteint avant le Gaming mode et que Gaming mode l'a allumé, il est remis à off ; s'il était on, il reste on (AutoRestore comme aujourd'hui).
- Refus VRR/haute fréquence retiré : grisage de la page Video (`setAIBlack2Status` ne dépend plus que de office overlap) et commande MQTT `ai_dbl`. Exclusions iris/Contraste Auto/overlap inchangées. Aucun menu. Minimum laser : non touché.
- Journaux `adb logcat -s GamingMode` (préfixe « AI DBL: ») : begin, on (attente), état avant écriture, write(...) + relecture + durée, event (déjà actif / coupé par l'utilisateur / exclusion / limite de cadence / réapplication n/3), stop, restore.

## Contrôles
Liaison 113 (0 nouvelle), types 160 (0), manifeste 36 composants/0 manquant, permissions identiques à L12, switch 65/0, ressources 2 et assets 2 préexistants. Compilé et signé. Non vérifiable hors appareil : ART, effet visuel à 120 Hz (pompage/scintillement), comportement du firmware si un événement haute fréquence se répète.

## Test à faire
1. Gaming mode ON (touche ou MQTT) : `adb logcat -d -s GamingMode | grep "AI DBL"` ; AI DBL affiché ON ; juger l'image 10–15 min à 120 Hz (scène sombre) : scintillement/« pompage » → revenir à L12.
2. Changer ALLM/faible latence pendant le Gaming mode : lignes « event … ».
3. Gaming mode OFF : AI DBL revient à l'état d'avant (testez avec AI DBL éteint puis allumé avant).
Retour arrière : réinstaller JMGO_SettingsPlus_L12.apk par-dessus (même clé).
