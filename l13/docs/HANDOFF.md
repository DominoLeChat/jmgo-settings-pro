# JMGO Settings+ L13 — archive de reprise (handoff)

Paquet autonome du projet **JMGO Settings+ L13** (`versionName "JMGO Settings+ L13"`, `versionCode 3864`),
mod de l'application Settings officielle du vidéoprojecteur JMGO KD11CN (firmware visé : 1.1.52.6 ; l'utilisateur
a eu 1.1.31.25 auparavant). Package `com.jmgo.setting.clone` (pas de `sharedUserId`) ; l'application officielle est `com.jmgo.setting.x`.

## Contenu
| Chemin | Rôle |
|---|---|
| `src/` | **Source de vérité** : arbre apktool 3.0.3 décodé (smali, smali_classes2..6, res, assets, lib, AndroidManifest, `apktool.yml`). Les fichiers smali modifiés sont dans cet arbre ; la liste des changements est dans `scripts/diffs/`. `src/build/` (cache) est exclu. |
| `java/` | Sources Java compilées en `classes7.dex` (MQTT `com.jmgo.setting.mqtt.*` et `GamingDbl`). |
| `scripts/` | `build.sh`, `sign.sh`, `compare.sh`, `check.sh`, `env.sh` + vérificateurs Python (`K4/`, `L1/`), historique d'outillage (`L1/port_res.py`, `stepA/B.py`). |
| `scripts/diffs/` | Patchs unifiés L11, L12, L13 (chaque diff est relatif à la version précédente). `scripts/L5/smali_and_res.diff` : patch du MQTT. |
| `tools/` | apktool 3.0.3, r8 8.0.40 (D8), android-34.jar (+ SHA-256 et provenance). |
| `frameworks/1.apk` | framework-res du firmware, requis par `apktool b/d --frame-path`. |
| `out/JMGO_SettingsPlus_L13.apk` | APK L13 livré, signé (clé de test), SHA-256 `8463e5cc0f2d7cb04efcbd89f263433686be44d25cdd69843555662b1e93aaf3`. |
| `reference/JMGO_SettingsPlus_EN_hotfix_base.apk` | Base amont (hotfix de l'auteur, 1.19-hotfix-en9, vc 3851) : permet de re-diffuser L13 contre sa base. |
| `baselines/` | Résultats de référence (L4) pour le contrôle de liaison/types. |
| `docs/` | `PROJECT_HISTORY.md` (lignée A→L13, leçons, pièges), `reports/` (REPORT_L1…L13, K6), `analysis/` (firmware, HDR/iris, MQTT, différences officiel), `TASK_original.md`. |
| `docs/DEPENDENCIES.md` | Outils, versions, dépendances externes, éléments non fournis. |

## Reconstruire (reproductibilité)
```bash
scripts/build.sh      # -> work/L13_aligned.apk (non signé, aligné)   ; ~2-5 min
scripts/compare.sh    # compare entrée par entrée (CRC) avec out/JMGO_SettingsPlus_L13.apk, hors META-INF
KEYSTORE=/chemin/test.jks KS_PASS=... scripts/sign.sh   # signature (clé NON fournie)
scripts/check.sh      # contrôles statiques sur l'APK livré (ou sur un APK passé en argument)
```
`work/` (créé à la demande) est le seul dossier écrit. `src/` n'est jamais modifié par `build.sh` (apktool travaille sur une copie).

## Règles du projet à respecter (extraits de l'historique)
- Toujours **copier avant d'éditer** ; ne jamais modifier un dossier livré. Classes courtes obfusquées + leurs `$`/lambdas doivent venir de la MÊME version.
- Après toute fusion de ressources/ids : auditer les `packed-switch`/`sparse-switch` sur ids de vues (`scripts/L1/verify_switch2.py`).
- Une seule clé de signature (certificat SHA-256 `b05da421ac41ef786545c18fc7bacf2337115906a72cd42ad82122a8f96f543e`) : en changer force une désinstallation. **Ne pas en générer une autre pour le projet.**
- Non vérifiable hors appareil : ART, effets visuels (scintillement à 120 Hz), comportement du firmware. L'utilisateur teste lui-même sur l'appareil (aucun accès ADB côté assistant).
- Contraintes de la demande courante (L13/L14) : aucun nouveau menu ; minimum laser intact ; garder cadence limitée, restauration, correctif ventilateur.
- Retour arrière de L13 : réinstaller L12 (non incluse dans cette archive) par-dessus avec la même clé.

## État
L13 : Gaming mode avec AI DBL appliqué en dernier (`GamingDbl`), Contraste Auto retiré du Gaming mode. Voir `docs/reports/REPORT_L13.fr.md`.
Une demande **L14** (versionCode 3865) était formulée : lire le code pour établir l'origine de la règle « iris actif ⇒ pas de AI DBL »
(interface stock, firmware ou garde-fou du mod), journaliser l'état de l'iris à `begin` et à la décision, et retirer la règle pour le seul chemin
Gaming mode si elle ne vient que du mod/de l'interface. **Aucun artefact L14 n'existe dans cette archive** (non construit au moment de l'export).
