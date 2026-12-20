# KD11CN · Dossier de reprise avant suppression de la VM

Les données de la L13 permettent de rebâtir Settings+. Elles ne remplacent pas les images du firmware. Conserver cette étude et le dépôt en privé.

## Ce qui a survécu à l’export

| Source | Périmètre | Point de vigilance |
|---|---|---|
| [Analyse du firmware](analysis/FIRMWARE_ANALYSIS.fr.md) | 1.1.31.25, extraction, HLG, EDID, pilote et iris | Lire les corrections du §8 en premier. |
| [Étude HDR et iris](analysis/HDR_GAMING_IRIS_STUDY.fr.md) | 1.1.31.25, HDR10, AI DBL, profils | Les hypothèses ne constituent pas une validation sur le 1.1.52.6. |
| [Notes I1](analysis/I1_NOTES.md) et [historique](PROJECT_HISTORY.md) | Passage de Settings 8.1.987 à 8.1.1158, 1.1.52.6 | Le journal mentionne des rapports et outils absents. |
| [Rapport K6](reports/REPORT_K6.fr.md) | Numéros de ressources et tables de sélection | Vérifier les correspondances après chaque fusion. |
| [Rapport L13](reports/REPORT_L13.fr.md) et [complément](reports/REPORT_L13_part2.fr.md) | Version 3864, mode jeu | Les essais sur appareil restent distincts des vérifications statiques. |
| [Architecture MQTT](analysis/L5_MQTT_DESIGN.fr.md) | Échanges avec Home Assistant | Sauvegarder séparément les paramètres privés. |

## À récupérer tant que la VM existe

1. Sauvegarder séparément et sous chiffrement /workspace/keys/test.jks, son alias et ses mots de passe dans un coffre. Ne mettre dans Git ni ce fichier, ni les anciens scripts contenant des secrets. Vérifier la signature d’un APK de test local avec le certificat historique. Conserver les APK signés L12 et L13. Ne pas présumer qu’Android acceptera une rétrogradation.
2. Sur un NAS ou disque privé, conserver les deux OTA originales et leurs empreintes. Ancienne image /input/d4af8dca9b814e10954c54e698a25266.zip, SHA-256 d9dc89d0a726efe6b0aa2cbe2c0927d1eef41c724325ddd4627544f89ff56ca8. Rechercher la nouvelle sous /workspace/new-firmware. Sauvegarder les Settings officiels 8.1.987 et 8.1.1158. Si les OTA manquent, garder les extraits /workspace/firmware et /workspace/firmware_new ainsi que la VM.
3. Récupérer /workspace/out/REPORT_I1_ETAPE1.fr.md, REPORT_I1.fr.md, REPORT_K2.fr.md et tous les rapports complémentaires. Conserver les scripts et entrées d’extraction, les inventaires de partitions, les configurations KD11CN, les relevés de tests, les arbres et journaux pertinents. Examiner en particulier /workspace/work/merge/port.py, conflicts.json, /workspace/work/K4/build_k4.py et les anciens outils non réexportés. Examiner les secrets avant toute intégration.
4. Archiver /workspace/work/K3/fwsmali ou les JAR permettant de le régénérer, ainsi que l’APK L2 ou son arbre décodé. Les variables JMGO_FWSMALI et SWITCH_REF activent ces contrôles supplémentaires dans scripts/check.sh. Sans eux, huit écarts de liaison par rapport à L4 restent à qualifier et le contrôle des switch est ignoré.
5. Conserver le ZIP de transfert intact, notamment ses deux APK de référence. SHA-256 a24726e9c0ad55637219b2b04f33d50ddc4116d744167e0ab231491aca489249.

## Test de sortie de VM

Faire deux copies indépendantes. Restaurer sur un autre système, vérifier les empreintes, reconstruire le paquet, exécuter les contrôles et signer localement. Vérifier le certificat, rouvrir les archives et retrouver les deux Settings originaux. Pour chaque future OTA, consigner modèle, build, provenance, SHA-256, versions de l’application et couches matérielles concernées, puis vérifier les fonctions sur appareil. Attendre une restauration réussie avant de supprimer la VM.

## Collecte assistée dans la VM

Le script [collect-vm.py](../scripts/collect-vm.py) utilise Python 3.9 ou supérieur. Dans la VM, choisir un volume privé monté disposant de plusieurs Go libres. Remplacer le chemin d’exemple. Dans cette VM, préciser --workspace "$HOME/projector-apk/workspace" et confirmer le dossier des OTA avec --inputs. La première commande liste les fichiers sans les copier.

```bash
python3 collect-vm.py --workspace "$HOME/projector-apk/workspace" /mnt/nas-prive/JMGO-VM
python3 collect-vm.py --workspace "$HOME/projector-apk/workspace" /mnt/nas-prive/JMGO-VM --copy
(cd /mnt/nas-prive/JMGO-VM && sha256sum --quiet -c SHA256SUMS)
```

La sélection s’appuie sur les chemins des rapports. Elle ignore les chemins manquants et exclut le coffre de signature et les arbres complets de partitions. Comparer l’inventaire à la liste ci-dessus, notamment les deux OTA. Une copie réussie ne valide pas l’exhaustivité. Conserver cette sauvegarde hors dépôt et examiner les rapports avant de les partager.
