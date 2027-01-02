# PORTO — BURC et Sound & Smoke S3

**Français** · [English](README.en.md)

PORTO est un exemple de remorqueur avec un écran tactile BURC et une carte Sound & Smoke S3 reliée au récepteur en SBUS. Le moteur sonore utilise la banque MultiRPM `MR_6M26`, avec sept régimes de 600 à 1 800 tr/min.

## Fichiers de l’exemple

| Fichier | Utilisation |
| --- | --- |
| `PORTO_R2.png` | Aperçu de l’écran BURC |
| `PORTO_Essai_R2.html` | À télécharger et à ouvrir dans Chrome pour essayer les commandes et les sons sans matériel |
| `PORTO_RCUL_R2.zip` | Projets Écrans et Cartes, liaison BURC, configuration SD du BURC et notice |

## Commandes

| Commande | Affectation | Utilisation |
| --- | --- | --- |
| Moteur | M2:C1 | Démarrer ou arrêter le moteur sonore |
| Corne | M1:C1 | Maintenir le bouton pour prolonger le son |
| Ancre | M1:C2 | Basculer l’interrupteur pour lancer une manœuvre sonore |
| Mouettes | M1:C3 | Jouer le son USER3 |
| Ambiance | M1:C4 | Activer ou couper le fond sonore au neutre |
| Cloche | M1:C5 | Jouer le son USER5 |
| Volume | M2:P | Régler le volume avec le curseur central |
| Gaz | CH3 | Faire varier le régime sonore |

## Installation

Versions de référence — BURC 2.13.8, Sound & Smoke 3.4.9, Écrans 37.10 et Cartes 0.136.

1. Décompressez `PORTO_RCUL_R2.zip` et ouvrez `README.md` dans le dossier `PORTO_R2`.
2. Dans Écrans, ouvrez `PORTO.projet.json`. Dans Cartes, ouvrez `PORTO.cartes.json` comme projet de bateau.
3. Sauvegardez vos réglages et vos deux cartes SD. La configuration BURC de cet exemple remplace la collection de modèles existante.
4. Pour la carte Sound & Smoke, utilisez le [pack audio SD](../../audio/Sound_Smoke_S3/). Le dossier `SD_BURC` de l’exemple est réservé au BURC.
5. Sur la radio, transmettez M1 sur CH6 (SW:8) et M2 sur CH7 (PROP + SW:4). Conservez CH3 pour les gaz.

Sur TX16S avec écolage par le S.PORT de la baie JR, sélectionner **SBUS OUT — TX inversé** dans Écrans (pas Futaba). Le projet et la configuration SD fournis utilisent cette polarité. Pour les autres radios, choisir la polarité adaptée.

Pour une explication pas à pas, voir le [tutoriel PORTO](../README.md).
