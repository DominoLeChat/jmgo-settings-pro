# L11 — restauration du mode 3D « Frame Packing (Blu-ray 3D) »

APK : JMGO_SettingsPlus_L11.apk — versionCode 3862 — SHA-256 38f45e93dadb21ae8f6d2f58d985a1cbd8c68e2e889e030ac28fdfe49fe041a5
Diff : scripts/L11/L11.diff (3 smali + 7 fichiers strings + apktool.yml).

## Variante C (patch 20-C-frame-packing.patch, base 1.18)
1. checkSupport : l'entrée item_mode_blue_ray n'est plus masquée selon jmgo.option.3dpage.
2. onViewCreated : plus de verrou de focus sur l'entrée quand aucun signal FP (isHdmiPlayingBlueRay3D) n'est détecté ; le verrou TB/SBS en présence d'un signal FP est conservé.
3. ThreeDBean / ThreeDData : mémorise le refus du service OEM et affiche un toast si AUTO est refusé.
4. Libellé three_dimension_mode_blue_ray = « Frame Packing (Blu-ray 3D) ».
Le patch 02-B ne fait que le libellé ; D à I1 (1.18) contiennent C.

## Première version fautive : K (v1.19)
| Version | ThreeDimensionNewCfg | libellé |
|---|---|---|
| A, B | sans C | B : renommé |
| C, D, E, F1, G1, G2, H1, I1 (1.18) | correctif C présent | Frame Packing (Blu-ray 3D) |
| K, K2…K6, L1…L10 (1.19) | correctif absent | Blu-ray 3D |
K a été reconstruit à partir de l'APK russe v1.19, et le portage de la liste des correctifs C n'a pas été refait ; K2 à K6 ne modifient que d'autres parties de la page. Rien ne l'a écrasé : il n'a jamais été porté. Les versions L1 à L10 sont identiques à K pour ce fichier (md5 21d767c9).
Remarque : le libellé testé de la variante C est « Frame Packing (Blu-ray 3D) » (avec parenthèses), repris tel quel.

## Réapplication sur L10
Vérifié sur le code 1.19 : mêmes méthodes (checkSupport, onViewCreated), mêmes champs (modeBlueRay), mêmes signatures ThreeDBean.isHdmiPlayingBlueRay3D et ThreeDData.setThreeDimension, registres identiques. La partie smali s'applique sans rejet ; les chaînes ont été modifiées par sed sur les 7 fichiers existants (le patch ne s'appliquait pas tel quel : numéros de ligne changés ; values-ru n'a plus cette clé).

## Contrôle explicite sur le dex décodé
- Après `contains "blue"`, saut direct (goto) : le `hide(modeBlueRay)` n'est plus exécuté (jmgo.option.3dpage levée).
- Dans onViewCreated, sans signal FP, saut direct vers checkSupport : plus de `setFocusable(false)` sur modeBlueRay (verrou levé). TB/SBS restent verrouillés avec un signal FP, comme avant.
- Autres entrées (guide 3D, inversion gauche/droite, SBS, TB, Off) : aucune ligne modifiée.

## Contrôles : liaison 113 (0 nouvelle), types 160 (0), manifeste 36/0 manquante, permissions identiques à L10, switch 65/0, res 2 et assets 2 préexistants.

## Prouvé / compilé / à tester
- Prouvé : historique ci-dessus, structure du smali, équivalence avec C.
- Compilé : APK signé (même clé).
- À tester : Vidéo > 3D : 4 entrées visibles sans signal ; focus haut/bas sur toutes ; sélection de « Frame Packing (Blu-ray 3D) » (accepté, ou toast de refus) ; Off/SBS/TB inchangés. La valeur 3 reste interprétée par le service OEM (non vérifiable dans l'APK).
- Retour arrière : réinstaller L10 par-dessus.
