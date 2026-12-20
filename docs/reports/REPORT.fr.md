# Rapport – JMGO Settings+ v1.18 beta

## Outillage et référence
- Source : /input/JMGO_SettingsPlus_v1.18_beta.apk (SHA256 a939c1b7…f3100, non modifié), signataire d'origine CN=JMGO N5S Project Server57 (metadata.txt).
- Apktool 2.7.0 (Debian) : reconstruction impossible (aapt/aapt2 refusent 7 noms `$…`). Archivé dans legacy-2.7.0/.
- Apktool 3.0.3 officiel (github.com/iBotPeaches/Apktool, release v3.0.3), SHA256 dbf930b0…9423 = condensé publié par l'API GitHub de la release (même origine : traçabilité, pas une preuve d'authenticité indépendante). Voir apktool_source.txt.
- Référence 3.0.3 : décodage + reconstruction sans modification OK (cache frameworks neuf, tmp sous /workspace car /tmp non exécutable). Noms `$…` conservés tels quels ; 10 562 ressources et identifiants identiques à l'original (validation.log). /input/frameworks/ vide : non nécessaire.

## Livrables (/workspace/out)
- A : `…_A-unsigned.apk`, `…_A-testsigned.apk` — anglais seul.
- B : `…_B-unsigned.apk`, `…_B-testsigned.apk` — A + libellé 3D (voir ci-dessous).
- Patches : 10-A-english.patch (depuis la baseline 3.0.3), 02-B-frame-packing-label.patch. Scripts : scripts/, validate.sh. Cartes : translation_map_modern.json, arrays_map.json, translation_map_smali.json. SHA256SUMS, logs.
- Clé de TEST : /workspace/keys/test.jks (séparée). Signature de test ≠ signature vendeur (SHA-256 cert. test b05da421…543e) : aucune garantie d'installation en application système.

## Traduction effectuée
- Chaînes (défaut, zh-CN/TW/HK, ru) : remplacées par l'anglais existant (values-en) ou, à défaut, par le texte par défaut anglais ; arrays et plurals zh/ru idem. Placeholders contrôlés.
- Smali : 903 textes uniques traduits (≈1 140 occurrences) : interface « Settings+ » russe (diagnostic, son, clavier, météo, transfert, mise à jour…), plus quelques libellés chinois et noms de villes. `assets/timezone.xml` : 82 noms de villes traduits.
- Revue manuelle des chaînes comparées (equals/contains) : traduites seulement si produites et comparées dans le même fichier.

## Textes restants (volontaires ou inaccessibles) — traduction NON exhaustive
- Noms de langues du sélecteur (中文, Русский, 日本語…) : formes natives voulues (arrays + LanguageHelperExt).
- Chaînes de correspondance avec l'UI du système stock (蓝色/绿色/黄色, Настройка, 自定义, приложен, кнопк, голосовой ввод недоступен), données météo (Guangdong/Shenzhen/Chelyabinsk), clavier cyrillique (touches), regex, clés `3d_自动…`.
- Logs/débogage chinois (Bugly, AI, rotation, etc.) : non affichés, laissés.
- Animations Lottie des assets (`nm` = noms de calques ; 3 textes `t` « 幕布 » rendus par glyphes) : non remplaçables proprement.
- Images/ressources natives (lib/*.so) et textes fournis par services externes/GitHub : non inventoriés/inaccessibles.
- Locales de bibliothèques (ja, ko, uk, be, kk…) non touchées (ni chinois ni russe ciblés).

## 3D Frame Packing / Blu-ray 3D
- Menu rendu visible : aucun changement nécessaire, `item_mode_blue_ray` n'est pas masqué (video_three_dimension_cfg.xml).
- Chemin d'appel identifié : clic → ThreeDimensionNewCfg$onViewCreated$3 → SYS_ENUM_3D_MODE.AUTO → CostarTVManagerImpl (switch-map AUTO→3 → EN_COSTAR_3D_MODE.FRAME_PACKING). Contrôle d'entrée existant : ThreeDBean.ID_IS_FRAME_PACKING_INPUT (préservé).
- B : seul le libellé de ce choix devient « Frame Packing (Blu-ray 3D) » (8 fichiers strings), aucune valeur ni commande ajoutée. Vérifié : implémentation Costar uniquement ; JmGoOSApiImpl/OtherOSApiImpl non analysées ; middleware com.costar et firmware absents de l'APK = dépendances INCONNUES.

## Dynamic Iris
- Aucun « Dynamic Iris ». Présents : « AI Dynamic Black » (UserEvent.AiDynamicBlackLevel) et « Aperture adjustment » (ApertureAdjustmentCfg), ainsi que des actions « Aperture +/− » dans le tableau de bord du mod, déjà visibles. Non prouvés équivalents ; rien déverrouillé ni modifié.

## Validation statique (validation.log)
XML modifiés bien formés ; seul du `const-string` modifié en Smali ; reconstruction Apktool 3.0.3 OK ; zipalign -c OK ; apksigner verify v1/v2/v3 OK (clé de TEST).

## NON TESTÉ
Fonctionnement sur le projecteur NON TESTÉ : rien installé, aucun ADB. Une compilation réussie ne prouve ni la 3D ni l'iris. Déploiement éventuel : nécessite la signature vendeur d'origine/une plateforme acceptant la clé de test, hors périmètre.
