# Variante D — correctif du clavier de ville (météo)

Base : C (validée par vous). D n'est pas encore testée sur le projecteur.

## Bug et correction
- Symptôme : « Clear » et la touche de validation écrivaient leur libellé dans le champ.
- Cause démontrée : `WeatherCityKeyboard.key()` utilise un `switch` sur chaînes compilé en `hashCode` (`sparse-switch`). La traduction a changé les chaînes comparées par `equals` (« Clear », « Space », « Find ») mais pas les hash de la table, qui correspondaient encore aux anciens mots russes. Aucune touche d'action ne correspondait donc, et le libellé était inséré comme texte. La touche « Space » était touchée de la même façon.
- Correction : recalcul de 3 hash dans la table (patch de 3 lignes, `30-D-weather-keyboard.patch`). `⌫` et `RU / EN` n'étaient pas concernées. Le fournisseur météo et l'API sont inchangés.

## Portée du contrôle (formulation précise)
- J'ai scanné tout le Smali (`scripts/scan_sswitch.py`) à la recherche de `switch` sur chaînes dont les hash ne correspondent plus aux chaînes comparées, et comparé le résultat à l'APK d'origine.
- **Ce scan n'a trouvé aucun autre `switch` sur chaînes cassé par la traduction** : les 3 écarts introduits par la traduction étaient ceux du clavier météo (corrigés dans D).
- Cela ne prouve pas l'absence d'autre défaut de traduction. Limites du scan :
  - il ne vérifie que les `sparse-switch` de chaînes, avec une extraction heuristique par motif Smali (80 faux positifs déjà présents dans l'original ont été écartés par comparaison, sans les analyser un par un) ;
  - il ne couvre pas les comparaisons faites par d'autres moyens (`equals` en chaîne, `startsWith`, `contains`, clés de préférences, textes comparés à des textes du système) ;
  - j'avais laissé volontairement non traduites des chaînes comparées au texte du système stock (voir REPORT.fr.md) ;
  - rien n'a été exécuté sur matériel.

## Fichiers
`JMGO_SettingsPlus_v1.18_beta_D-testsigned.apk`, `…_D-unsigned.apk`, `30-D-weather-keyboard.patch`, `scripts/build_D.sh`, `scripts/scan_sswitch.py`, `SHA256SUMS`. Signature : même clé de test que A et C (`/workspace/keys/test.jks`). Les identifiants de ressources sont identiques à l'original.

## Aucune activation
Aucune fonction n'a été activée, aucun envoi de diagnostic n'a été déclenché, les protections matérielles (`PortabilityHardwareGate`) sont intactes. Pas de variante E tant que vous n'avez pas choisi.
