# Dossier technique KD11CN · passage à 1.1.52.6

Cet index couvre les 39 fichiers de JMGO_analyses.zip (SHA-256 `abd9b657fa93ce844d13cc8d2c2cb4938255ffad92da86664233ae0400f6440f`). Les liens pointent vers des contenus identiques octet pour octet. Les chemins de gauche sont relatifs à workspace dans la VM. Les vérificateurs de types et de dispositions de K3 sont identiques aux copies de scripts/K4.

## Pour porter la prochaine mise à jour

1. Refaire [l’inventaire I1](reports/REPORT_I1_ETAPE1.fr.md) des deux versions de Settings, du framework et des configurations du modèle. Comparer les noms des ressources avant leurs identifiants. [Les arbitrages I1](reports/REPORT_I1_ARRETS.fr.md) documentent les conflits de portage.
2. Partir de [K2](reports/REPORT_K2_PARTIE1.fr.md) pour recenser les fonctions du nouveau firmware. Vérifier leurs dépendances système et les conditions d’affichage avant d’activer un menu.
3. Revoir [K3](reports/REPORT_K3.fr.md) et [K4](reports/REPORT_K4.fr.md) avant de fusionner du smali. Dans module/general, 31 des 39 noms courts comparés désignaient des contenus différents. Un observateur LED avait été remplacé par un observateur de ventilateur. Les signatures des constructeurs correspondaient et le contrôle de liaison n’a pas détecté cette erreur. Conserver les classes internes ensemble, renommer les collisions et tester les écrans sur appareil.
4. Contrôler les tables de sélection avec [K6](reports/REPORT_K6.fr.md). Pour l’iris et le jeu, comparer le réglage affiché, les valeurs relues et le résultat optique après changement de source, veille et retour en SDR. Utiliser [L13](reports/REPORT_L13_part2.fr.md) comme référence pour la réapplication en jeu.

## Limites de l’archive

Les scripts sous archive/work dépendent des chemins et arbres de la VM. Ils sont conservés pour consultation et exclus du build. Le journal de l’ancien firmware rapporte huit images vérifiées. Les deux fichiers payload_properties décrivent les payloads OTA. Ils ne permettent pas de restaurer les images. Il reste à conserver les OTA, les clés et les éléments de diagnostic indiqués dans [le plan de sauvegarde](FIRMWARE.md). Chercher aussi le tableau K4_classes_origin.csv mentionné dans K4.

## Inventaire

