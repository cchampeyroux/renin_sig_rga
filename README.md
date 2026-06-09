## Structure du projet

```text
projet_rga_sig/
│
├── RGA_77.R
├── README.md
│
└── data/
    ├── AleaRG_2025_77_L93.*
    ├── communes-dile-de-france-au-01-janvier.*
    └── BATIMENT.*
```

---

## Données de bâti (BD TOPO)

Les données de bâti sont trop volumineuses pour être stockées dans ce dépôt Git.

Elles doivent être téléchargées manuellement depuis :

https://cartes.gouv.fr/rechercher-une-donnee/dataset/IGNF_BD-TOPO

Télécharger la BD TOPO correspondant au département de la **Seine-et-Marne (77)**.

Après extraction de l'archive, copier les fichiers de la couche **BATIMENT** dans le dossier :

```text
data/
```

Les fichiers attendus sont notamment :

```text
BATIMENT.shp
BATIMENT.dbf
BATIMENT.shx
BATIMENT.prj
```

