# BURC V2

**Français** · [English](README.en.md)


## Écran tactile utilisé

| Caractéristique | Référence |
| --- | --- |
| Fabricant | VIEWE |
| Modèle | `UEDX80480043E-WB-A` |
| Référence du kit écran | `PLCM-UEDX80480043E-WB-A` |
| Microcontrôleur | ESP32-S3 |
| Écran | TFT IPS tactile capacitif, 4,3 pouces |
| Résolution | **800 × 480 pixels** |

- [Fiche produit du fabricant VIEWE](https://viewedisplay.com/product/esp32-4-3-inch-800x480-rgb-ips-tft-display-touch-screen-arduino-lvgl/)
- [Boutique VIEWE sur AliExpress](https://www.aliexpress.com/store/1103793083)

Cet écran est proposé sur AliExpress. Rechercher la référence **UEDX80480043E-WB-A** ou celle du kit **PLCM-UEDX80480043E-WB-A**.

> [!WARNING]
> Il existe également une version 4,3 pouces en **480 × 272 pixels**. Ne pas choisir cette version : le BURC V2 utilise l'écran **800 × 480 pixels**. La référence imprimée sur le PCB peut être identique sur les deux versions ; vérifier impérativement la résolution de l'écran et la variante choisie avant de commander.

## Raccordements de l'écran BURC

![Raccordements de l'écran BURC V2](./raccordements-ecran-burc.png)

| Fonction | Point de raccordement |
| --- | --- |
| CPPM/SBUS Output | GPIO17 (connecteur J2) |
| Entrée radio SBUS / CPPM / UART Lua | GPIO18, broche 11 du module ESP32-S3 |
| SDA vers option POD360 | GPIO19 (J2) |
| SCL vers option POD360 | GPIO20 (J2) |
| Alimentation option POD360 | 3,3 V et GND (J2) |
| Alimentation écran BURC | +5 V sur la pastille gauche de D3 et GND |

Le raccordement +5 V indiqué correspond au montage BURC V2 ; souder le fil sur la pastille gauche de D3, sans relier les deux pastilles de la diode.

## Choisir une liaison radio

Le BURC n'est pas réservé à la TX16S. La sortie du BURC et l'entrée des voies de la radiocommande sont indépendantes. Les deux se configurent **par modèle** dans RCUL Studio Écrans, rubrique **Écolage et transmission · Ce modèle**.

| Besoin | Sortie BURC (GPIO17) | Entrée BURC (GPIO18) |
| --- | --- | --- |
| Radio EdgeTX avec port série LUA et entrée d'écolage SBUS | SBUS OUT adapté à la radio | UART — EdgeTX Lua (AUX1) |
| Radio avec entrée d'écolage SBUS et une sortie SBUS distincte | SBUS OUT adapté à la radio | SBUS IN |
| Radio avec entrée d'écolage CPPM et une sortie CPPM distincte | CPPM OUT | CPPM IN |
| Radio avec entrée d'écolage uniquement, sans besoin de lire les voies radio | SBUS OUT ou CPPM OUT | Entrée désactivée |

Il est également possible de combiner une sortie SBUS avec une entrée CPPM, ou une sortie CPPM avec une entrée SBUS ou UART Lua, si la radio dispose des interfaces correspondantes. Une radio sans EdgeTX n'a pas besoin de Lua lorsqu'elle fournit une sortie SBUS ou CPPM compatible. Une prise d'écolage n'est pas nécessairement bidirectionnelle.

> [!WARNING]
> **Les GPIO17 et GPIO18 du BURC sont des signaux logiques 3,3 V. Ne jamais leur appliquer du 5 V, VBAT ou un niveau RS-232.** Si une sortie de radio délivre du 5 V, intercaler une adaptation de niveau adaptée au signal, par exemple un buffer à entrée tolérante au 5 V alimenté en 3,3 V ([SN74LVC1G125](https://www.ti.com/lit/ds/symlink/sn74lvc1g125.pdf) avec OE à GND). Vérifier le brochage, le niveau et la polarité auprès de la documentation du fabricant. Relier les masses. L'alimentation de l'écran à 5 V (D3) est indépendante des niveaux logiques. Voir la [fiche ESP32-S3 d'Espressif](https://documentation.espressif.com/esp32-s3_datasheet_en.pdf).

### Quand GPIO18 est-il nécessaire ?

Pour les boutons, curseurs, commandes Xany/Sextet, POD360 tactiles et POD360 physiques en mode manuel AS5600/ADS1115, GPIO18 est facultatif. Il devient nécessaire pour récupérer les axes du joystick de la radio ou une voie radio utilisée comme source de puissance des POD. En l'absence de besoin, choisir **Entrée désactivée** et laisser GPIO18 déconnecté.

### Raccordement TX16S — baie JR seule

Ce montage utilise trois connexions : **VBAT, GND et S.PORT**, sans câble AUX1. Il convient lorsque le BURC n'a pas besoin de recevoir les voies radio.

| Baie JR TX16S | Interface / BURC V2 |
| --- | --- |
| VBAT | IN+ du régulateur abaisseur MP1584 |
| GND | IN− et OUT− du MP1584, GND BURC |
| S.PORT | GPIO17 (sortie SBUS du BURC vers l'entrée d'écolage) |
| OUT+ du MP1584 | +5 V sur la pastille gauche de D3 |

> [!IMPORTANT]
> Régler et mesurer la sortie du MP1584 à **5 V** avant de brancher l'écran. Ne jamais alimenter D3 directement depuis VBAT, ni ponter les deux pastilles de D3.

### Raccordement TX16S — baie JR + AUX1 Lua

![Liaisons TX16S et BURC via AUX1 Lua](liaison-lua.fr.svg)

Le BURC transmet ses commandes à la TX16S via la baie JR et reçoit les 16 voies de sortie de la radio par AUX1. Le script Lua ne modifie pas EdgeTX ni les mixages. La TX16S conserve son rôle d'émetteur vers le modèle. Cette méthode nécessite une radio EdgeTX disposant d'un port série matériel configurable en LUA.

#### 1. Copier le script sur la carte SD de la radio

1. [Télécharger **rcul.lua**](rcul.lua?raw=1). Vérifier que le fichier se nomme exactement `rcul.lua`, et non `rcul.lua.txt`.
2. Connecter la radio à l'ordinateur en mode stockage USB, ou insérer sa carte microSD dans l'ordinateur.
3. Copier le script dans le dossier `/SCRIPTS/FUNCTIONS/` de **la carte SD de la radiocommande**, pas celle du BURC.
4. Éjecter la carte proprement puis redémarrer la radio.

```text
SD de la TX16S/
└── SCRIPTS/
    └── FUNCTIONS/
        └── rcul.lua
```

#### 2. Régler le port AUX1 — sur la radio

- Appuyer sur **SYS** et ouvrir l'onglet **Hardware / Matériel**.
- Dans **Serial Port / Port série**, régler **AUX1 = LUA**.
- Laisser l'autre port non affecté à LUA pour cette liaison.
- Désactiver **Port Power** s'il n'est pas utilisé ; le BURC est alimenté séparément par le régulateur de la baie JR.

Raccorder uniquement le signal **TX d'AUX1 → GPIO18** et la masse commune ; ne raccorder ni RX AUX1 ni le +5 V d'AUX1. Le script fixe lui-même la vitesse à 115200 bauds, 8N1, non inversé.

#### 3. Activer le script dans le modèle EdgeTX

Appuyer sur **MDL**, sélectionner le modèle utilisé et ouvrir **Fonctions spéciales**. Ajouter une nouvelle ligne :

![Configuration de la fonction spéciale Lua dans EdgeTX](fonction-lua.fr.svg)

| Champ | Réglage |
| --- | --- |
| Interrupteur | ON (ou un interrupteur libre) |
| Fonction | Script Lua |
| Script | rcul |
| Répétition | ON, si ce champ est proposé |
| Activer | Oui |

Cette fonction spéciale doit être active pour chaque modèle qui utilise le BURC en mode UART Lua. Un script autonome peut interrompre l'exécution des scripts de fonction : ne pas le lancer pendant le pilotage.

#### 4. Configurer l'écolage — sur la radio TX16S

Les réglages suivants sont identiques avec ou sans AUX1 :

| Paramètre du modèle EdgeTX | Réglage |
| --- | --- |
| Module RF interne | Selon le récepteur utilisé |
| Module RF externe | OFF |
| Mode d'écolage | Master / SBUS Module |

Configurer les mixages du modèle pour reprendre uniquement les voies d'écolage correspondant aux commandes BURC (sources TR1 à TR16 selon le modèle). Vérifier leur fonctionnement dans le moniteur de voies de la TX16S. Garder les axes et voies de puissance des POD affectés aux sources radio souhaitées.

#### 5. Configurer le BURC — sur le PC, dans Écrans

Sélectionner le modèle puis **Écolage et transmission · Ce modèle**.

| Paramètre | Baie JR seule | Baie JR + AUX1 Lua |
| --- | --- | --- |
| Sortie radio GPIO17 | SBUS OUT Futaba — TX non inversé | SBUS OUT Futaba — TX non inversé |
| Entrée radio GPIO18 | Entrée désactivée | **UART — EdgeTX Lua (AUX1)** |
| Vitesse SBUS | NORMAL — 14 ms | NORMAL — 14 ms |
| Répétitions REP | REP 2 — 3 trames par symbole | REP 2 — 3 trames par symbole |
| Debug série radio | Non | Oui pour la mise en service, puis Non |

Utiliser un firmware BURC et une version d'Écrans disposant du mode sélectionné. Exporter le fichier de configuration dans `/CONFIG/burc_config.json` sur la **SD du BURC**, puis le redémarrer.

#### 6. Vérifier la communication

Avec le debug série activé, connecter le BURC au PC et ouvrir le moniteur série à 115200 bauds. Les compteurs `[LUA RX]` indiquent l'état de réception (~20 trames/s), et `[LUA CH]` affiche les 16 valeurs internes.

- `LIVE` : réception active ; `OK` progresse d'environ 20 par seconde.
- Pour une voie EdgeTX standard, les valeurs min/centre/max sont **173 / 992 / 1811**.
- `WAIT/LOST` : absence de trame valide. Vérifier le script, le port, le câblage et la fonction spéciale.
- Après 250 ms sans trame valide, la réception est invalidée ; la puissance des POD dépendant des voies entrantes est mise à zéro lors de l'actualisation des commandes. La reprise est automatique au retour des trames. Les commandes tactiles restent indépendantes de cette entrée.

Faire les contrôles de mise en service et de coupure/reconnexion sans propulsion raccordée. Le mode Lua transporte les sorties du mixeur EdgeTX, pas des trames SBUS physiques sur AUX1.

### Autres radiocommandes — SBUS ou CPPM

**SBUS :** relier la sortie SBUS de la radio à GPIO18 si ses voies sont nécessaires, et sélectionner **SBUS IN**. Choisir la polarité de réception selon le signal fourni. Pour transmettre les commandes BURC, connecter GPIO17 à une entrée d'écolage SBUS compatible et choisir SBUS OUT Futaba ou SBUS OUT selon la polarité attendue par la radio.

**CPPM :** relier GPIO17 à l'entrée d'écolage CPPM de la radio et choisir **CPPM OUT**. Si la radio fournit une sortie CPPM distincte, la relier à GPIO18 et choisir **CPPM IN**. Régler le front de réception, le nombre de voies, la polarité de sortie et la période CPPM en fonction du matériel. La durée de trame doit pouvoir contenir toutes les voies. Si seule une entrée d'écolage existe, désactiver l'entrée GPIO18 du BURC.

Dans tous les cas, consulter la notice de la radio pour le brochage et l'activation de l'écolage. L'interface doit être compatible 3,3 V et les masses communes. Les ports série USB, télémétrie, CRSF et iBUS ne sont pas directement des entrées/ sorties d'écolage SBUS ou CPPM.

**Documentation EdgeTX :** [Matériel et ports série](https://manual.edgetx.org/color-radios/radio-settings/hardware) · [Fonctions spéciales](https://manual.edgetx.org/color-radios/model-settings/special-functions) · [Écolage](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer).

## Carte microSD — configuration et images

**[Télécharger l'archive SD BURC d'exemple (ZIP)](BURC_SD_exemple.zip?raw=1)**

Cette archive fournit l'arborescence et le fichier de configuration d'exemple [PORTO](../../exemples/PORTO/), déjà publié. Le modèle PORTO conserve ses paramètres d'origine et utilise des icônes intégrées : aucun fichier image externe n'est nécessaire pour l'essayer. Aucun firmware n'est inclus.

### Préparer la carte

1. Sauvegarder la carte SD existante. Pour une nouvelle carte, privilégier **FAT32**.
2. Décompresser l'archive directement à la racine de la carte SD, sans ajouter un dossier intermédiaire.
3. Pour utiliser ses propres modèles, remplacer uniquement `CONFIG/burc_config.json` par le fichier exporté depuis RCUL Studio Écrans. Ne pas écraser une configuration personnalisée par inadvertance.
4. Redémarrer le BURC. Vérifier les réglages de transmission et les commandes avant de connecter la propulsion et les actionneurs.

```text
SD/
├── CONFIG/
│   ├── burc_config.json
│   └── podjoy.json       (facultatif, non fourni)
├── IMAGES/              (photos et vues bateau)
├── ICONS/               (icônes personnalisées)
└── UPDATE/              (option de mise à jour)
```

- **`/CONFIG/burc_config.json`** : configuration des modèles, pages, commandes et réglages radio ; 1 à 10 modèles, 512 Kio maximum.
- `/CONFIG/podjoy.json` : réglages du joystick POD facultatifs ; valeurs par défaut en son absence.
- `/UPDATE/fw.bin` : emplacement réservé au binaire applicatif de mise à jour du firmware, uniquement lorsque souhaité. Ne pas y copier une archive ZIP ni un fichier de flash complet. Le firmware retire ce fichier après une installation réussie.

### Formats des images

| Ressource | Format | Dimensions et emplacement |
| --- | --- | --- |
| Photo de modèle à l'accueil | PNG recommandé, JPEG possible | Maximum 2048 × 2048 px, affichage dans une zone 100 × 90 px. Exemple : `/IMAGES/porto.png` |
| Vue interactive du bateau | PNG | **800 × 480 px exactement**, dans `/IMAGES/` |
| Grande icône personnalisée | PNG, fond transparent conseillé | **56 × 56 px**, exemple `/ICONS/burc_001_56.png` |
| Petite icône personnalisée | PNG, fond transparent conseillé | **32 × 32 px**, exemple `/ICONS/burc_001_32.png` |

Dans RCUL Studio Écrans, rubrique **Modèles**, choisir la photo d'accueil ou renseigner son chemin sur la carte SD (par exemple `/IMAGES/porto.png`). Le fichier JSON contient le chemin de l'image ; copier également la photo dans le dossier `IMAGES`.

Écrans génère automatiquement le fond PNG 800 × 480 des vues bateau et les deux tailles d'icônes personnalisées dans son archive SD. Le JSON référence le fichier `_56.png`, et le BURC choisit le fichier `_32.png` pour les petits boutons. Les photos d'accueil doivent actuellement être copiées séparément.


## Option POD360 — carte de gestion des AS5600

![Montage de la carte d'extension POD360 et raccordements](../../impression-3d/BURC/Boitier/montage-carte-option-pod360.png)

L'extension optionnelle permet de gérer les deux POD360. Elle utilise un multiplexeur I²C TCA9548A et un convertisseur analogique-numérique ADS1115.

| Carte d'extension POD360 | Écran BURC |
| --- | --- |
| VCC | 3,3 V |
| GND | GND |
| SDA | GPIO19 |
| SCL | GPIO20 |

Les deux connecteurs POD possèdent chacun les cinq signaux dans l'ordre **VCC, GND, SDA, SCL, ANA**, de haut en bas sur le schéma.

Voir aussi la [page de fabrication BURC POD](../Burc_pod/).

Voir le [montage mécanique de l'option POD360](../../impression-3d/BURC/Boitier/#option-pod360--carte-de-gestion-des-as5600).

## Impression 3D

- [Boîtier et support TX16S pour BURC](../../impression-3d/BURC/)