| Source VM | SHA-256 |
|---|---|
| [firmware/lists/verify_images.log](../docs/archive/firmware/lists/verify_images.log) | `0865ef59ecbfbe0fefd88e8a7de5e15aee39772764c1342e7609b5e39d3b6a6c` |
| [firmware/ota/payload_properties.txt](../docs/archive/firmware/ota/payload_properties.txt) | `e44d7db65929425f1f1fafca3da803f80551889d9483a37fe54dbbf22cc934ea` |
| [firmware_new/ota/payload_properties.txt](../docs/archive/firmware_new/ota/payload_properties.txt) | `4e5087f9dff4fc31b2b2b8f8af063388e80ac36a0aadd270d038a12ff2c01f6c` |
| [out/REPORT.fr.md](../docs/reports/REPORT.fr.md) | `a3877bed53b24a7af89b48a304fde51fdcfe803f5e6c152200097642456071ff` |
| [out/REPORT_C.fr.md](../docs/reports/REPORT_C.fr.md) | `301d1ee1a36a0cca26d02f3fc7ae40dec4477ad1ddf6f1d8a513f27a32b9c312` |
| [out/REPORT_D.fr.md](../docs/reports/REPORT_D.fr.md) | `111c7b345ea613fb204a1eaaece8744f0351f4b7137357baedc4994bf9c6c502` |
| [out/REPORT_DIFF_OFFICIEL.fr.md](../docs/analysis/REPORT_DIFF_OFFICIEL.fr.md) | `ff5f3d698a99bba83258de44d042d44864eb6d942f1ca20a282a7eec9311b48a` |
| [out/REPORT_E.fr.md](../docs/reports/REPORT_E.fr.md) | `e4fcb775da583c50f378c6b46d710edfe5b6314e6c38ae7d4127c116e28d6a99` |
| [out/REPORT_F1.fr.md](../docs/reports/REPORT_F1.fr.md) | `902b1eae4ba32202d5e98a66355afa80c0f3e65c496cfa70b626d723675105b1` |
| [out/REPORT_G1.fr.md](../docs/reports/REPORT_G1.fr.md) | `c5c4bd9da59108992e93d3852e21a3f63312f1c8f40d8213b3f6bf592078887e` |
| [out/REPORT_G2.fr.md](../docs/reports/REPORT_G2.fr.md) | `65b2b4a8c182afcabaddc8f5e1912557efdbf87d62a116ed74de56cbb190a37d` |
| [out/REPORT_G_AUDIT.fr.md](../docs/reports/REPORT_G_AUDIT.fr.md) | `2806dd37cf720f414ab88c4c99713129d0e8cbd87eeb2df862fada0985eeb459` |
| [out/REPORT_H1.fr.md](../docs/reports/REPORT_H1.fr.md) | `f85272e4ee4edb4743678107feaa20a5ce3f6608da85521f005144da58e84752` |
| [out/REPORT_I1.fr.md](../docs/reports/REPORT_I1.fr.md) | `cf379e884047eedd54ed6bab857b4f4a247837999da12fff1102ffa5f8c02fae` |
| [out/REPORT_I1_ARRETS.fr.md](../docs/reports/REPORT_I1_ARRETS.fr.md) | `92ce066046b5c3517508332fee8c87684f55049d9ff6c161f2d98838878dec1e` |
| [out/REPORT_I1_ETAPE1.fr.md](../docs/reports/REPORT_I1_ETAPE1.fr.md) | `1309f653dac62e4d56397584ce61ea238bcf8e8fec86121fd550060887784f79` |
| [out/REPORT_K.fr.md](../docs/reports/REPORT_K.fr.md) | `6a6ab328b245725158f432cd020002d307aaf7281847886019b4599dc6be3129` |
| [out/REPORT_K2.fr.md](../docs/reports/REPORT_K2.fr.md) | `8a840ccf0a568425c58cdf9add1c1ff598bbbacffd846eb6ef370dbfc20eda9d` |
| [out/REPORT_K2_PARTIE1.fr.md](../docs/reports/REPORT_K2_PARTIE1.fr.md) | `e026968111c4208cfe34b57fa6283d372dafea6c6b5718048a9bc62b09003d66` |
| [out/REPORT_K3.fr.md](../docs/reports/REPORT_K3.fr.md) | `8c8033a312eda3fdbe2f3171bf0105cb84f0508fe76ebe114dc6d73731b91309` |
| [out/REPORT_K4.fr.md](../docs/reports/REPORT_K4.fr.md) | `90f30abdc5b39a369dee476d133ad679d7ce2f9abfb30fc5d1c115b95715c5c3` |
| [out/REPORT_K5.fr.md](../docs/reports/REPORT_K5.fr.md) | `bce90d77f2ff760e55c7c41e9655f69deb61739ed9ef991f7b3bd16f5dde30f1` |
| [out/REPORT_K6.fr.md](../docs/reports/REPORT_K6.fr.md) | `08aee09cd15da75b6e7e207a8b56c83af7b080d7e8e52c99c621f9a574c77b46` |
| [out/REPORT_L1.fr.md](../docs/reports/REPORT_L1.fr.md) | `e6e24bc28b8b8f021e366545a531e30db511d03fa57549a226caf5c9e6aa4e6b` |
| [out/REPORT_L11.fr.md](../docs/reports/REPORT_L11.fr.md) | `cc8f07a6dcef9bfed371469729a7f5b7eccd1f52c3c93340c1afc583ac307da1` |
| [out/REPORT_L12.fr.md](../docs/reports/REPORT_L12.fr.md) | `15214420f363da101dcb6667635a8a672ee330b48b291f2f58e02df97777de58` |
| [out/REPORT_L13.fr.md](../docs/reports/REPORT_L13.fr.md) | `9ba8680c5ad2a29c07fe52efa5125d635a4bc359c443dc7038a40e7ad95e139c` |
| [out/REPORT_L13_part2.fr.md](../docs/reports/REPORT_L13_part2.fr.md) | `3f078de06b798c87bee96ab630ebf3b9ab2d388a71fe30ccb01f22e8e1f6216b` |
| [out/REPORT_L2.fr.md](../docs/reports/REPORT_L2.fr.md) | `4e3e2ee0223cfd2c9b02ce417b03b5b4693aac6f963aaa16237dd32cd44e6892` |
| [out/REPORT_L3.fr.md](../docs/reports/REPORT_L3.fr.md) | `d5cf48045b8e0bce4e64f5ef2b865bed0599a24d14ab039fb1f03b9756c6b6f5` |
| [out/REPORT_L4.fr.md](../docs/reports/REPORT_L4.fr.md) | `39457c1e6c5aa413a4c9b6c6b16d9f21fe9f61d1408c2fd6ac2b09eceeb534ed` |
| [out/REPORT_L5.fr.md](../docs/reports/REPORT_L5.fr.md) | `6cf965d1eb03c6e7cafab391e737b5571b3e1dc5d27f60c7e89365ee095550aa` |
| [out/REPORT_L8.fr.md](../docs/reports/REPORT_L8.fr.md) | `7f40d831ca8886de7a5387092ea06968c05949325ef5fa29a193fdf05a2f3e93` |
| [work/K3/verify.py](../docs/archive/work/K3/verify.py) | `f9b4e995c87c1a06fdcb203c19e453844606b5e8066a98a2f275e312b6c6085c` |
| [work/K3/verify_layouts.py](../scripts/K4/verify_layouts.py) | `ba700c31ec9d8cf55a88f8aa0877d1fd1dc5e797b4da10cc1c6a2d0494a84883` |
| [work/K3/verify_types.py](../scripts/K4/verify_types.py) | `b69c06653bcd223f6ef44f42da3e6854960a99d951bd28be9543f0c36a90c7a5` |
| [work/K4/build_k4.py](../docs/archive/work/K4/build_k4.py) | `025a6d40b0fc3b57b32431d5b38bb6d3807e2f68d10dea890da45d589be1f1d2` |
| [work/merge/conflicts.json](../docs/archive/work/merge/conflicts.json) | `387a193f8cdafd038b1bfd9965232fd5a4702df2a86e48f4a52e7b7d08765447` |
| [work/merge/port.py](../docs/archive/work/merge/port.py) | `95f2f9c34ca27d0eb6556de1c787781e1a7107a0dffdbe60aaadd24108ca615a` |
