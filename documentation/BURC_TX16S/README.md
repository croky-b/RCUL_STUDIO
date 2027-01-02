# Installer BURC V2 sur une RadioMaster TX16S (EdgeTX)

**Français** · [English](README.en.md)

Ce guide part d'un BURC neuf et d'un modèle TX16S. Il explique comment envoyer les commandes tactiles RCUL à un bateau par la radio, conserver les commandes habituelles des manches et, si nécessaire, renvoyer les axes de la radio au BURC avec AUX1 ou AUX2 et Lua.

## 1. Comprendre les deux liaisons

![Schéma des liaisons TX16S et BURC](../../fabrication/BURC_V2/liaison-lua.fr.svg)

*Le schéma représente AUX1 ; sur TX16S MK2, J2/AUX2 peut assurer exactement la même liaison UART.*

- **GPIO17 → S.PORT de la baie JR** : le BURC envoie ses messages Xany ou Sextet à l'entrée d'écolage de la radio au format SBUS. La radio les transmet au récepteur du bateau via son module RF habituel.
- **AUX1 ou AUX2 (TX réel) → GPIO18** (facultatif) : la radio renvoie ses 16 voies de sortie au BURC via le script Lua, notamment les axes et la puissance des POD360. Ce câble n'est pas nécessaire pour les boutons, curseurs et commandes tactiles ou les POD physiques en mode manuel AS5600/ADS1115.
- Le BURC est une source de commandes supplémentaire ; il ne remplace ni la radio, ni le récepteur, ni les mixages habituels.

## 2. Matériel et logiciels

