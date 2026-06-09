Les données de bâti sont trop lourdes, voici le lien pour les télécharger juste le département du 77: https://cartes.gouv.fr/rechercher-une-donnee/dataset/IGNF_BD-TOPO
et mettre les fichiers BATIMENT dans le dossier data 

Structure du projet
projet_rga_sig/
│
├── RGA_77.R
├── README.md
│
└── data/
    ├── AleaRG_2025_77_L93.
    ├── communes-dile-de-france-au-01-janvier.
    └── BATIMENT.


Bâtiments BD TOPO

Les données de bâti sont trop volumineuses pour être stockées dans ce dépôt Git.

Elles doivent être téléchargées manuellement depuis :

https://cartes.gouv.fr/rechercher-une-donnee/dataset/IGNF_BD-TOPO

Télécharger la BD TOPO correspondant au département de la Seine-et-Marne (77).

Une fois les données extraites, copier l'ensemble des fichiers associés à la couche :

BATIMENT.shp
BATIMENT.dbf
BATIMENT.shx
BATIMENT.prj
...

dans le dossier :

data/
