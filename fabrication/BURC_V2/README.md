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
| SBUS Input | GPIO18, broche 11 du module ESP32-S3 |
| SDA vers option POD360 | GPIO19 (J2) |
| SCL vers option POD360 | GPIO20 (J2) |
| Alimentation option POD360 | 3,3 V et GND (J2) |
| Alimentation écran BURC | +5 V sur la pastille gauche de D3 et GND |

Le raccordement +5 V indiqué correspond au montage BURC V2 ; souder le fil sur la pastille gauche de D3, sans relier les deux pastilles de la diode.

## Raccordement à la RadioMaster TX16S par la baie JR

Ce montage permet d'envisager un BURC enfichable dans la baie JR de la TX16S. Il utilise uniquement trois connexions : **VBAT, GND et S.PORT**.

### Alimentation et signal

| Baie JR de la TX16S | Interface / BURC V2 |
| --- | --- |
| VBAT | Entrée IN+ du régulateur abaisseur MP1584 |
| GND | IN− et OUT− du MP1584, GND du BURC (masse commune) |
| S.PORT | GPIO17 (sortie SBUS du BURC, entrée d'écolage de la TX16S) |
| Sortie OUT+ du MP1584 | +5 V sur la pastille gauche de D3 du BURC |

> [!IMPORTANT]
> La tension VBAT de la baie JR ne doit pas être raccordée directement au BURC. Régler et mesurer la sortie du MP1584 à **5 V** avant de brancher l'écran. Ne pas relier les deux pastilles de D3. Vérifier également la tension disponible en charge et les niveaux logiques du signal S.PORT.

### Configuration EdgeTX et BURC

#### 1. Sur la radio TX16S — EdgeTX

Dans les paramètres du modèle actif de la radiocommande :

| Paramètre | Réglage |
| --- | --- |
| Module RF interne | Selon le récepteur utilisé |
| Module RF externe | OFF |
| Mode d'écolage | Master / SBUS Module |

Configurer les voies d'écolage dans les mixages du modèle EdgeTX pour reprendre uniquement les voies de commandes BURC nécessaires, et vérifier leur fonctionnement dans le moniteur de voies.

#### 2. Sur le PC — RCUL Studio Écrans

Dans le modèle BURC, rubrique **Écolage et transmission · Ce modèle** :

| Paramètre | Réglage |
| --- | --- |
| Sortie radio (GPIO17) | **SBUS OUT Futaba — TX non inversé** |
| Entrée radio (GPIO18) | Entrée désactivée |
| Vitesse SBUS | NORMAL — 14 ms |
| Répétitions supplémentaires REP | REP 2 — 3 trames par symbole |
| Debug série radio | Non |

### GPIO18 : entrée SBUS optionnelle

L'entrée GPIO18 (TX16S vers BURC) n'est pas nécessaire pour les boutons, curseurs, commandes Xany/Sextet, POD360 tactiles ou POD360 physiques en mode manuel avec AS5600 et ADS1115. Elle est nécessaire si le BURC doit récupérer les axes du joystick de la radio ou une voie radio utilisée comme source de puissance des POD.

Avec le montage à trois connexions, laisser GPIO18 non connecté, désactiver l'entrée radio et **ne pas utiliser les modes POD dépendant des voies radio entrantes**.

> [!NOTE]
> Le réglage radio ci-dessus a été validé sur une TX16S. Le montage complet à trois fils et l'alimentation par MP1584 restent à vérifier sur les deux générations TX16S MK1 et MK2. Effectuer les premiers essais avec la propulsion et les actionneurs déconnectés.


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

Dans le modèle Écrans, renseigner explicitement le chemin de la photo (`model.image`, par exemple `/IMAGES/porto.png`). Le JSON stocke le chemin, pas la photo. Cela évite également la différence entre les noms historiques `modèle1.png` et `modele1.png`.

Écrans génère automatiquement le fond PNG 800 × 480 des vues bateau et les deux tailles d'icônes personnalisées dans son archive SD. Le JSON référence le fichier `_56.png`, et le BURC choisit le fichier `_32.png` pour les petits boutons. Les photos d'accueil doivent actuellement être copiées séparément.

> [!NOTE]
> Le chemin réellement lu est `/CONFIG/burc_config.json`. Certains anciens écrans d'aide mentionnent à tort `/burc_config.json` à la racine. Le dossier historique `/sextet/modele.json` n'est utile que pour d'anciennes configurations.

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
