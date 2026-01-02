# 0037-WINDOWS-Tools

Toolkit Windows personnel pour développeur, basé sur des menus contextuels propres, des scripts CMD / PowerShell robustes et une séparation claire entre outils et intégration UI.

Objectif : retrouver sous Windows une ergonomie proche de Bash / Linux (touch, make, tree, open here), sans hacks, et maintenable dans le temps.

---

## Structure du projet

0037-WINDOWS-Tools/
├── make-tree.cmd
├── make-tree.ps1
│
├── Touch_Here/
│   ├── touch-here.cmd
│   ├── install-touch-here.reg
│   └── uninstall-touch-here.reg
│
├── Make_Tree/
│   ├── install-make-tree.reg
│   └── uninstall-make-tree.reg
│
├── Open_Cmd_Here/
│   ├── install-open-cmd-here.reg
│   └── uninstall-open-cmd-here.reg
│
└── README.md

---

## Philosophie

- Les outils (CMD / PS1) sont indépendants et exécutables seuls.
- Les dossiers *_Here / Make_* contiennent uniquement l'intégration Windows (REG).
- Un dossier = une responsabilité.

---

## Conventions de nommage

- Dossiers : Snake_Case
- Scripts : kebab-case
- Clés registre : CamelCase
- Libellés menu : lisibles (Title Case)

---

## Outils disponibles

### Touch Here
Équivalent Windows de la commande touch.

- Crée un fichier NewFile.txt
- Sélectionne automatiquement le fichier pour renommage

### Make Tree
Génère une arborescence depuis un fichier tree.txt présent dans le dossier courant.

Exemple tree.txt :

D:\MyProject\
+-- src\
|   +-- index.php
+-- README.md

### Open CMD Here
Ouvre une console CMD directement dans le dossier courant.

---

## Installation

Chaque outil est installable indépendamment :

- Double-cliquer sur install-*.reg
- Pour désinstaller : uninstall-*.reg

Aucune élévation administrateur requise.

---

## Débogage

- Utiliser /K au lieu de /C dans les commandes REG pour voir la sortie
- Vérifier l'encodage UTF-8 des fichiers tree.txt

---

## Évolutions prévues

- Open PowerShell Here
- Open Hyper Here
- Variantes MakeTree (SRI, DEV, PROD)
- Script d'installation globale

---

## Licence

Usage personnel / expérimental.
