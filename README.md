# 🕵️‍♂️ Système Expert d'Enquête Policière en Prolog

Ce projet est une application d'intelligence artificielle développée dans le cadre du cours Intelligence Artificielle MI IG. Il utilise la programmation logique avec SWI-Prolog pour simuler un système expert capable de résoudre des enquêtes criminelles basées sur un ensemble de faits et de règles.

## Auteur

* **Nom** : Shanny RAHAJARASONY
* **Email** : rahajarasony47@gmail.com

## 🚀 Fonctionnalités

Le projet est disponible en deux versions :

1.  **Version Console (`enquete.pl`)** : Un programme en ligne de commande qui identifie les coupables pour tous les crimes enregistrés.
2.  **Version Web (`enquete_web.pl` + `index.html`)** : Une application web avec une interface utilisateur moderne permettant de lancer des enquêtes depuis un navigateur.

## 📸 Captures d'Écran

### Page d'Accueil

L'interface principale pour lancer une nouvelle enquête.

<img src="capture_accueil.png" alt="Page d'accueil du système d'enquête" width="600">

### Exemples de Rapports d'Enquête

Voici les résultats générés par le système expert pour différents crimes.

**Rapport pour un assassinat :**
<img src="capture_enquete_assassinat.png" alt="Rapport d'enquête pour le crime d'assassinat" width="600">

**Rapport pour une escroquerie :**
<img src="capture_enquete_escroquerie.png" alt="Rapport d'enquête pour le crime d'escroquerie" width="600">

**Rapport pour un vol :**
<img src="capture_enquete_vol.png" alt="Rapport d'enquête pour le crime de vol" width="600">

**Rapport pour tous les crimes :**
<img src="capture_rapport_tous_crimes.png" alt="Rapport d'enquête pour tous les crimes" width="600">

## 🛠️ Technologies Utilisées

* **Backend** : SWI-Prolog
* **Frontend** : HTML5, CSS3
* **Librairies Prolog** : `http/thread_httpd`, `http/http_dispatch`, `http/html_write`

## ⚙️ Comment Lancer le Projet

### Version 1 : Console

1.  Ouvrez un terminal et naviguez jusqu'au dossier du projet.
2.  Lancez SWI-Prolog avec le fichier de règles :
    ```bash
    swipl enquete.pl
    ```
3.  Une fois dans l'interpréteur Prolog (`?-`), lancez l'enquête complète avec la commande :
    ```prolog
    main.
    ```

### Version 2 : Interface Web

1.  Assurez-vous que les fichiers `enquete_web.pl` et `index.html` sont dans le même dossier.
2.  Ouvrez un terminal et lancez le serveur :
    ```bash
    swipl enquete_web.pl
    ```
3.  Dans l'interpréteur Prolog (`?-`), démarrez le serveur :
    ```prolog
    start_server.
    ```
4.  Ouvrez votre navigateur web et allez à l'adresse suivante : **http://localhost:8000**
