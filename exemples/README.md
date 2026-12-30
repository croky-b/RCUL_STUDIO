# PORTO — Créer son premier modèle BURC + Sound & Smoke S3

**Français** · [English](README.en.md)

Tutoriel basé sur le projet **PORTO** : Écrans 37.10, Cartes 0.136, BURC 2.13.8 et Sound & Smoke S3 3.4.9.

L'objectif est de recréer le projet à partir d'un modèle vide, puis de comprendre comment chaque commande de l'écran déclenche une fonction de Sound. Le projet fourni permet de comparer ses réglages à tout moment.

## 1. Choisir les fonctions du bateau

PORTO utilise un BURC et une carte Sound & Smoke S3. La carte Sound reçoit le SBUS du récepteur. Aucun réseau ESP-NOW n'est nécessaire dans cet exemple.

```text
BURC ── écolage SBUS ──> Radiocommande ──> Récepteur ── SBUS ──> Sound & Smoke
                                │
                                └── CH3 : gaz (régime du moteur sonore)
```

Le BURC transmet les contacts et le volume sur les voies 6 et 7. Sound interprète ces commandes. Le manche des gaz commande le régime sonore indépendamment des boutons.

Il n'y a pas de commande de servo, de treuil physique, de fumée ni de sortie ESC dans cet exemple. L'ancre est une simulation sonore.

## 2. Construire l'écran dans Écrans

1. Ouvrir **RCUL Studio → Écrans**.
2. Dans **Gérer les modèles**, ajouter un modèle et le nommer `PORTO`.
3. Ouvrir **Configuration BURC** et choisir **Transmission → Xany classique · M1 à M6**. Laisser activée l'adaptation automatique des formats.
4. Revenir dans **Écrans → Construire**. Créer un écran personnalisé (ou réutiliser la page initiale), puis ouvrir la **Galerie des gabarits** et choisir **6 commandes + slider central**. Dans les propriétés de l'écran, saisir **PORTO - SON** dans **Nom affiché**. Conserver une seule page pour ce modèle.
5. Placer les commandes selon le tableau ci-dessous. Sélectionner chaque commande et configurer son adresse dans **Adresse de la commande** (Message Xany, Contact), puis son texte dans **Nom sous la commande**.

| Emplacement | Nom | Type de commande | Adresse |
| --- | --- | --- | --- |
| Gauche haut | Moteur | Permanent | M2:C1 |
| Gauche milieu | Corne | Momentané | M1:C1 |
| Gauche bas | Cloche | Momentané | M1:C5 |
| Droite haut | Mouettes | Momentané | M1:C3 |
| Droite milieu | Ancre | Permanent | M1:C2 |
| Droite bas | Ambiance | Permanent | M1:C4 |
| Centre | Volume | Slider | M2:P |

Un **Permanent** conserve son état après le relâchement. Il sert à maintenir le moteur ou l'ambiance activés. Pour l'ancre, Sound joue une manœuvre à chaque changement d'état.

Un **Momentané** reste actif uniquement pendant l'appui. La durée du son dépend ensuite du réglage dans Sound (lecture unique ou pendant l'appui).

Pour le slider, choisir le message M2, le mode **Normal · 0 à 100 %**, le sens normal et une valeur initiale de **50 %**. Tous les interrupteurs démarrent sur OFF.

### Présentation utilisée

- Thème clair, contours noirs.
- Interrupteurs : gris `#526579` sur OFF, vert `#16844c` sur ON.
- Boutons momentanés : bleu `#146689` sur OFF, bleu foncé `#1f3853` pendant l'appui.
- Icônes : volume/haut-parleur pour la corne, cloche et note de musique pour les mouettes.

Les couleurs et les icônes sont purement visuelles. Les adresses définissent la fonction transmise.

