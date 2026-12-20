# L5 étape A — sources confirmées par lecture (firmware 1.1.52.6, code L4)
| Donnée | Lecture (prouvé) | Écriture (même appel que l'UI) | Événement ? | Remarque |
|---|---|---|---|---|
| Source d'entrée | `ApiTVManager.getInputSource()` (enum ATV, AV, DTV, HDMI, HDMI2, STORAGE, VGA) ; `getInputState(source)` | `ApiTVManager.setInputSource(enum)` ; le cycle existant `InputCycleController` relit et vérifie (« Verified source= ») | non trouvé → sondage 60 s + relecture après commande | seules HDMI, HDMI2, STORAGE sont utilisées par le cycle existant |
| Résolution / fréquence | Monitor `input_fps`, `input_rslt`, `input_vrr`; `ApiTVManager.getIptsFrameRate()` | — | non | |
| MEMC | `ApiPictureManager.getMEMCLevel()` | `setMEMCLevel(int)` ; l'UI et le raccourci MEMC passent par `OEMExpandedBridge.toggleMemcHotkey` | non | plage des niveaux : à relever dans l'UI avant d'exposer un `select` |
| HDR | `getHdrStatus()` (HDR détecté), `getHdrTmoLevel()` (mapping : Original/Standard/Bright/Dynamic), `isHdrModeEnable()` | `setHdrTmoLevel(int)` (utilisé par `BrightnessBean`), `setHdrMode(int)` | non | « HDR taille/gain » n'existe pas : la seule grandeur réglable est le **niveau de mapping** (4 valeurs) ; Dolby Vision = modes d'image DOLBY_VISION_* |
| Mode d'image | `getPictureMode()` : AI, AUTO, CINEMA, DOLBY_VISION_(BRIGHT/DARK/GAME/IQ/VIVID), DYNAMIC, GAME, GAMEOVERLAP, MOVIE, NATURAL, OFFICE, OFFICEOVERLAP, PC, SOFT, SPORTS, STANDARD, STANDARDOVERLAP, USER, USER1, VIVID | `PictureModeLivedata`/`setPictureMode` (UI) | non | `*OVERLAP` = modes qui bloquent AI DBL |
| CCT | `getColorTemp()` : COOL, NATURE, USER, WARM (+ `getColorTempAuto()`) | `setColorTemp(enum)`, `setColorTempAuto(int)` | non | pas de valeur en kelvins : c'est un `select` à 4 valeurs |
| Luminosité / contraste | `getBright()`, `getContrast()` ; Monitor `brightness_pct` ; DLP 0x64/0xdf (lumière) | `setBright`, `setContrast` | non | plage à relever (UI) |
| Volume / muet | `AudioManager` (STREAM_MUSIC) ; `FineVolumeBridge` existe déjà | `AudioManager.setStreamVolume` / bridge | diffusion de volume (à vérifier à l'exécution) | |
| Region Guard | `SharedPreferences` clé `region_guard_enabled` (booléen), lue par `RegionGuardVpnService` | **aucune** (jamais de commande) | écouteur de préférences | lecture seule, aucun fichier Region Guard modifié |
| Heures de la source lumineuse | **introuvable** dans l'APK : aucune constante, aucune chaîne ; `JmGOOSConfig` n'expose que des températures et ventilateur | — | — | à chercher dans le firmware (service OEM/DLP) ; sinon non publié |
| Températures (liste exacte) | `JmGOOSConfig` : adc, amb, aperture, battery, camera, color_wheel, cpu, dmd, laser1–4, lcd, light, system ; `fan_speed`, `fan_state` | — | non | Monitor les agrège déjà |

Constat d'outillage (bloquant pour l'étape B) : voir la réponse.
