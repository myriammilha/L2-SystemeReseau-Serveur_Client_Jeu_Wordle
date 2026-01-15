# Projet : Jeu WORDLE - Système Réseau (Avril 2022)
## Jeu Wordle client / serveur

Ce projet est une implémentation du jeu **Wordle** en architecture **client / serveur TCP**,
réalisée dans le cadre du module *Système Réseau*.

---

## Organisation du dépôt

```
├── docs
│   ├── feedback_avant_correction.png
│   ├── Rapport_SR.odt
│   ├── Rapport_Wordle.pdf
│   └── Sujet_projet_wordle_.pdf
├── log.txt
├── Makefile
├── README.md
├── squelette_WORDLE_20220429
│   ├── Makefile
│   ├── mots_5_lettres.c
│   ├── mots_5_lettres.h
│   └── wordle_simple.c
└── src
    ├── client.c
    └── serveur.c

```

- **jeu_code/** : implémentation finale du projet
- **squelette_WORDLE_2.../** : code de base fourni
- **docs/** : documentation et rapport

---

## Compilation

Se placer dans le dossier `jeu_code/` :

```bash
make
```

Nettoyage :

```bash
make clean
```

---

## Exécution

### Lancer le serveur

```bash
./serveur log.txt
```

Le serveur écoute sur le port **4242** et écrit les connexions dans `log.txt`.

### Lancer le client

Dans un autre terminal :

```bash
./client 127.0.0.1
```

---

## 🎮 Règles du jeu

* Le serveur choisit un mot secret de **5 lettres**
* Le client propose des mots :

  * `$` : lettre correcte et bien placée
  * `*` : lettre présente mais mal placée
  * `_` : lettre absente
* La partie se termine lorsque le mot est trouvé
* Toutes les connexions sont enregistrées dans le fichier de log

---

## Auteur
* **MILHA Myriam** – 11705416
* **ELMLIKI Rajae** – 11812654