![Écran PORTO terminé](https://raw.githubusercontent.com/croky-b/RCUL_STUDIO/main/exemples/PORTO/PORTO_R2.png)

Cliquer sur **Tester** pour vérifier les interrupteurs, les boutons et le curseur. Ce mode est une simulation locale, sans émission radio.

Dans **Ouverture de START**, sélectionner PORTO - SON.

## 3. Configurer la transmission BURC et la radio

Dans **Configuration BURC**, vérifier les paramètres du modèle :

| Paramètre | Valeur |
| --- | --- |
| Transmission | Xany classique · M1 à M6 |
| Sortie d'écolage | SBUS OUT Futaba · TX non inversé |
| Vitesse SBUS | NORMAL · 14 ms |
| Répétitions supplémentaires REP | 2 |
| Adapter automatiquement les formats aux commandes du modèle | Activé |
| ESP-NOW | Désactivé |

Dans **Formats des messages**, affecter les voies radio :

| Message BURC | Voie | Format obtenu | Raison |
| --- | --- | --- | --- |
| M1 | CH6 | SW:8 | Cinq contacts sont utilisés (C1 à C5) : SW:4 est insuffisant. |
| M2 | CH7 | PROP + SW:4 | Un curseur proportionnel et un contact (C1). |
| M3 à M6 | — | Inactifs | Aucune commande utilisée. |

`Mx:Cy` identifie le contact y du message x. `Mx:P` désigne la valeur proportionnelle du message x. Un curseur de 0 à 100 % est transmis sur 8 bits.

**Sur une TX16S avec écolage SBUS adapté au BURC**, configurer le modèle EdgeTX pour reprendre les voies d'écolage 6 et 7 sur les sorties radio 6 et 7, sans courbe ni modification de course. Réserver la voie 3 au manche des gaz. Elle doit être au neutre lorsque le manche est au centre. Contrôler les affectations dans le moniteur de voies de la radio.

Les réglages d'écolage et du récepteur dépendent du matériel utilisé. Le BURC ne programme pas automatiquement la radiocommande.

## 4. Transférer les adresses vers Cartes

Dans Écrans, **Configuration BURC → Exporter la liaison pour les cartes** génère `burc_liaison_cartes.json`.

1. Ouvrir **RCUL Studio → Cartes**.
2. Dans la vue du bateau, créer un projet PORTO et ajouter une carte **Sound & Smoke**.
3. Dans **Liaison BURC V2 → cartes**, ouvrir `burc_liaison_cartes.json`.
4. Cocher la carte Sound & Smoke, sélectionner M1 comme **message principal** et M2 comme **message secondaire**.
5. Cliquer sur **Appliquer la liaison aux cartes cochées**.

La liaison reprend les voies, les formats et les noms des commandes. Elle ne choisit pas les fonctions sonores, les WAV ou les paramètres du moteur. Il reste à les régler sur Sound.

Dans **Réception / RCUL**, vérifier :

| Champ | Valeur |
| --- | --- |
| Entrée RC | Filaire UART |
| Protocole filaire | SBUS |
| Source de commande moteur | RCUL |
| Voie radio — message principal | 6 |
| Format du message principal | SW:8 |
| Voie radio — message secondaire | 7 |
| Format du message secondaire | PROP + SW:4 |

Dans Sound, le décodeur du message secondaire utilise l'adresse interne M5. Le constructeur affiche **M2:C1** lorsque la liaison du BURC est importée. Sans liaison, il peut afficher le message secondaire C1 (M5C1). Il s'agit du même ordre dans cet exemple, pas d'un troisième message à transmettre.

## 5. Configurer Sound & Smoke

### 5.1. Carte SD et fichiers audio

Télécharger le [pack audio SD](https://github.com/croky-b/RCUL_STUDIO/tree/main/audio/Sound_Smoke_S3) prévu pour Sound 3.4.9. Le décompresser, puis copier ses dossiers à la racine d'une carte SD Sound.

Dans **Informations Sound / SD → Choisir le dossier de la SD**, sélectionner sa racine ou le dossier extrait. Cette opération référence les fichiers WAV dans Cartes. Elle ne copie pas les sons vers la SD.

### 5.2. Moteur sonore

Dans la page **Moteur**, reprendre les paramètres suivants :

| Paramètre | Valeur PORTO | Effet |
| --- | --- | --- |
| Système sonore | MULTIRPM | Utilise plusieurs enregistrements à différents régimes. |
| Dossier MultiRPM | MR_6M26 | Banque diesel marin, 7 régimes : 600 à 1 800 tr/min. |
| Canal des gaz | 3 | Le régime sonore suit le manche des gaz. |
| Canal marche / arrêt | 0 / non utilisé | Pas de voie radio classique dédiée au démarrage. |
| Contact RCUL · Marche / arrêt moteur | M2:C1 | L'interrupteur Moteur commande le démarrage et l'arrêt. |
| Démarrage par les gaz | Désactivé | Le moteur n'est pas démarré par un mouvement du manche. |
| Mode | BATEAU | Mode adapté à la propulsion de bateau, neutre au centre. |
| Nombre de moteurs et commande radio | Un moteur — une voie | Un seul moteur sonore. |
| Source des gaz du moteur 1 | Voie radio classique | CH3, non un pod RCUL. |
| Restitution sonore | Mono · deux enceintes | Même moteur sonore à gauche et à droite. |
| Gain avec le régime | 1,5 dB | Renforce le niveau sonore au fur et à mesure que le régime augmente. |
| Effet de charge transitoire | 3,0 dB | Renforce temporairement le son lors des variations de charge. |
| Délai d'arrêt automatique du moteur | 5 s | Valeur conservée dans le projet ; démarrage par les gaz désactivé. |

La banque est située dans `ENGINES/MULTIRPM/MR_6M26/`. Conserver son fichier `moteur.json` avec les WAV de régime, de démarrage et d'arrêt. Ne pas renommer ces fichiers.

### 5.3. Sons et boutons

Dans **Sons et boutons**, activer uniquement les lignes 1, 3 et 5. Les autres restent désactivées.

| N° | Nom | Contact RCUL | Affectation | Fichier / variante | Comment jouer le son |
| --- | --- | --- | --- | --- | --- |
| 1 | Corne | M1:C1 | HORN | Corne 1 — `/HORN/1.wav` | Pendant l'appui (HOLD) |
| 3 | Mouettes | M1:C3 | Son utilisateur | `/USERSOUND/3_SEAGULL.wav` | Une fois |
| 5 | Cloche | M1:C5 | Son utilisateur | `/USERSOUND/5_BELL.WAV` | Une fois |

La corne est un son fixe à durée variable. Le contact momentané doit rester actif pendant l'appui. Les mouettes et la cloche déclenchent une seule lecture à chaque nouvelle pression, même si le bouton est maintenu.

Les numéros de ligne USER correspondent aux numéros utilisés par les fichiers dans `USERSOUND`. Pour PORTO, USER3 et USER5 ont été choisis pour réutiliser les fichiers existants, sans renommer la carte SD.

### 5.4. Fonctions sonores

Dans la page **Fonctions sonores** :

| Paramètre | Valeur PORTO | Effet |
| --- | --- | --- |
| Contact RCUL · Ancre | M1:C2 | Joue une manœuvre sonore à chaque bascule de l'interrupteur. |
| Durée du son de l'ancre | 2 s | Durée de la manœuvre. |
| Contact RCUL · Ambiance | M1:C4 | Autorise ou coupe le fond sonore (essayer au neutre). |
| Volume des ambiances | 50 % | Niveau relatif du fond sonore. |
| Contact RCUL · Corne / brume | Aucun contact | Le mode automatique de brouillard n'est pas utilisé. |
| Variante HORN / LONG / SHORT | 1 | Sélection commune de la variante ; HORN utilise la corne 1. |
| Autoriser les sons aléatoires | Désactivé | Aucun déclenchement aléatoire. |

L'ancre utilise les fichiers `FIXEDSOUND/ANCRE_START.wav`, `ANCRE_IDLE.wav` et `ANCRE_STOP.wav`. L'ambiance utilise `FIXEDSOUND/AMBIENT.wav` et éventuellement `AMBIENT2.wav`, tous deux présents dans le pack SD.

Laisser les voies radio classiques de commande de l'ancre, du brouillard et des ambiances sur 0 : on utilise les contacts RCUL.


### 5.5. Volume et fonctions inutilisées

Dans **Options** :

| Paramètre | Valeur |
| --- | --- |
| Choix du volume | Volume proportionnel RCUL |
| Volume de secours — perte de signal | 50 % |
| Volume ambiant | 50 % |

Le volume suit M2:P, initialisé à 50 % sur l'écran. Les 50 % de secours ne sont pas un plafond de volume en fonctionnement normal. Commencer les essais à volume faible.

Vérifier aussi les pages suivantes :

- **Fumée / ESC** : désactivés.
- **ESP-NOW** : démarrage automatique désactivé, entrée radio filaire.
- **Actions**, **Alarmes**, **Sorties vers L&S** : non utilisées.
- **Vérification** : corriger tout conflit d'affectation avant l'envoi.

## 6. Sauvegarder et installer

Les deux cartes SD ont des rôles différents : la SD du BURC contient sa configuration d'écran ; la SD Sound contient les sons.

1. Sauvegarder les configurations actuelles et les cartes SD. Débrancher ESC, moteurs et actionneurs avant l'installation.
2. Dans Écrans, **Sauvegarder le projet** permet de conserver un fichier modifiable (`PORTO.projet.json` dans le pack). **Exporter la configuration** produit la configuration à copier dans `CONFIG/burc_config.json` sur la SD du BURC. Attention, elle remplace la collection de modèles existante.
3. Dans Cartes, sauvegarder le projet du bateau (`PORTO.cartes.json` dans le pack).
4. Si les cartes n'ont pas encore le firmware RCUL, suivre la [procédure de première installation](https://github.com/croky-b/RCUL_STUDIO_UPDATE). Utiliser le pack complet correspondant exactement à la carte.
5. Connecter Sound par USB, ouvrir le projet PORTO et cliquer sur **Envoyer à la carte**. Cartes 0.136 lit automatiquement la configuration native de la carte, vérifie l’identité du matériel et applique les réglages du projet.
6. Attendre la confirmation de réussite, débrancher et rebrancher la carte.
7. Insérer les SD hors tension et démarrer les modules. Sur le BURC, sélectionner PORTO, puis START.

**Lire la carte** remplace les réglages du projet ouvert par ceux du matériel. Pour effectuer une sauvegarde initiale, faire la lecture dans un autre projet avant d'ouvrir PORTO.

## 7. Vérifier les commandes

Faire les essais sans propulsion ni actionneur connecté, avec un volume faible.

| Essai | Résultat attendu |
| --- | --- |
| Moteur ON, gaz au neutre | Démarrage puis ralenti. |
| Déplacer le manche CH3 | Variation du régime sonore. |
| Moteur OFF | Arrêt du moteur sonore. |
| Corne, appui prolongé puis relâché | Son de corne pendant l'appui, puis fin sonore. |
| Mouettes / Cloche | Une lecture par pression. |
| Ancre ON puis OFF | Une manœuvre sonore à chaque bascule. |
| Ambiance ON au neutre | Fond sonore audible, puis coupure sur OFF. |
| Curseur Volume | Variation du volume maître. |

Si une commande ne fonctionne pas, vérifier successivement le bouton dans Écrans, la voie d'écolage sur la radio, le format reçu dans Sound, l'affectation du contact et le fichier WAV sur la SD. Dans la console de Sound, USER_TEST 3 et USER_TEST 5 permettent aussi de tester directement les deux sons utilisateur.

## 8. Modifier PORTO

Pour ajouter une commande, choisir un contact inutilisé, l'ajouter à l'écran puis lui affecter une fonction dans Sound. Si l'ajout change les formats automatiques, régénérer et réimporter la liaison BURC avant d'envoyer les réglages aux cartes.

Cette méthode s'applique aux autres modèles : définir les fonctions, créer l'écran, choisir les voies, exporter la liaison et configurer les cartes selon les fonctions qu'elles pilotent.

---

[Fichiers de l'exemple PORTO](PORTO/)