- RadioMaster TX16S avec EdgeTX et le mode **Master / SBUS Module** disponible. Pour l'option Lua, un port AUX1 ou AUX2 configurable en **LUA** est nécessaire.
- Écran BURC V2 VIEWE `UEDX80480043E-WB-A`, ESP32-S3, **800 × 480** pixels (pas la version 480 × 272).
- Régulateur abaisseur MP1584, câbles et carte microSD pour le BURC ; carte SD EdgeTX habituelle dans la TX16S.
- [RCUL Studio](https://github.com/croky-b/RCUL_STUDIO/releases/latest), applications **Cartes** et **Écrans**.
- [Firmware BURC](https://github.com/croky-b/RCUL_STUDIO_UPDATE), à choisir pour le matériel exact. Utiliser les versions de BURC et d'Écrans disposant du mode radio souhaité.
- Pour fabriquer et monter l'écran : [dossier BURC V2](../../fabrication/BURC_V2/) et [boîtier/support TX16S](../../impression-3d/BURC/).

## 3. Installer le firmware du BURC

Si le BURC est déjà opérationnel, passer à la configuration et utiliser seulement une mise à jour normale si nécessaire.

1. Télécharger le pack complet BURC dans le [dépôt des firmwares](https://github.com/croky-b/RCUL_STUDIO_UPDATE). Fermer les moniteurs série et autres programmes utilisant le port USB.
2. Connecter le BURC seul au PC par USB de données. Débrancher toute autre alimentation et garder propulsion/actionneurs hors tension.
3. Dans **Studio Cartes → Mises à jour → Installer sur une nouvelle carte**, charger le pack complet et sélectionner BURC V2. Vérifier la concordance du matériel.
4. Si rien ne doit être conservé dans la Flash interne, choisir **Réinstallation complète**. Cette procédure efface le programme et les réglages internes.
5. Pour le BURC, choisir **BOOT manuel** : maintenir BOOT, appuyer sur RESET, relâcher RESET puis BOOT. Sélectionner le port de programmation et suivre les confirmations.
6. Attendre la fin de l'installation et la vérification des segments. Débrancher entièrement l'alimentation, puis reconnecter l'USB sans toucher à BOOT/RESET.
7. Vérifier que le BURC démarre. Voir la [procédure détaillée de programmation](https://github.com/croky-b/RCUL_STUDIO_UPDATE) en cas de difficulté.

## 4. Câbler la TX16S et le BURC

Radio et BURC éteints, effectuer les connexions suivantes. Utiliser le [repérage des points du BURC](../../fabrication/BURC_V2/raccordements-ecran-burc.png) et respecter le brochage de la radio.

| TX16S | Destination |
| --- | --- |
| JR VBAT | MP1584 IN+ |
| JR GND | MP1584 IN−/OUT− et GND BURC |
| JR S.PORT | GPIO17 (sortie SBUS du BURC) |
| MP1584 OUT+ | +5 V sur la pastille gauche de D3 du BURC |
| AUX1 ou J2/AUX2 : TX réel (facultatif) | GPIO18 (entrée Lua du BURC) |
| AUX1 ou J2/AUX2 : GND (facultatif) | GND commun |

> [!WARNING]
> **GPIO17 et GPIO18 : logique 3,3 V uniquement.** Ne jamais appliquer de 5 V ou VBAT à ces broches. Le +5 V d'alimentation va uniquement au point D3 prévu ; ne pas ponter les deux pastilles de D3. Régler et mesurer le MP1584 à 5 V avant de connecter l'écran. Pour une radio ou une interface délivrant 5 V en sortie logique, utiliser une adaptation de niveau. Ne pas relier l'entrée RX réelle ni la broche d'alimentation du port AUX au BURC.

Ne pas mettre en parallèle deux alimentations 5 V non prévues pour cela. Pour un branchement USB de programmation ou de diagnostic, respecter l'alimentation autorisée de l'écran.

### Choisir le raccordement UART : AUX1 ou AUX2

| Solution | Raccordement |
| --- | --- |
| **AUX2 (TX16S MK2) — sans soudure sur la carte mère** | Utiliser le connecteur interne J2 à 4 broches (MX1.25) avec le câble adapté. Connecter le TX réel à GPIO18 et GND à la masse commune. Laisser les deux autres broches déconnectées. |
| **AUX1 — solution alternative** | Récupérer le signal TX et la masse d'AUX1. Pour un câblage interne, souder les deux fils sur les points AUX1 identifiés de la carte mère, radio éteinte et batterie débranchée. Cette solution permet de conserver le firmware EdgeTX avec Bluetooth si souhaité. |

> [!IMPORTANT]
> Sur le connecteur J2 documenté de la MK2, les indications RX et TX de la sérigraphie sont inversées : la sortie TX réelle est indiquée RX. Vérifier le brochage de la révision de carte mère avant tout raccordement. Voir le [câblage J2 documenté par Head Tracker](https://headtracker.gitbook.io/head-tracker/getting-started/wiring/option-3-bridged/radio-master-tx16s-mk2). Les deux solutions utilisent la même entrée GPIO18 du BURC ; ne jamais raccorder les deux sorties TX ensemble.

Si le menu Matériel ne propose pas AUX2, suivre la procédure EdgeTX ci-dessous (section 8).

## 5. Configurer la TX16S : RF et écolage

Créer ou dupliquer un modèle EdgeTX pour ne pas écraser les réglages d'un bateau existant.

Sur la radio, appuyer sur **MDL → Configuration du modèle (Model Setup)** :

| Rubrique | Réglage |
| --- | --- |
| Module RF interne | Protocole et récepteur habituels du bateau |
| Module RF externe | OFF |
| Écolage (Trainer) | **Master / SBUS Module** |

La radio reste appairée au récepteur du bateau, et non au BURC. Le port S.PORT de la baie JR est utilisé ici comme **entrée** d'écolage. Si l'option Master / SBUS Module n'est pas présente, installer une version EdgeTX adaptée au modèle exact de radio qui dispose de cette option, ou utiliser une autre liaison d'écolage compatible.

Le menu **SYS → Écolage (Trainer)**, qui sert à substituer les quatre manches d'un élève, n'est pas le mappage recherché ici. Pour un modèle sans écolage élève, laisser les quatre substitutions OFF. Les commandes BURC seront importées par les sources directes TR dans les **Mixages** : il n'est pas nécessaire d'affecter une fonction spéciale « Trainer — Axes » qui pourrait remplacer les manches. Ne modifier aucun réglage d'écolage utilisé par un autre modèle sans sauvegarde.

## 6. Choisir les voies RCUL dans Écrans

Dans **RCUL Studio Écrans**, ouvrir ou créer un modèle BURC, puis **Écolage et transmission · Ce modèle**.

| Paramètre | Baie JR seule | Baie JR + AUX1 ou AUX2 Lua |
| --- | --- | --- |
| Sortie GPIO17 | SBUS OUT — TX inversé | SBUS OUT — TX inversé |
| Entrée GPIO18 | Entrée désactivée | UART — EdgeTX Lua (AUX1) |
| Vitesse SBUS | NORMAL — 14 ms | NORMAL — 14 ms |
| REP | REP 2 — 3 trames par symbole | REP 2 — 3 trames par symbole |
| Debug série radio | Non | Oui pendant la configuration |

Pour le S.PORT de la baie JR de la TX16S, choisir **SBUS OUT — TX inversé**, et non Futaba. Ce réglage est indépendant de l'entrée UART/Lua facultative.

Choisir le protocole de réception correspondant à celui configuré dans les cartes : **Xany classique** ou **Sextet**. Le format, les voies et les messages doivent être cohérents entre Écrans et Cartes.

### Exemple concret — PORTO en Xany classique

L'exemple [PORTO](../../exemples/PORTO/) montre un remorqueur avec Sound & Smoke S3. Les commandes tactiles sont regroupées dans deux messages. Les gaz restent une commande normale de la TX16S.

| Élément | Format/configuration Écrans | Voie BURC |
| --- | --- | --- |
| M1 | SW : 8 contacts | 6 |
| M2 | PROP 8 bits + SW : 4 contacts | 7 |
| Gaz | Commande directe de la radio, pas un message Xany | CH3 de la TX16S |

| Commande tactile | Affectation |
| --- | --- |
| Corne | M1:C1 |
| Ancre | M1:C2 |
| Mouettes | M1:C3 |
| Ambiance | M1:C4 |
| Cloche | M1:C5 |
| Démarrage/arrêt moteur | M2:C1 |
| Volume | M2:P |

Un message Xany transporte plusieurs contacts et éventuellement une valeur proportionnelle et/ou angulaire sur une seule voie radio. **Il ne faut pas créer un mixage EdgeTX pour chaque bouton.** Un mixage par voie contenant un message suffit.

### Exemple d'extension — Xany jusqu'à six messages

Le tableau ci-dessous est une proposition de réservation, pas une obligation. Activer uniquement les messages utilisés. Choisir des voies libres et conserver les voies de gaz, gouvernail et autres commandes existantes.

| Message | Voie BURC | Source de mixage TX16S | Sortie RF |
| --- | ---: | --- | --- |
| M1 | 6 | TR6 | CH6 |
| M2 | 7 | TR7 | CH7 |
| M3 | 8 | TR8 | CH8 |
| M4 | 9 | TR9 | CH9 |
| M5 | 10 | TR10 | CH10 |
| M6 | 11 | TR11 | CH11 |

Les formats de chaque M doivent correspondre à ceux de Cartes. Les destinations POD éventuellement incluses en Xany suivent la voie du message auquel elles sont affectées.

### Exemple — Sextet et POD360

En Sextet, les messages M1 à M4 peuvent partager une voie principale. Les analogiques A1 à A4 peuvent utiliser cette voie commune (réglage 0 dans Écrans) ou une voie dédiée. Chaque POD peut être envoyé sur sa propre voie.

| Fonction | Exemple de voie configurée dans Écrans | Source TX16S | Sortie RF |
| --- | ---: | --- | --- |
| Commandes Sextet communes | 6 | TR6 | CH6 |
| A1 dédié (si utilisé) | 8 | TR8 | CH8 |
| POD gauche | 12 | TR12 | CH12 |
| POD droit | 13 | TR13 | CH13 |

Si une analogique reste sur la voie commune, ne pas ajouter de mixage séparé. Les voies de cet exemple sont modifiables ; reporter les mêmes choix dans les cartes de réception.

## 7. Mapper les voies d'écolage dans les mixages EdgeTX

![Correspondance BURC, mixages EdgeTX et voies de réception — PORTO](mappage.fr.svg)

**TR6 n'est pas CH6** : TR6 est la voie 6 reçue par l'entrée d'écolage ; CH6 est la voie que la TX16S transmet au récepteur. Le numéro identique est choisi ici volontairement pour simplifier la configuration.

### Ajouter M1 sur CH6, étape par étape

1. Sur la radio, appuyer sur **MDL** puis ouvrir **Mixages (Mixes)**.
2. Sélectionner la sortie **CH6**. Vérifier qu'elle ne commande pas déjà une fonction nécessaire.
3. Ajouter une ligne de mixage sur CH6 et ouvrir ses réglages.
4. Dans **Source**, sélectionner la catégorie des entrées d'écolage / Trainer et choisir **TR6** (libellé équivalent selon la langue EdgeTX). Ne pas choisir CH6 comme source.
5. Appliquer les paramètres suivants, puis revenir à la liste :

![Réglages principaux de la ligne CH6](mixage.fr.svg)

| Champ sur l'écran principal EdgeTX | Valeur |
| --- | --- |
| Nom (facultatif) | BURCM1 |
| Source | TR6 |
| Ratio / Weight | 100 % |
| Décalage / Offset | 0 % |
| Interrupteur | --- (toujours actif) |
| Courbe | Diff 0 % (linéaire) |

Voir [l'écran réel de configuration des mixages dans le manuel EdgeTX](https://manual.edgetx.org/color-radios/model-settings/inputs-mixes-and-outputs/mixes).

6. Refaire exactement la même opération sur **CH7**, avec la source **TR7** et le nom BURCM2.

La liste des mixages doit alors contenir :

```text
CH3    +100%  [source de gaz habituelle]
CH6    +100%  TR6     BURCM1
CH7    +100%  TR7     BURCM2
```

CH1, CH2, CH3, CH4 et les autres voies déjà utilisées conservent leurs propres mixages. La source de gaz ci-dessus est illustrative : conserver celle de votre modèle.

Sur les voies attribuées au protocole, dans l'onglet **Sorties (Outputs)**, conserver Min −100 %, Max +100 %, subtrim 0, centre 1500 µs, sens normal et aucune courbe. Ne pas ajouter de trim, expo, autre mixage ou ralentissement : cela modifierait les symboles RCUL.

> [!IMPORTANT]
> Les voies RCUL transportent des messages codés, non des positions de servo. Réserver chacune à sa seule transmission et s'assurer que le module RF et le récepteur transmettent toutes les voies utilisées. Par exemple, un plan utilisant CH13 nécessite que le lien radio transporte au moins 13 voies. Ne pas écraser une voie de propulsion ou de sécurité.

### Configuration différente des numéros

Si M1 sort du BURC sur la voie 6 mais doit arriver sur CH10 du récepteur, créer CH10 ← TR6 dans EdgeTX et configurer M1 sur CH10 dans Cartes. Garder une seule destination pour ce message. La configuration la plus simple reste TR6 → CH6.

## 8. Installer Lua si le BURC doit lire les voies radio

Cette section est facultative. Pour les commandes tactiles uniquement, conserver **Entrée désactivée**.

### Libérer AUX2 si le Bluetooth occupe ce port (TX16S MK2)

Le connecteur J2/AUX2 est utilisable avec Lua si le firmware EdgeTX a été compilé **sans le support Bluetooth**. L'absence physique d'un module Bluetooth ou sa désactivation dans les réglages ne suffit pas : si le firmware inclut `BLUETOOTH=YES`, AUX2 est réservé et disparaît du menu Matériel. Avec EdgeTX 2.12.6 pour TX16S, Bluetooth est désactivé par défaut et AUX2 est activé ([code source EdgeTX](https://github.com/EdgeTX/edgetx/blob/v2.12.6/radio/src/targets/horus/CMakeLists.txt)).

Si AUX2 est absent et que l'on souhaite utiliser J2 :

1. Sauvegarder intégralement la carte SD de la radio (modèles, réglages et scripts) et conserver une copie du firmware actuel. Garder les actionneurs hors tension.
2. Ouvrir [EdgeTX Buddy — CloudBuild](https://buddy.edgetx.org/#/flash?source=cloudbuild) dans Chrome ou Edge. Sélectionner la version stable compatible (2.12.6 lors de cette procédure), puis **RadioMaster TX16S / TX16S Mark II**.
3. Dans les drapeaux, choisir la langue FR si souhaité. **Ne pas ajouter le drapeau Bluetooth** (ou le supprimer avec le bouton − s'il est présent). Pour cette cible, il est désactivé par défaut ; le choix OUI l'activerait et masquerait AUX2.
4. Radio complètement éteinte, brancher l'USB-C supérieur de la TX16S au PC en mode DFU, sans toucher aux trims ni au bouton Power.
5. Cliquer sur **Flash via USB**, sélectionner **STM32 BOOTLOADER (0483:DF11)**, puis lancer le flash. Si Windows affiche un point d'exclamation sur STM32 BOOTLOADER, suivre le [dépannage des pilotes EdgeTX](https://manual.edgetx.org/installing-and-updating-edgetx/having-trouble-updating) (ImpulseRC Driver Fixer). Attendre la confirmation de fin avant de débrancher l'USB.
6. Redémarrer normalement la TX16S, actualiser la SD si nécessaire en conservant les modèles et les scripts, puis vérifier **SYS → Matériel** : AUX2 est disponible lorsque le firmware ne réserve pas ce port au Bluetooth. Vérifier les réglages, les voies et les modèles avant toute remise en service.

Si le support Bluetooth doit être conservé, utiliser AUX1 avec le raccordement interne par soudure décrit en section 4 ; aucun changement de firmware radio n'est nécessaire pour cette solution si AUX1 propose déjà le mode LUA.

### Installer et activer le script RCUL

1. [Télécharger rcul.lua](../../fabrication/BURC_V2/rcul.lua?raw=1). Le nom doit être exactement `rcul.lua`.
2. Connecter la TX16S en mode stockage USB, ou insérer sa carte microSD dans le PC. Copier le fichier dans **la carte SD de la radio** :
   
   ```text
   SCRIPTS/FUNCTIONS/rcul.lua
   ```

3. Sur la radio, appuyer sur **SYS → Matériel (Hardware) → Port série (Serial Port)** et choisir **AUX2 = LUA** pour J2 sur la MK2, ou **AUX1 = LUA** si le raccordement utilise AUX1. Ne pas affecter un deuxième port à LUA. Port Power peut rester désactivé si inutilisé.
4. Appuyer sur **MDL → Fonctions spéciales** et créer le réglage illustré :

![Réglages de la fonction spéciale Lua](../../fabrication/BURC_V2/fonction-lua.fr.svg)

| Champ | Valeur |
| --- | --- |
| Interrupteur | ON |
| Fonction | Script Lua |
| Script | rcul |
| Répétition | ON si proposée |
| Activer | Oui |

5. Dans Écrans, activer **UART — EdgeTX Lua (AUX1)** pour le modèle. Ce libellé désigne le mode UART/Lua du BURC : il convient également à AUX2. Le script `rcul.lua` n'impose pas de numéro de port et le firmware BURC reste identique.
6. Affecter dans les réglages POD du BURC les **voies de sortie CH1 à CH16 de la radio** correspondant aux axes ou à la puissance souhaités. Ce ne sont pas les numéros TR. Par exemple, si CH3 contient les gaz, choisir 3 pour la source de puissance lorsqu'elle doit suivre les gaz. Ne pas assigner à un axe de joystick une voie portant un message RCUL.

Le script transmet environ 20 fois par seconde les 16 valeurs finales du mixeur EdgeTX, à 115200 bauds, 8N1 non inversé. Il n'ajoute pas une nouvelle voie RF. Éviter de lancer un script autonome pendant le pilotage, car il peut suspendre les scripts de fonction.

## 9. Préparer la SD BURC et configurer la réception

1. Formater une nouvelle carte microSD en FAT32 ou sauvegarder les contenus existants. Voir [arborescence et formats d'images](../../fabrication/BURC_V2/README.md#carte-microsd--configuration-et-images).
2. Dans Écrans, exporter la configuration et les ressources utiles. Placer `burc_config.json` dans **`/CONFIG/`**, avec les dossiers d'images et d'icônes de l'export si nécessaire.
3. Insérer la carte et redémarrer le BURC. Sélectionner le modèle correspondant à celui de la TX16S.
4. Dans **Studio Cartes**, ouvrir/créer le projet du bateau, configurer la réception et les messages Xany/Sextet correspondants. Pour PORTO : M1 sur CH6 (8 contacts), M2 sur CH7 (4 contacts + proportionnelle), gaz sur CH3.
5. Configurer les fonctions de réception (contacts RCUL, éclairage, sons, servos, etc.) en suivant leurs affectations. Le récepteur du bateau communique avec les cartes via son interface (SBUS ou autre selon l'installation), indépendamment du câble SBUS d'écolage. Les cartes peuvent fonctionner seules ou en réseau ESP-NOW selon leur configuration.
6. Envoyer les réglages aux cartes et relire pour contrôler la configuration. Sauvegarder les projets Écrans et Cartes.

## 10. Première mise en service

Commencer **sans propulsion ni actionneurs raccordés**, avec le modèle EdgeTX et le modèle BURC correspondants.

| Contrôle | Résultat attendu |
| --- | --- |
| Radio seule | Les voies normales de gaz et gouvernail répondent aux commandes habituelles. |
| BURC allumé | Le moniteur de voies TX16S montre les voies d'écolage utilisées. Les barres des voies Xany/Sextet peuvent varier rapidement : elles transportent des symboles, pas un état tout-ou-rien. |
| Bouton ou curseur BURC | La carte de réception décode le contact ou la proportionnelle correspondante. |
| Avec AUX1 ou AUX2 Lua | Le debug série BURC à 115200 bauds indique `[LUA RX] LIVE`, environ +20 trames valides/s et `[LUA CH]` fournit les valeurs des voies. |
| Mouvement CH3 standard | Environ 173 à 1811, centre 992. Vérifier la voie réellement affectée au joystick ou à la puissance. |
| Déconnexion du câble UART seul | Après 250 ms sans trame valide, `WAIT/LOST` apparaît et les commandes dépendant de l'entrée radio passent à leur comportement de sécurité. Les commandes tactiles continuent d'être émises. |
| Reconnexion UART | Retour automatique à `LIVE` et valeurs présentes. |

La mise à zéro concerne la puissance des POD dépendant des voies entrantes ; elle ne remplace pas le failsafe du récepteur ou des contrôleurs de propulsion. Régler ces sécurités séparément et vérifier les réactions à la coupure de la liaison radio sans actionneurs raccordés. Réactiver les actionneurs uniquement après ces contrôles, puis désactiver le debug série si inutile.

## Dépannage

| Symptôme | Vérification |
| --- | --- |
| BURC ne s'allume pas | Mesurer 5 V sur la sortie du MP1584, masse commune, mode Master/SBUS Module. |
| Pas de voies TR dans le mixage | Vérifier le mode d'écolage du modèle, l'activation du BURC, le fil S.PORT vers GPIO17 et la polarité. |
| TR6 fonctionne mais pas CH6 | Vérifier le mixage CH6 : source TR6, ratio 100 %, aucune courbe, pas de mixage concurrent. |
| Les voies bougent mais la carte ne reçoit aucune commande RCUL | Vérifier le protocole, le format du message et la voie de réception dans Cartes, les limites/inversions des sorties EdgeTX et le nombre de voies transmises par le module RF. |
| `[LUA RX] WAIT/LOST` | Vérifier GPIO18, TX réel et masse, port AUX sélectionné = LUA, fichier rcul.lua sur la SD radio, fonction spéciale ON et activée. |
| AUX2 absent du menu Matériel | Vérifier si EdgeTX a été compilé avec Bluetooth ; utiliser la procédure CloudBuild de la section 8 ou bien AUX1. |
| La fonction spéciale ne propose pas rcul | Vérifier le chemin `/SCRIPTS/FUNCTIONS/rcul.lua`, l'extension et redémarrer EdgeTX. |
| Impossible de sélectionner UART Lua | Mettre à jour BURC et Écrans vers les versions offrant ce mode. |
| Le joystick POD ne répond pas | Vérifier que le debug affiche les voies attendues, choisir les voies CH de sortie de la radio dans le réglage POD, pas les TR. |

## Voir aussi

- [Fabrication et raccordement BURC V2 — autres radios, SBUS/CPPM](../../fabrication/BURC_V2/).
- [Exemple PORTO](../../exemples/PORTO/).
- Documentation EdgeTX : [configuration du modèle](https://manual.edgetx.org/color-radios/model-settings/model-setup), [écolage](https://manual.edgetx.org/color-radios/model-settings/model-setup/trainer), [mixages](https://manual.edgetx.org/v2.10/color-radios/model-settings/inputs-mixes-and-outputs/mixes), [sorties](https://manual.edgetx.org/v2.10/color-radios/model-settings/inputs-mixes-and-outputs/outputs), [matériel](https://manual.edgetx.org/color-radios/radio-settings/hardware), [fonctions spéciales](https://manual.edgetx.org/color-radios/model-settings/special-functions).
