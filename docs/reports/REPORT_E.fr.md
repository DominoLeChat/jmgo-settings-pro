# Variante E (base D) — Color Range ; recherche HLG ; heure du menu compact

D, C, A, B inchangées (SHA256 conservés). Signature : même clé de test (`/workspace/keys/test.jks`). **E n'est pas testée sur le projecteur.**

## 1. Color Range — fait (preuves statiques)
- Cause du masquage : `ConfigParseKt.parseColorRangeEnable()` (propriété `jmgo.enable.colorRange`, défaut faux) alimente `SignalPage.colorRangeEnable` (item créé dynamiquement), `SignalAdvCfg.colorRangeEnable` (item masqué via `hide`) et `SignalModule$checkSupport$1` (item mis en `GONE`). Trois variantes d'écran Signal : j'ai levé le verrou dans les trois, car je ne sais pas laquelle votre firmware affiche.
- Changement (patch `40-E-colorrange.patch`, 3 fichiers) : le booléen vaut toujours vrai dans `SignalPage` et `SignalAdvCfg` ; le masquage est sauté dans `SignalModule`. Les handlers existants (`ColorRangeCfg`, `ColorRangeData`, `ColorBean`) sont réutilisés tels quels.
- Chemin des valeurs (backend réel = `SafePictureManagerImpl`, binder OEM) : lecture `getTvValue(0x400)`, écriture `setTvValue(0x18, v, -1)`. Radio → valeur : Auto = 2, level1 = 0, level2 = 1 ; état affiché : 0 → level1, 1 → level2, tout autre (y compris échec de lecture) → Auto. Backends JmGO/Costar/Sys du code : non instanciés.
- Aucune écriture automatique : seuls les clics radio (`ColorRangeCfg$onViewCreated$1`) appellent `setColorRange` ; l'affichage de l'item ne change pas le réglage courant. Retour à Auto = sélectionner « Auto » (valeur 2).
- Libellés : je n'ai rien renommé. Les chaînes d'origine du constructeur sont déjà « 0-255 » (level1) et « 16-235 » (level2) ; **la correspondance exacte entre ces libellés, les valeurs 0/1 et le signal réel n'est pas prouvée par l'APK** (décidée par le service OEM). Si vous préférez « Level 1 / Level 2 » tant que ce n'est pas vérifié, c'est un changement de deux chaînes.
- Les jetons `level1,level2,auto` de `jmgo.mode.colorRange` (défaut : les trois) continuent de filtrer chaque choix. Une autre entrée « clrrange » existe dans l'ajustement d'image (`PictureAdjustCfg70`, jeton `jmgo.mode.pictureUser`), non modifiée.
- À tester sur matériel : l'item apparaît dans Signal ; la valeur courante affichée correspond à l'état réel ; passer à level1/level2 puis revenir à Auto ; effet visible sur noirs/blancs avec une source test ; état conservé après redémarrage.

## 2. HLG — rien à exposer (recherche statique)
- Simple mention/capacité : `DolbyVisionCapabilities` lit `Display.getHdrCapabilities()` et affiche « HLG: oui/non » (type 3) dans le diagnostic Dolby Vision. C'est une déclaration de capacité de l'écran, pas un réglage.
- Format détecté : aucun lecteur actif. `ConstValDef` déclare `ID_HDRSTATUS` (0x28/0x410), mais le backend actif (`SafePictureManagerImpl.getHdrStatus/setHdrMode/…TmoLevel`) renvoie 0/no-op ; `JmGoOSApiImpl.getHdr` appelle une classe middleware absente de l'APK et n'est pas dans le chemin du menu.
- Gestion/sélection : les réglages HDR actifs sont des niveaux de mappage (Auto/High/Medium/Low/Off) via `HdrBean.setHdr` (`setTvValue(0x11, …)`, lecture 0x3f9) et un niveau de tone-mapping (`HdrToneMappingCfg`, `parseTmoSupport`). Aucune valeur ni option nommée HLG.
- Conclusion : aucune option manuelle HLG avec chemin fonctionnel dans cet APK ; rien n'a été créé. Cela ne prouve pas l'absence de prise en charge dans le firmware (détection/auto-gestion côté système possibles).

## 3. Heure du menu compact — NON traité, information manquante
- Le message qui décrivait cette demande ne m'est pas parvenu et je ne l'ai pas devinée. Constat : la seule horloge de l'APK est celle du tableau de bord (`dialog_dashboard`, `SkinTextClock`), déjà configurée `format12Hour="HH:mm"` et `format24Hour="HH:mm"` (pas de AM/PM). Le « menu compact » (`RemoteCompactPicker`/`Settings605CompactBridge`) ne contient aucun code d'heure. Si l'heure fautive est ailleurs (menu système hors de cet APK, autre écran), je ne peux pas la corriger ici.
- Merci de préciser : l'écran exact, ce qui s'affiche (ex. « 3:05 PM »), et idéalement une capture.

## Contrôles
XML/Smali : 3 fichiers Smali modifiés (booléen forcé / saut), identifiants de ressources identiques à l'original, `zipalign -c` et `apksigner` OK ; rescan des switch sur chaînes : aucun nouvel écart. Aucune activation autre que Color Range ; météo, traduction, clavier météo, Frame Packing inchangés. Aucun ADB, installation ni accès au projecteur.
