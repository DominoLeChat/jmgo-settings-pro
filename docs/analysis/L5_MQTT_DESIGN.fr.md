# L5 — Option MQTT → Home Assistant : inventaire et conception (aucun code, aucun fichier existant modifié)

## 0. Constats sur l'APK (lecture du code L4)
- **Aucun client MQTT** dans l'APK (ni Paho ni autre). `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `PACKAGE_USAGE_STATS`, `RECEIVE_BOOT_COMPLETED` déjà déclarés ; `usesCleartextTraffic=true`. Aucune permission nouvelle nécessaire. OkHttp est présent mais ne sert à rien pour MQTT (HTTP).
- **Un échantillonneur existe déjà** : `io.github.jmgotemp.Monitor` (module température) lit les capteurs via le service OEM `IJmGOSystemService` et expose un instantané JSON (`Monitor.Listener.onUpdate(JSONObject)`, méthode `latest`, comptage acquire/release par `JmgoTempTelemetryKeeper`, historique 5 s mis en pause à `SCREEN_OFF`). Clés vues : `temp, thermal, extra_zones, dmd, dmd_shutdown, lasers, laser_current_pct, fan_duty, fan_mode, fan_ctl, freq, freq_pct, throttled, uptime, mem_avail, mem_total, storage_free_kb, brightness_actual, brightness_pct, aperture, input_fps, input_vrr, input_rslt, dlp_version, dlp_model, model, chip, level`. Les accès sysfs/SELinux qui figurent dans votre journal sont déjà ceux de ce module : **MQTT ne doit ajouter aucun nouveau chemin de lecture**, donc aucun nouveau refus SELinux.
- **Événements disponibles gratuitement** : diffusion système `SCREEN_ON/OFF` ; firmware : `sendBroadcastToNotifyAutoHighRefreshRate` et réglage `Settings.System jmgo_auto_high_refresh_rate` ; `Settings.System dynamic_black_enabled` (AI DBL) ; `SharedPreferences` d'AutoRestore (`k6_autorestore_v1`, écouteur de changement) ; service d'accessibilité déjà actif (événements de fenêtre = application au premier plan, sans sondage) ; `ConnectivityManager`/`WifiManager` (RSSI_CHANGED, réseau disponible).
- **Contrainte d'outillage** : pas de javac/d8 hors ligne ; tout code se fait en smali écrit à la main (c'est la vraie contrainte de taille/risque du client MQTT).

## 1. Client MQTT : comparaison
| Option | Taille | CPU / threads | Complexité | Avis |
|---|---|---|---|---|
| Eclipse Paho Android (service) | ~250 Ko + service + alarmes/wakelock | 3–4 threads, minuteur de ping, réveils par alarme | impossible à intégrer proprement sans compilateur | **écarté** (connu pour consommer) |
| Paho Java seul | ~100–150 Ko | 3–4 threads | bibliothèque compilée à convertir en dex : pas d'outil ici | écarté |
| HiveMQ/Netty | >1 Mo | lourd | — | écarté |
| **Client minimal MQTT 3.1.1 écrit pour l'occasion** | ~15–25 Ko de smali (CONNECT+LWT, PUBLISH QoS0, PINGREQ, DISCONNECT ; SUBSCRIBE seulement si commandes plus tard) | **1 seul thread**, socket bloquant | moyen (≈1 500–2 500 lignes smali) mais je maîtrise le protocole | **recommandé** |

