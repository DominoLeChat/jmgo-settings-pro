# JMGO Setting Pro

Application Android indépendante pour le vidéoprojecteur **JMGO N5S Ultra Max chinois (KD11CN)**. Cette première version reprend les fonctions de Settings+ L13, avec un nom commun au lanceur, aux menus, au service d’accessibilité et à Home Assistant. L’interface de l’application est en anglais. Le dépôt et ses versions restent privés.

[Versions](https://github.com/DominoLeChat/jmgo-workbench/releases) · [Compilation GitHub](https://github.com/DominoLeChat/jmgo-workbench/actions/workflows/release.yml) · [Sauvegarde de la VM](docs/FIRMWARE.md) · [Historique](docs/PROJECT_HISTORY.md)

## Compatibilité

| Élément | Valeur |
|---|---|
| Version de l’application | JMGO Setting Pro 1.0.0, code 3865 |
| Base fonctionnelle | JMGO Settings+ L13, code 3864 |
| Matériel de référence | KD11CN, Android 14, firmware 1.1.52.6 |
| Réglages constructeur étudiés | 8.1.1158, paquet com.jmgo.setting.x |
| Paquet installé | com.jmgo.setting.clone |
| Signature de mise à jour | Même certificat que l’APK L13 historique |

Le code 3865 est attribué au changement de nom. L’ancienne demande L14 sur l’iris et le mode jeu n’est pas intégrée. Les modèles N5, N5 Ultra Max, N5S Ultra, Pro Max et les versions internationales ne sont pas validés. Vérifier la référence dans les informations système. Les menus dépendent du signal, du matériel et des services du firmware.

## Installation et mise à jour

1. Relever le modèle, le firmware et la version de l’application installée. Noter les réglages de l’image, le comportement de la télécommande et les paramètres MQTT. Garder la L13 signée.
2. Choisir la [version signée](https://github.com/DominoLeChat/jmgo-workbench/releases) et télécharger ensemble le fichier APK et SHA256SUMS dans un dossier vide. Un fichier dont le nom contient **unsigned** nécessite une signature avant installation. GitHub limite l’accès aux membres du dépôt privé.
3. Vérifier l’empreinte sur ordinateur et la signature avec les outils Android. Le certificat attendu est indiqué ci-dessous. La somme du fichier seul ne prouve pas l’identité du signataire.
4. Installer le fichier signé avec le gestionnaire de fichiers du projecteur ou par ADB sur un appareil déjà autorisé. L’application cohabite avec les réglages d’origine. Une autre variante portant le même identifiant de paquet et un certificat différent est incompatible avec une mise à jour directe.
5. Ouvrir JMGO Setting Pro et vérifier les commandes avant d’activer des options persistantes. Si le raccourci de la télécommande est souhaité, examiner et activer le service d’accessibilité correspondant. N’accorder que les autorisations nécessaires.

```bash
shasum -a 256 -c SHA256SUMS
apksigner verify --verbose --print-certs JMGO-Setting-Pro-1.0.0.apk
adb devices
adb install -r JMGO-Setting-Pro-1.0.0.apk
```

Empreinte SHA-256 du certificat de la L13 fournie, distincte du SHA-256 de l’APK lui-même

```text
b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e
```

En cas de conflit de signature, arrêter et retrouver la clé historique. Une désinstallation peut effacer les préférences. Android peut refuser le retour vers une version de code inférieur, même avec la même signature. Le paquet constructeur reste disponible.

## Fonctions et précautions

| Domaine | Comportement et test conseillé |
|---|---|
| Image SDR, HDR et Dolby Vision | Contrôler température, teinte Duv, gamma, taille et gain de la toile selon le mode. Utiliser une scène de référence par format. |
| Iris et noirs | Iris dynamique expérimental sur la 1.1.52.6. Distinguer consigne, ouverture effective et AI Dynamic Black Level. Vérifier le retour au mode précédent après un changement de source. |
| Jeu | Une commande coordonne VRR, ALLM, faible latence et haute fréquence. GamingDbl tente AI DBL en dernier, sous conditions. L’iris actif, le contraste automatique et certains modes de superposition peuvent empêcher la réapplication. Le mode jeu ne force pas le contraste automatique. |
| Mouvement et 3D | Tester le MEMC séparément de la 3D. Contrôler les formats côte à côte, haut/bas et Frame Packing sur la chaîne HDMI utilisée. Un choix dans un menu ne garantit pas la réception du signal. |
| Télécommande | Tester pression courte, pression longue et retour aux réglages d’origine. |
| Son | Vérifier le codec réellement reçu par l’ampli en HDMI/eARC. Les capacités des services OEM et du lecteur comptent. |
| Température | Les capteurs du processeur, du DMD et des lasers sont distincts. Aucune modification du pilotage thermique dans ce changement de nom. |
| Réseau | MQTT est facultatif. Examiner les options de transfert, de diagnostic et de débogage avant activation. Éviter d’envoyer des journaux non relus. |

La réapplication de GamingDbl est limitée dans le temps. Voir le [rapport L13](docs/reports/REPORT_L13.fr.md) et son [complément](docs/reports/REPORT_L13_part2.fr.md). Les réglages de l’application peuvent avoir des effets persistants sur le projecteur. Une lecture logicielle ne garantit pas un effet optique réel.

## Home Assistant et MQTT

Configurer un compte dédié sur un réseau de confiance. Le client utilise MQTT sur TCP, QoS 0. Le service est désactivé au départ. Vérifier les autorisations de contrôle avant de l’activer, car l’option de commande générale est initialement active. Les commandes matérielles et les données sensibles sont désactivées par défaut. Le client ignore les commandes reçues avec le drapeau retained. Ne pas exposer le broker sur Internet.

| Paramètre | Valeur initiale ou schéma |
|---|---|
| Port | 1883 |
| Préfixe de découverte | `homeassistant` |
| Préfixe appareil | `jmgo/<identifiant>` |
| Disponibilité | `<préfixe>/status` avec online ou offline |
| État | `<préfixe>/<clé>/state` |
| Commande si disponible | `<préfixe>/<clé>/set` |

Configurer le broker et le même préfixe de découverte dans Home Assistant et dans l’application. Tester la connexion, puis vérifier la disponibilité et une entité de lecture avant de tester une commande réversible. Références dans [Ent.java](java/com/jmgo/setting/mqtt/Ent.java), [MqttService.java](java/com/jmgo/setting/mqtt/MqttService.java) et [MqttSettings.java](java/com/jmgo/setting/mqtt/MqttSettings.java).

## Compiler et publier sur GitHub

Le [workflow](.github/workflows/release.yml) réagit aux changements de compilation sur main. Pour relancer manuellement, ouvrir Actions, choisir **JMGO Setting Pro**, puis **Run workflow** sur main. Le dépôt doit rester privé et GitHub Actions doit autoriser la création de releases. L’étape de compilation fonctionne en lecture seule. La tâche de publication récupère uniquement l’artefact, sans cloner le dépôt.

| Configuration | Résultat visé |
|---|---|
| Aucun secret | Préversion v1.0.0-unsigned avec APK aligné à signer localement et SHA256SUMS |
| Clé configurée et certificat conforme | Version v1.0.0 avec APK signé et SHA256SUMS |
| Configuration partielle, certificat différent ou échec de contrôle | Arrêt avant publication du paquet concerné |

Une version existante est conservée. Le workflow fournit aussi l’artefact non signé pendant 14 jours. Pour une nouvelle livraison, mettre à jour le nom et le code dans scripts/brand.py, la vérification de contenu dans scripts/compare.sh, les contrôles de version, les noms et tags du workflow et cette documentation. Ne jamais écraser une release différente.

### Signature

[Assistant de configuration Linux](maintenance/jmgo-signing.py) · JDK 17 et Python 3.9+. Lancer `python3 maintenance/jmgo-signing.py check` sur la VM pour vérifier test.jks puis `python3 maintenance/jmgo-signing.py publish` pour configurer Actions et lancer la compilation avec GitHub CLI authentifié. Le script suppose un seul alias privé. Les mots de passe sont saisis localement.

Si la clé L13 est définitivement perdue, `python3 maintenance/jmgo-signing.py new` crée un coffre distinct dans ~/jmgo-private. Le sauvegarder hors VM avec son mot de passe conservé séparément. Utiliser ensuite `python3 maintenance/jmgo-signing.py publish --new-key`. Le script définit la variable Actions JMGO_SIGNER_SHA256 avec l’empreinte publique en hexadécimal minuscule. En son absence, Actions exige la signature L13. Vérifier la concordance avec les notes de version. Les scripts check-key.sh et sign-local.sh restent réservés au certificat L13.

Avec une nouvelle signature, sauvegarder les réglages, puis désinstaller uniquement com.jmgo.setting.clone avant la première installation. Conserver le même nouveau coffre pour toutes les mises à jour suivantes. Ne jamais désinstaller les paramètres système.

La clé reste hors Git. Pour signer localement, télécharger l’APK unsigned et accepter les invites de mot de passe des outils Android. Le script contrôle le certificat avant de copier le résultat.

```bash
KEYSTORE=/chemin/prive/test.jks bash scripts/sign-local.sh JMGO-Setting-Pro-1.0.0-unsigned.apk JMGO-Setting-Pro-1.0.0.apk
```

Pour la signature par Actions, vérifier d’abord le certificat du fichier local avec `bash scripts/check-key.sh /chemin/prive/test.jks ALIAS`. L’alias par défaut du script est settingsplus. Pour retrouver les alias, utiliser `keytool -list -keystore /chemin/prive/test.jks`. Utiliser un coffre avec une seule clé privée. La compatibilité avec la L13 exige le certificat indiqué plus haut.

Les [secrets Actions de ce dépôt](https://github.com/DominoLeChat/jmgo-workbench/settings/secrets/actions) sont JMGO_KEYSTORE_B64 (fichier encodé en Base64 sans retour à la ligne), JMGO_KS_PASS (mot de passe du coffre), JMGO_KEY_PASS (seulement si celui de la clé diffère). Le dépôt public historique utilise d’autres noms. Ne jamais transmettre de clé, de mot de passe ni de contenu Base64 par messagerie ou dans un commit. Avec GitHub CLI authentifié, après vérification du fichier, les commandes suivantes évitent de l’afficher.

```bash
set -o pipefail
base64 < /chemin/prive/test.jks | tr -d '\n' | gh secret set JMGO_KEYSTORE_B64 -R DominoLeChat/jmgo-workbench
gh secret set JMGO_KS_PASS -R DominoLeChat/jmgo-workbench
```

Une clé importée dans Actions devient accessible aux workflows autorisés. Restreindre les droits d’écriture et examiner les modifications des workflows. À défaut, préférer la signature locale. Un APK signé pour le dépôt privé ne doit être redistribué qu’après validation sur appareil et vérification des droits sur les composants.

## Compilation locale

Sous Linux x86-64, installer Bash, JDK 17 complet, GNU coreutils, xz, tar, zip, Python 3.9 ou supérieur et les outils Android avec zipalign, aapt2 et apksigner dans PATH. Choisir un volume autorisant l’exécution des outils temporaires. Le D8 fourni peut échouer avec javac 21 à cause des paramètres de méthodes synthétiques.

```bash
git clone https://github.com/DominoLeChat/jmgo-workbench.git
cd jmgo-workbench
bash scripts/prepare.sh
bash scripts/build.sh
bash scripts/compare.sh
bash scripts/ci-check.sh
```

La sortie est `work/JMGO-Setting-Pro.apk`, alignée et sans signature. Le script de préparation vérifie les empreintes des fragments et du framework, reconstitue les JAR puis extrait src si absent. Repartir d’un clone propre pour reproduire une version sans changements locaux. Le chemin work est temporaire, ne pas y conserver de données uniques.

| Dossier | Usage |
|---|---|
| chunks et inputs.sha256 | Arbre apktool L13 complet et outils archivés par fragments |
| src | Extraction locale ignorée par Git. Une modification faite uniquement ici ne sera pas envoyée à GitHub. |
| overrides | Copier ici les fichiers smali, XML ou ressources modifiés avec le chemin relatif à src. Ils remplacent les fichiers d’origine dans la copie de travail. |
| java | Sources MQTT et GamingDbl, compilées par javac et D8 dans classes7.dex |
| scripts | Préparation, changement de nom, compilation, signature, contrôles et sauvegarde VM |
| frameworks | Ressources du framework Android JMGO pour apktool |
| baselines | Empreintes L13 et diagnostics de référence |
| docs | Études et rapports d’origine. Les chemins absolus mentionnés dans les rapports sont ceux de la VM historique. |

## Contrôles et limites

Le contrôle compare les 3 728 entrées hors META-INF à la L13. Les différences autorisées pour cette version se limitent à AndroidManifest.xml, resources.arsc, classes3.dex, classes4.dex et classes7.dex. Ce contrôle limite les fichiers modifiés sans valider chaque instruction. Les diagnostics de liaison et de types sont comparés aux listes archivées. Le contrôle échoue en présence de nouveaux écarts ou de composants manquants.

La référence sans framework smali complet indique 121 diagnostics de liaison, dont 8 écarts vis-à-vis de L4, et 160 diagnostics de type. Les 36 composants du manifeste ont leurs classes. Les deux constantes 0x7fc00000 et 0x7fffffff et les noms gaussblue.png et manifest.json sont signalés pour examen. Le contrôle historique complet est disponible avec `JMGO_FWSMALI=/chemin/fwsmali SWITCH_REF=/chemin/L2 bash scripts/check.sh`. Le second chemin désigne un arbre apktool décodé. Les contrôles statiques ne valident pas le rendu optique, le comportement réel du moteur ou la stabilité sur appareil.

Avant diffusion, tester le démarrage, les menus en anglais, la sortie du mode jeu, le retour aux réglages précédents, l’iris dynamique, le HDR, la 3D, l’audio et la reconnexion MQTT. Relever la version du firmware et les anomalies observées.

## Récupération et études

- [Sauvegarde de la VM et fichiers manquants](docs/FIRMWARE.md)
- [Index des 39 fichiers de la VM et méthode de portage](docs/REPRISE.md)
- [Analyse du firmware 1.1.31.25](docs/analysis/FIRMWARE_ANALYSIS.fr.md) et [étude HDR, iris et jeu](docs/analysis/HDR_GAMING_IRIS_STUDY.fr.md)
- [Passage à 1.1.52.6](docs/analysis/I1_NOTES.md) et [différences avec les réglages officiels](docs/analysis/REPORT_DIFF_OFFICIEL.fr.md)
- [Inventaire historique des fonctions](docs/analysis/FEATURES.fr.md) et [rapport initial de transfert](docs/HANDOFF-L13.md)
- [Ancienne reconstruction L11](https://github.com/DominoLeChat/jmgo-workbench/tree/archive/l11) et [branche de référence L13](https://github.com/DominoLeChat/jmgo-workbench/tree/settingsplus-l13/l13)

Le dépôt ne contient pas les deux OTA complètes, le coffre privé ni tous les outils de la VM. Avec le script actuel, une commande sans --copy montre un aperçu. Une copie est possible vers un répertoire neuf ou vide. Vérifier SHA256SUMS puis copier la sauvegarde hors VM. Une empreinte valide ne prouve pas que toutes les entrées souhaitées étaient présentes.

## Origine et attribution

Travail communautaire dérivé des réglages JMGO et de Settings+, adapté pour KD11CN. Crédits historiques conservés, notamment Avlaak, rrrr44 et Yurilla. Projet indépendant de JMGO. Les fichiers constructeur et les apports tiers conservent leurs conditions respectives. Ne pas rendre ce dépôt public.
