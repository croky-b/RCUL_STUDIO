# Module baie JR V2 — RadioMaster TX16S

**Français** · [English](README.en.md)

![Vue éclatée](Baie_JR_V2_Planche_Vue_Eclatee.png)

![Vues intérieures](Baie_JR_V2_Planche_Interieure.png)

### Montage des connecteurs femelles

Insérer une barrette de connecteurs femelles (pin header femelle) dans chacun des deux logements du corps de baie JR : le logement rectangulaire de la pièce rapportée et le logement rectangulaire intégré au corps. Les barrettes sont prévues pour un montage serré. Un léger ponçage d’ajustement est nécessaire pour permettre l’insertion. Conserver un montage serré afin d’assurer leur maintien.

![Nomenclature](Baie_JR_V2_Planche_Nomenclature.png)

![Montage du pinheader](Baie_JR_V2_Planche_Pinheader.png)

## Montage électrique

![Schéma électrique du module baie JR V2](schema-electrique.fr.svg)

Le module JR récupère l'alimentation et le signal d'écolage sur le connecteur d'origine de la baie. Le petit **pinheader mâle à deux broches** installé dans le renfoncement de la TX16S sert à récupérer **AUX2**, accessible depuis le connecteur interne J2. Le module amovible reçoit cette liaison par son connecteur femelle correspondant.

### Composants

| Composant | Fonction |
| --- | --- |
| MP1584 | Convertisseur abaisseur réglé à 5 V |
| SS12D00 | Interrupteur à glissière 2 positions, 3 broches |
| LED verte + résistance 1 kΩ (¼ W) | Voyant de présence du 5 V |
| Connecteur femelle de baie JR | VBAT, GND et S.PORT |
| Pinheader mâle 2 broches + connecteur femelle | Passage du signal AUX2 |

### Raccordements

| Origine | Destination |
| --- | --- |
| JR BAT+ (VBAT) | Borne commune (COM) du SS12D00 |
| Borne latérale ON du SS12D00 | IN+ du MP1584 |
| Autre borne latérale | Non raccordée |
| JR GND | IN− et OUT− du MP1584, GND du BURC et cathode de la LED |
| MP1584 OUT+ | +5 V sur la pastille gauche de D3 du BURC |
| MP1584 OUT+ | Résistance 1 kΩ puis anode de la LED |
| GPIO17 du BURC | JR S.PORT — écolage SBUS (TX inversé) |
| TX réel d'AUX2 (J2), via le pinheader | GPIO18 du BURC — UART/Lua, facultatif |

Le SS12D00 coupe bien **l'alimentation du MP1584**, et non sa sortie. La LED est branchée sur le 5 V régulé, en parallèle de l'écran, avec sa résistance en série. Vérifier COM et la borne ON au multimètre en mode continuité avant de souder.

Pour AUX2, seul le TX réel est indispensable si la masse commune par la baie JR est assurée. Le second contact peut servir à la masse s'il est câblé ainsi. Aucun ordre gauche/droite n'est imposé par ce schéma : repérer les deux contacts du pinheader au multimètre. Ne pas raccorder l'alimentation ni le RX réel du port AUX au BURC.

> [!IMPORTANT]
> Régler et mesurer la sortie du MP1584 à **5 V avant de raccorder le BURC**. Ne pas ponter D3. GPIO17 et GPIO18 sont des signaux 3,3 V : ne jamais leur appliquer 5 V ou VBAT. Vérifier également l'absence de retour d'alimentation par les lignes de données : le SS12D00 ne coupe que VBAT. Ne pas laisser les signaux actifs vers un BURC hors tension sans interface adaptée à la coupure d'alimentation (par exemple buffers avec fonction Ioff). Déconnecter les autres sources avant une programmation USB.

Le calibre du SS12D00 dépend du fabricant (par exemple [0,3 A](https://www.gangyuan.com/Products/ss12d00.html) ou [0,5 A](https://datasheet.lcsc.com/lcsc/2410121613_SOFNG-SS-12D00-G3_C22355741.pdf)). Le montage direct en série ne convient que si son calibre en courant continu couvre le courant d'entrée maximal du MP1584, y compris au démarrage. Mesurer ce courant avec l'écran et les accessoires ; sinon utiliser un interrupteur adapté ou une commande de puissance. Le module MP1584 doit aussi être dimensionné pour la charge réelle.

Voir le [guide complet BURC sur TX16S](../../../documentation/BURC_TX16S/README.md) pour le raccordement J2/AUX2, EdgeTX et le script Lua.