## 2. Inventaire des données
Légende coût : ε <0,1 ms ; faible <1 ms ; moyen = appel binder OEM ou lecture sysfs groupée. Fréquence = périodicité maximale ; « chg » = publication seulement au changement. « Prouvé » = source lue dans le code ; « à confirmer » = source plausible non vérifiée.
| Donnée | Source | Mode | Fréquence / seuil | Coût | SELinux / perm. | Sensibilité | Reco |
|---|---|---|---|---|---|---|---|
| Températures (zone0, DMD, extra_zones) | Monitor (`temp, dmd, extra_zones`) — prouvé | sondage 60 s (ou instantané Monitor si déjà actif) | chg ≥ 1 °C | moyen (partagé) | refus permissifs existants (thermal) | faible | **oui** |
| Lasers (courant %, max) | Monitor `lasers, laser_current_pct` — prouvé | sondage 60 s | chg ≥ 5 pts | moyen | idem | faible | **oui, lecture seule** |
| Ventilateur (duty, mode) | Monitor `fan_duty, fan_mode` — prouvé | sondage 60 s | chg ≥ 5 % | moyen | idem | faible | **oui** |
| Limitation thermique (throttled) | Monitor `throttled` + `level` | sondage 60 s ; passage 0↔1 publié aussitôt | chg | ε | idem | faible | **oui (binaire problème)** |
| Charge CPU | `/proc/stat` (refus SELinux vus) ; Monitor `freq, freq_pct` | sondage 60 s, moyenne sur l'intervalle | chg ≥ 10 pts | faible | **refusé en permissif** : préférer fréquence CPU (Monitor) | faible | fréquence oui ; charge **optionnelle** |
| Mémoire (dispo/total), stockage libre | Monitor `mem_avail, mem_total, storage_free_kb` — prouvé | sondage 5 min | chg ≥ 5 % | faible | ok | faible | **oui** |
| Uptime | Monitor `uptime` | **ne pas publier le compteur** : publier l'horodatage de démarrage une fois | chg | ε | — | faible | **oui (boot time)** |
| Alimentation / veille | `SCREEN_ON/OFF` — prouvé | **événement** | chg | ε | — | faible | **oui** |
| Source d'entrée courante, résolution/fps, VRR détecté | Monitor `input_fps, input_vrr, input_rslt` (sondage) ; changement d'entrée : à confirmer (TvInputManager/diffusion) | sondage 60 s au plus, ou événement si trouvé | chg | moyen | à confirmer | faible | **oui** |
| Mode d'image | `ApiPictureManager.getPictureMode` — prouvé | sondage 60 s (événement à confirmer) | chg | moyen | ok | faible | oui |
| HDR / Dolby Vision | à confirmer (non trouvé dans le code lu) | — | — | — | — | faible | **différé** |
| VRR | `ApiTVManager.getVrrMode` — prouvé | sondage 60 s ; événement indirect via diffusion haute fréquence | chg | faible | ok | faible | oui |
| ALLM | `ApiTVManager.getAllmMode` — prouvé | sondage 60 s | chg | faible | ok | faible | oui |
| Haute fréquence | `Settings.System jmgo_auto_high_refresh_rate` + diffusion firmware — prouvé | **événement (ContentObserver)** | chg | ε | ok | faible | oui |
| Faible latence (mode/niveau/actif) | `getTvValue` 0x540/0x541/0x40f — prouvé | sondage 60 s | chg | faible | ok | faible | oui |
| Gaming mode (calculé) | VRR+HFR+ALLM+faible latence (définition L3) | calculé à partir des précédents | chg | ε | — | faible | oui |
| MEMC | `getTvValue`/Settings (à confirmer l'index) | sondage 60 s | chg | faible | — | faible | oui si index confirmé |
| AI DBL 2.0 | `Settings.System dynamic_black_enabled` / DLP 0x380 — prouvé | **événement (ContentObserver)** | chg | ε | ok | faible | **oui** |
| Iris dynamique, Contrast Auto | DLP 0x214, 0x3b1 — prouvé | sondage 60 s | chg | faible | jmgodlp : refus permissifs | faible | oui |
| CCT / température de couleur | à confirmer | sondage 60 s | chg | — | — | faible | différé |
| Luminosité, contraste, réglages d'image | DLP 0x64/0xdf, Monitor `brightness_pct` (prouvé) ; contraste/couleur : à confirmer | sondage 60 s | chg ≥ 2 pts | faible | ok | faible | luminosité oui ; reste différé |
| Volume / muet | `AudioManager` + diffusion de volume (à confirmer pour ce flux) | événement | chg | ε | — | faible | oui |
| Version firmware, DLP, APK | `Build`, Monitor `dlp_version, dlp_model, model` ; `PackageInfo` — prouvé | **une fois à la connexion** | — | ε | — | faible | oui (diagnostic) |
| Heures de la source lumineuse | non trouvé dans le code lu | — | — | — | — | faible | **non disponible, à chercher dans le firmware** |
| Réseau : RSSI, débit | `WifiManager` (`RSSI_CHANGED`, `getConnectionInfo`) | événement filtré | chg ≥ 5 dB | faible | ok | **moyen** (RSSI seul : faible ; SSID/MAC/IP : élevée) | RSSI oui ; reste **exclu** |
| Application au premier plan | événements du service d'accessibilité (sans sondage) | événement | chg | ε | ok | **élevée** | **désactivé par défaut**, nom de paquet seulement |
| AutoRestore (mémoire, restauration en attente, dernier événement) | `SharedPreferences` + champs statiques — prouvé | événement | chg | ε | — | faible | oui |
| Region Guard (actif/état) | état interne de l'activité/service (à localiser) | événement | chg | ε | — | **moyen** | état binaire seulement |
| Compteurs du module (CPU ms, réveils, publications, reconnexions, octets) | internes | publiés toutes les 5 min | — | ε | — | faible | **oui (diagnostic)** |

Exclus par défaut, activables par un réglage « Include sensitive data » : SSID/BSSID, adresses MAC/IP, noms d'applications, identifiants, numéro de série (l'identifiant unique de l'appareil est un hash).

## 3. Conception
**Architecture** : 1 thread « MqttPub » (HandlerThread-like, file de messages unique). Une table « dernière valeur par sujet » (taille bornée au nombre d'entités) remplace toute file : si le courtier est injoignable, on ne garde que la dernière valeur, rien ne grossit. Un seul réveil réseau périodique : le PINGREQ. Aucune boucle de lecture : lecture bloquante avec délai = keep-alive ; sondage des valeurs uniquement via un minuteur unique (intervalle réglable, défaut 60 s, minimum 30 s) qui regroupe toutes les lectures « sans événement ».
**Veille** : à `SCREEN_OFF` : publier l'état `standby`, arrêter le sondage (aucun réveil CPU applicatif) ; connexion gardée avec keep-alive 90 s (≈1 paquet/72 s) ou déconnexion propre (décision n°3). À `SCREEN_ON` : une lecture complète puis reprise. Option désactivée : aucun thread, aucun récepteur, aucun observateur enregistré.
**Reconnexion** : attente 5 → 10 → 30 → 60 → 300 s (+ jitter), uniquement si le réseau est disponible (rappel `ConnectivityManager`) ; arrêt immédiat si option coupée ; aucune tentative en veille profonde.
**Publication** : QoS 0 ; seuils par donnée du tableau ; au plus 1 publication par groupe toutes les 10 s (regroupement) ; battement de cœur facultatif toutes les 10 min.
**Sujets** (préfixe réglable, défaut `jmgo/<id>`) : `…/availability` (retenu, `online`/`offline`, **LWT** = `offline` retenu) ; `…/state/<groupe>` (JSON compact par groupe : thermal, fan, input, picture, gaming, automations, network, system, diag) ; états discrets retenus (retain=1), grandeurs analogiques non retenues ; `…/cmd/…` réservé aux commandes (v2). Moins de messages et d'entités de configuration grâce au JSON par groupe + `value_template`.
**Découverte Home Assistant** : `homeassistant/<composant>/<id_appareil>/<objet>/config`, retenu, à chaque connexion (publié seulement si le contenu a changé depuis la dernière session) ; un seul appareil (`identifiers`, `manufacturer=JMGO`, `model=KD11CN`, `sw_version`) ; `unique_id` stable ; `availability` pointant sur le sujet LWT ; `device_class`/unités : température `temperature` °C, fréquence `frequency` MHz, mémoire/stockage `data_size`, RSSI `signal_strength` dBm, démarrage `timestamp`, `throttled` binaire `problem`, alimentation binaire `running`, ventilateur `%` ; `state_class: measurement` pour les analogiques ; entités de diagnostic `entity_category: diagnostic`, activées par défaut seulement pour l'essentiel. Texte : source d'entrée, mode d'image, versions.
**Écran de réglages (anglais)** : « MQTT to Home Assistant » (OFF par défaut) ; Host, Port (1883 / 8883), Username, Password, Use TLS (+ « Trust this certificate » par empreinte, jamais « tout accepter »), Topic prefix, Periodic interval (30 s–10 min), groupes publiés (Thermal & fan / Input & picture / Gaming & AI DBL / Automations / Network / System / Diagnostics / Foreground app / Sensitive data), Test connection (CONNECT puis DISCONNECT, résultat affiché), état courant (connecté, dernier envoi, erreurs). Mot de passe : stockage privé de l'application, chiffré par une clé Android Keystore (décision n°4).
**Mesure** : compteur interne `Debug.threadCpuTimeNanos()` cumulé sur le thread unique à chaque cycle, publié avec réveils, publications, reconnexions, octets (groupe `diag`). Vérification externe : `adb shell top -H -b -n 1 | grep -i MqttPub` (thread nommé), `adb shell dumpsys cpuinfo | grep jmgo.setting.clone`, `adb shell dumpsys meminfo com.jmgo.setting.clone`, `adb shell dumpsys alarm | grep jmgo` (aucune alarme attendue), `adb shell cat /proc/<pid>/task/<tid>/stat` (utime+stime avant/après 1 h). Protocole A/B : 1 h option OFF puis 1 h ON, même état du projecteur ; critère proposé : < 0,1 % CPU moyen et 0 alarme.

## 4. Commandes (v2, séparé, sans code)
Garde-fous : second réglage « Allow commands » OFF par défaut ; liste blanche d'entités (gaming mode, éventuellement AI DBL, source d'entrée) ; **jamais** ventilateur, seuils, thermique, moteur, lasers, iris ; sujets `…/cmd/<nom>/set` avec charge `ON`/`OFF` explicite (le raccourci actuel est une bascule : il faudrait une cible explicite) ; messages retenus ignorés (pas de rejeu après redémarrage) ; limitation (≥ 5 s entre ordres, ignoré si l'action précédente est en cours) ; état de confirmation republié après exécution ; refus pendant une alerte thermique ; TLS + ACL du courtier recommandés ; journal des commandes ; interrupteur d'arrêt d'urgence dans les réglages.

## 5. Risques et décisions qui vous appartiennent
1. **Client minimal en smali** (pas de compilateur) : le plus léger mais le plus coûteux à écrire ; alternative : fournir d8/android.jar pour compiler du Java.
2. **Réutiliser Monitor** (zéro lecture supplémentaire) mais dépendance au module température et à son accès OEM ; à vérifier : existence d'une lecture ponctuelle sans lancer l'échantillonnage 5 s.
3. **Veille** : rester connecté (keep-alive 90 s) ou se déconnecter proprement ? (HA verrait « indisponible » dans le second cas.)
4. **Identifiants** : Keystore (recommandé) ou texte clair privé.
5. **TLS** : LAN seul en clair acceptable ? Sinon empreinte de certificat.
6. **Rétention** des états, nombre d'entités (~40) activées par défaut.
7. **Données sensibles** : premier plan, Region Guard, réseau détaillé : désactivées par défaut.
8. **Processus** : l'option vit tant que l'application vit (services d'accessibilité existants) ; pas de service au premier plan ni notification ajoutés, sauf décision contraire.
9. **Region Guard (VPN)** : si son VPN est actif, le trafic MQTT peut passer par lui : à tester, le contourner demanderait de toucher à Region Guard (interdit sans accord).
10. **SELinux** : tout fonctionne aujourd'hui en mode permissif ; un passage en « enforcing » casserait aussi le module température.
11. **Indices DLP/TV** propres au firmware 1.1.52.6 : à revalider à chaque mise à jour.
Prochaine étape après votre accord : confirmer les sources « à confirmer » (entrée, MEMC, HDR, volume, Region Guard, heures laser) par lecture, puis coder par étapes (client + réglages + 3 groupes), chaque étape testable.
