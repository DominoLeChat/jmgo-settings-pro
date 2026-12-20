# Variante C — Frame Packing (Blu-ray 3D) sélectionnable manuellement

Base : A (validée sur votre projecteur, inchangée). C n'est PAS testée sur matériel. A et B : SHA256 inchangés.

## Menu et cause du masquage (analyse statique)
- Menu réellement utilisé pour TB/SBS : `ThreeDimensionNewCfg` (layout `video_three_dimension_cfg.xml`, unique variante de layout ; items `item_mode_off/left_right/top_bottom/blue_ray`). L'ancien menu `ThreeDimensionCfg` (Off/Auto seulement) n'a pas TB/SBS : ce n'est pas le vôtre.
- Cause 1 (masquage) : `checkSupport()` cache `item_mode_blue_ray` si la propriété système `jmgo.option.3dpage` (défaut `leftright,topbottom,blue,guide`, lue par `ConfigParseKt.parse3DPage`) ne contient pas « blue ». Votre firmware ne la fournit donc très probablement pas avec « blue » (déduit du code ; propriété non lue sur l'appareil).
- Cause 2 (verrou) : `onViewCreated()` rend l'item non focalisable tant que `ThreeDBean.isHdmiPlayingBlueRay3D()` (OEM getTvValue(0x550)==1, détection de signal) est faux. Même visible, il aurait été impossible à sélectionner sans signal FP détecté.
- Aucune autre mise à jour d'UI ne retire l'entrée (`registerObserve` ne fait que synchroniser le radio coché).

## Backend et commande (tracés)
- `ThreeDData.setThreeDimension(mode)` → `ThreeDBean.setThreeDimensionType` → `OemSoundBinderClient.setTvValue(1, ordinal(mode), 1)` (service OEM, booléen retourné). Lecture d'état : `getTvValue(0x3e9)` → `SYS_ENUM_3D_MODE.values()[n]`.
- `SYS_ENUM_3D_MODE` = NONE(0), SIDE_BY_SIDE(1), TOP_BUTTOM(2), AUTO(3). Il n'existe pas de valeur FRAME_PACKING distincte dans l'APK : l'entrée « Blu-ray 3D » envoie AUTO(3), commande déjà utilisée par l'UI.
- `CostarTVManagerImpl` mappe explicitement AUTO → `EN_COSTAR_3D_MODE.FRAME_PACKING`, mais `CostarTVManagerImpl`/`JmGOTVManagerImpl` ne sont jamais instanciés (seul `SafeTVManagerImpl`, via le binder OEM, l'est). `JmGoOSApiImpl`/`OtherOSApiImpl` (jnimstar) ne sont pas dans le chemin du menu 3D (`getMode3D` sans appelant dans l'UI). Donc la signification de la valeur 3 est décidée par le service OEM du firmware : **non vérifiable dans l'APK**.

## Modifications (patch 20-C-frame-packing.patch, 3 classes Smali + libellé)
1. `ThreeDimensionNewCfg.checkSupport` : l'entrée n'est plus masquée selon `jmgo.option.3dpage`.
2. `ThreeDimensionNewCfg.onViewCreated` : suppression du verrou de focus sur l'entrée quand aucun signal FP n'est détecté. Le verrou inverse (TB/SBS non focalisables quand un signal FP est détecté) est conservé.
3. `ThreeDBean` : mémorise le booléen d'acceptation renvoyé par le service OEM. `ThreeDData.setThreeDimension` : si le service refuse AUTO, toast « Frame Packing (Blu-ray 3D) was not accepted by the system… » (l'état affiché revient au mode réel, comme avant).
4. Libellé `three_dimension_mode_blue_ray` = « Frame Packing (Blu-ray 3D) » (8 fichiers strings).
Inchangés : SBS, TB, Off (2D), AUTO ailleurs, `checkBeforeSwitch` (contrôles DLP84xx/trapèze), `showTipDialog`, détection, permissions, package, signature (même clé de test que A : SHA-256 cert. b05da421…543e).

## Limites
- Distinction respectée : visibilité permanente = faite ; activation forcée = non (rien n'est envoyé tant que vous ne sélectionnez pas l'entrée ; Off/2D reste disponible).
- Si le service OEM n'implémente pas la valeur 3 comme Frame Packing, ou la refuse sans signal compatible, rien ne sera forcé : toast + retour au mode précédent. Si elle est acceptée mais n'a pas l'effet attendu, c'est que « 3 » n'est pas FP sur votre firmware : aucune autre commande n'existe dans l'APK et je n'en invente pas.
- Le toast ne couvre que le refus explicite (retour `false`) ; un refus silencieux du service ou une application différée ne sont pas détectables statiquement.
- Compilation et signature réussies ≠ fonctionnement matériel. Non testé.

## Procédure de test manuel (C)
Installez C comme vous avez fait pour A (même signature de test), puis :
1. Ouvrez Vidéo → 3D : vérifiez 4 choix au même niveau — Off, SBS, TB, « Frame Packing (Blu-ray 3D) » — sans signal 3D à l'entrée.
2. Sélectionnez « Frame Packing (Blu-ray 3D) » : notez (a) coché + image changée, (b) toast de refus, (c) retour à l'ancien mode.
3. Revenez à Off (2D), puis SBS, puis TB : chaque choix doit s'appliquer et rester coché ; quittez et rouvrez le menu pour vérifier l'état conservé.
4. Avec une vraie source Blu-ray 3D (HDMI) : ouvrez le menu (SBS/TB doivent être non focalisables, comme avant), sélectionnez FP, vérifiez l'image, puis repassez en Off.
5. Retour attendu : pour chaque étape, résultat observé (+ texte exact du toast). Si FP est refusé avec un vrai signal, indiquez modèle et version de firmware.
Rollback : réinstallez A (même signature).
