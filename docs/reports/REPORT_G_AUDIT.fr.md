# G — audit DBL au démarrage et écritures thermiques : **arrêt avant modification**

Base : F1 (testée, référence) — `/workspace/work/G` est une copie **non modifiée** de F1 (commit `943e2e08`) ; aucun APK G n'a été produit. F1, E et tous les livrables sont intacts ; la clé `/workspace/keys/test.jks` est présente. Aucun accès appareil, aucune installation. Les deux points ci-dessous exigent votre décision, comme vous l'avez demandé (« si le chemin de lecture DBL n'existe pas… arrête-toi et explique »).

## SUJET 1 — AI DBL 2.0

### 1. Chemin existant (prouvé, firmware 1.1.31.25 + code F1)
Bouton (Vidéo › AI Dynamic Black 2.0, `VideoPage$onViewCreated$15`) → `BrightnessData.setDynamicBlack` → `BrightnessBean` : `OemDlpBinderClient.set(0x380, 0|1)` (protégé par `PortabilityHardwareGate.allowDlpWrite`) → binder `jmgomiddle-01` → `JmGODlpManagerService.setInternal(0x380)` → `DynamicBlackPolicy.setEnabled(Z)` qui : (a) émet l'événement de liaison `display.dynamicBlack`, (b) `DynamicBlackByDlpPolicy.setEnabled(Z,Z)` → `SharkClient$DisplayClient.setFunctionParam([3, 0|1])` (puce DLP) + mémorise `Settings.System dynamic_black_enabled` + prévient `BlackCurrentPolicy`.

### 2. Commande de lecture : ce qui existe et ce qui n'existe pas
- **Ce que le bouton lit** : `get(0x380)` → `getInternal` → `DynamicBlackPolicy.isEnabled()` = **lecture de `Settings.System dynamic_black_enabled`**, c.-à-d. la valeur *mémorisée*, **pas l'état de la puce**. Cela explique exactement le symptôme : après un redémarrage, la valeur mémorisée reste ON, donc le bouton affiche ON même si la puce n'a jamais reçu `[3,1]`.
- **Lecture réelle DLP** : elle existe *dans le service* (`BaseDisplayPolicy.getDynamicBlackEnable()` : `setFunctionParam([3])` puis `getFunctionParam()[0] > 0`), mais **aucun appelant** n'a été trouvé (hippo, middleware.jar, SystemApi, TvServices) et **aucun index binder** ne l'expose. L'application ne peut donc **pas** lire l'état réel de la puce. Je n'invente ni identifiant ni appel. (Non analysé : l'APK `JmGoOS` de 210 Mo ; il n'a pas de rôle dans le chemin du bouton.)
- Conséquence : **comparer puis corriger seulement en cas d'écart est impossible** ; il faut ré-appliquer l'état voulu au démarrage, sans pouvoir en confirmer l'effet par lecture.

### 3. Pourquoi la puce est éteinte au démarrage (hypothèses, rien n'est prouvé)
- H1 (la plus directe) : `DynamicBlackPolicy` est construite au démarrage du service et, si la valeur mémorisée vaut 1, appelle aussitôt `setEnabled(…)` → `setFunctionParam([3,1])`. Si le démon « shark »/DLP n'est pas prêt, l'appel échoue, **seul un journal est écrit** (`set dynamic black by dlp policy failed`) et **rien n'est réessayé**.
- H2 : les paramètres de fonction de la puce DLP sont perdus lors d'une remise sous tension/initialisation du DLP et personne ne les renvoie.
- H3 écartée par le code : la liaison luminosité (`display.brightness` ≠ 100 → DBL coupé) mémoriserait 0 et le bouton passerait à OFF, ce qui n'est pas votre symptôme.
Statiquement impossible de départager H1/H2 ; la journalisation de l'appareil (`DynamicBlackByDlpPolicy`) le ferait (lecture seule, voir fin).

### 4. Point bloquant : l'écriture existante a des effets de bord
Ré-appliquer par `set(0x380, 1)` redéclenche l'événement `display.dynamicBlack=true`. D'après les résolveurs du firmware (`DynamicBlackByDlpLinkageProfile`, `ApertureWithDynamicByDlpLinkageProfile`) :
- si le mode de luminosité ≠ −1 → **`setBrightnessMode(−1)`** ; puis **`setBrightness(100)`** ;
- si l'ouverture de l'iris est ≥ F/6 (seuil 5,99) → **l'iris est ramené au premier cran = F/2 (position 0)**, ce qui peut déclencher le recalage contre la butée (lien possible avec votre anomalie F/2 : à surveiller, non démontré).
Or vous interdisez de toucher luminosité/iris. Ce n'est donc acceptable que **gardé** : n'écrire que si ces trois effets seraient nuls.

### 5. Correctif proposé (non appliqué) — à valider
Nouveau composant de démarrage (appel unique depuis `App.onCreate`, thread d'arrière-plan, aucune boucle) :
1. Seulement si le processus démarre dans les ~10 min après le démarrage du système.
2. Au plus **2 tentatives**, à ≥ 45 s puis ≥ 120 s après le démarrage système (`elapsedRealtime`), pour laisser le DLP s'initialiser.
3. Garde-fous avant chaque écriture, tous par lectures existantes de Settings+ : valeur mémorisée `get(0x380)==1` (sinon rien : le bouton décide, et OFF n'est pas ré-écrit) ; luminosité `get(0x200)==100` ; mode `get(0x64)==−1` ; iris `get(0x213)<6`. Si une condition manque : **aucune écriture**, journal `JMGO_DBL_SYNC skip:<raison>`.
4. Écriture : `set(0x380, 1)` uniquement (le chemin déjà prévu). Les conditions rendent les effets de la liaison nuls (déjà 100 %, mode −1, iris < F/6).
5. Journaux sans donnée sensible (valeurs lues, raison de saut, résultat du `set`).
Limites à accepter : pas de lecture de l'état réel ⇒ **écriture non vérifiable** ; si le DLP n'est pas prêt à 45/120 s, l'effet est perdu ; un redémarrage ultérieur du DLP en cours d'usage n'est pas couvert ; si le bouton est ON mais que la luminosité n'est pas déjà à 100 (par exemple limitée par le firmware), on **ne ré-applique pas** (c'est volontaire).
**Vérification visuelle côté vous** : après un redémarrage, attendre ~2–3 min puis constater l'effet DBL sur une scène sombre bouton ON ; aucun moyen sans appareil de confirmer l'état puce.

## SUJET 2 — Température et ventilateur : audit (lecture du code F1)

### Ce que l'application fait AUJOURD'HUI (preuve)
**Aucune écriture de seuil, courbe, profil de refroidissement, mode silencieux/performance, ni de limite de luminosité thermique n'a été trouvée.** Aucune écriture sysfs (les chemins `/sys/...` du mod sont lus par `FileReader`/`FileInputStream`), aucune `SystemProperties.set`/`Settings put` thermique, aucun `exec` thermique (`exec`/`ProcessBuilder` : Bluetooth, ADB, Ethernet seulement). Je ne présume pas qu'elle est la cause de l'alerte : rien n'indique qu'elle écrit de façon autonome des paramètres thermiques.

**Écritures liées au ventilateur (2, toutes originales JMGO, toutes déclenchées par l'utilisateur) :**
| Écriture | Index firmware | Fichiers/lignes (arbre F1) | Origine | Visible sur votre firmware ? |
|---|---|---|---|---|
| Niveau de ventilateur | `0x70 DLP_INDEX_FAN_LEVEL` | `FanBean.setFanLevel` (l.106) ← `FanData.changeFanLevel` (l.142) ← `FanCfg$onViewCreated$2` (l.143, clic) ; `AdvancedData.setFanLevel` (l.1194) ← `AdvancedLiveData` (l.566) | **Original JMGO** | Entrée « fan » de Avancé conditionnée par le jeton `fan` de `jmgo.option.advance` ; le firmware analysé n'a pas ce jeton (masqué, à vérifier sur appareil) |
| Dépoussiérage « one-click dust removal » | `0x12b INDEX_FAN_DUST_OUT_MODE` | `GeneralBean.setDustRemoval` (l.434) ← `GeneralData` (l.517) ← page Général (`GeneralPage$onViewCreated$21`) | **Original JMGO** | Jeton `ocdr` présent dans `jmgo.option.general` du firmware → **probablement visible** |
Aucune écriture ventilateur/thermique n'est ajoutée par le mod (classes `recovery` / `io.github.jmgotemp` : zéro appel à `FanBean/FanData`, `fanSet*`, ni à ces index).

**Écritures de luminosité/iris (hors température, mais à votre liste « limites de luminosité ») :** toutes à l'initiative de l'utilisateur, sans écriture de plafond : `LightBean` (0x200, 0x64, 0xdf), `ProjectionData`, `ApertureAdjustBean` (0x213), `QuickActionExecutor.stepBrightness/stepAperture`, `SmartLightController` (pas luminosité + iris), `ExtendedBrightness3794` (assombrissement logiciel + minimum d'usine), `LaserBrightnessZero` (descend vers le minimum ; refuse si DBL actif), `LaserIdleController`. Les plafonds sont appliqués par le service du firmware (résolveurs ouverture/luminosité), non modifiés.

**Lectures (toutes sans effet de bord)** : `io.github.jmgotemp.Monitor` lit `/sys/class/thermal/*`, `/sys/class/jmgo_fan/tachometer`, `/sys/class/jmgo_dlp/*`, `/proc/stat`, fréquences CPU, et `getInt/getArray/getString` du service DLP ; aucune ouverture en écriture dans le paquet. Fréquence : **historique de fond toutes les 5 s** (archive 7 jours) tant que la surveillance est active — ce n'est pas excessif pour des lectures locales, mais c'est un sondage permanent que je peux espacer si vous le souhaitez (non modifié).

### Ce que je propose (non appliqué) et pourquoi je m'arrête
- Option A (recommandée par prudence minimale) : **ne rien retirer** ; l'application n'écrit aucun paramètre thermique de façon autonome, seulement sur action explicite de l'utilisateur dans deux écrans d'origine.
- Option B : neutraliser les deux écritures (le setter ne fait plus rien et l'écran affiche seulement la valeur lue). Conséquences : **perte de la fonction « dust removal »** (visible) et impossibilité de **remettre le ventilateur à un niveau** via l'application si une valeur manuelle avait été laissée auparavant ; aucune protection thermique n'est touchée dans les deux cas.
- Je n'ai touché à aucune protection thermique/alerte du firmware ni à un seuil. Après une éventuelle option B, la preuve statique serait : recherche des index `0x70`/`0x12b` et des noms `fanSet*` = 0 appel ; liste des écritures restantes = luminosité/iris ci-dessus (non thermiques).

## Décisions à prendre avant que je construise G
1. **DBL** : approuvez-vous le correctif gardé du §5 (2 écritures max, conditions de luminosité 100 / mode −1 / iris < F/6) en sachant qu'aucune lecture de l'état réel n'est possible ?
2. **Ventilateur** : A (aucun retrait) ou B (neutraliser dust-removal et niveau de ventilateur) ?
3. Souhaitez-vous espacer l'historique de fond de JMGO Temp (5 s → 30 s) ?

## Test de lecture seule qui départagerait H1/H2 (par vos moyens)
`logcat -d` filtré sur `DynamicBlackByDlpPolicy` et `set dynamic black by dlp policy failed` juste après un démarrage : présence = H1 (appel trop tôt) ; absence avec DBL éteint = H2. Ne pas utiliser `logcat -c`.
