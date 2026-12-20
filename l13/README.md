# Settings+ L13 · JMGO N5S Ultra Max

Projet privé pour KD11CN, firmware 1.1.52.6, versionCode 3864. Le code de l’application modifiée, les fichiers de JMGO et l’étude restent privés. Aucune clé de signature dans ce dépôt. Lire [le dossier de reprise](docs/FIRMWARE.md) avant de supprimer la VM.

## Compiler

Depuis la racine du dépôt sous Linux, utiliser Bash, Java 17 avec javac et jar, zip, xz, Python 3, GNU coreutils et zipalign du SDK Android dans le PATH. D8 8.0.40 peut échouer avec javac 21 sur les paramètres synthétiques.

```bash
cd l13
bash scripts/prepare.sh
bash scripts/build.sh
bash scripts/compare.sh
bash scripts/ci-check.sh
```

Le premier script vérifie les entrées, reconstitue les JAR et extrait le dossier src si absent. Les 3 728 empreintes de baselines/L13.sha256 vérifient le contenu de l’APK de référence hors META-INF. Le ZIP original contient les APK signés et la documentation d’export [HANDOFF](docs/HANDOFF.md). Ses anciens chemins ne sont pas tous présents dans Git.

## GitHub Actions

La branche settingsplus-l13 lance le workflow JMGO Settings+ L13 à chaque push touchant le projet. Télécharger l’artefact privé depuis Actions après un succès. Le fichier APK est aligné, sans signature. Un déclenchement manuel suppose que le workflow existe sur la branche par défaut. Pour une version modifiée, choisir candidate en déclenchement manuel ou adapter explicitement le contrôle de référence sur une branche de développement. Un changement voulu de contenu échoue sinon au contrôle strict de la L13.

La compilation ne publie rien. Après téléchargement, vérifier SHA256SUMS dans l’artefact puis signer uniquement sur une machine de confiance avec apksigner et zipalign. Exemple depuis l13, avec la clé d’origine conservée hors dépôt et un mot de passe saisi à l’invite.

```bash
KEYSTORE=/chemin/prive/test.jks bash scripts/sign-local.sh /chemin/unsigned.apk /chemin/L13-signed.apk
```

Le certificat doit correspondre à celui de la L13. Vérifier la mise à jour sur le projecteur et les autorisations de redistribution avant partage. Ne jamais distribuer les archives de travail.

## Modifier le projet

Les sources Java MQTT et GamingDbl sont dans java. Le contenu de chunks/source.tar.xz.* est l’arbre apktool complet. Dans la version compacte du dépôt, src est ignoré par Git. Pour suivre une modification de smali, de res ou du manifeste, copier le fichier modifié sous overrides en gardant son chemin relatif à src. Le build applique ces fichiers dans une copie temporaire. Dans le dépôt autonome développé, src est directement suivi. Les deux modes utilisent le même compilateur. Pour une reconstruction de référence, partir du commit initial et d’un dossier vierge.

La CI refuse les nouveaux diagnostics de liaison ou de types par rapport à la L13 sans framework externe et les composants manquants. Les ressources et assets sont signalés pour examen. Les nombres observés figurent dans baselines/observations.txt. Deux constantes ressemblent à des identifiants mais sont aussi des valeurs numériques sentinelles. Les noms gaussblue.png et manifest.json restent à vérifier à l’exécution. Pour les contrôles historiques optionnels, passer le chemin absolu de l’APK à scripts/check.sh. La compilation ne valide pas les effets matériels, la 3D ou le comportement thermique.

[Historique](docs/PROJECT_HISTORY.md) · [Dépendances](docs/DEPENDENCIES.md) · [Comparaison avec 8.1.1158](docs/analysis/REPORT_DIFF_OFFICIEL.fr.md) · [Rapport L13](docs/reports/REPORT_L13.fr.md)
