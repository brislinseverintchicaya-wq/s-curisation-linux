Sécurisation d'un serveur Linux (Projet 11)

1. Objectif réel du projet
L'objectif de ce projet est de renforcer la sécurité d'un serveur Ubuntu Linux en réduisant sa surface d'attaque et en automatisant la détection et le blocage des tentatives d'intrusion (notamment les attaques par force brute sur SSH).

Plus concrètement, ce projet vise à :
Contrôler strictement les flux réseau entrants et sortants avec un pare-feu (UFW).
Protéger les services exposés en bannissant automatiquement les adresses IP suspectes avec Fail2ban.
Mettre en place un script d'alerte pour surveiller et notifier les événements critiques liés à la sécurité.
Versionner et documenter une configuration propre et reproductible sur GitHub.

2. Arborescence du projet
Projet 11/
├── config/          # Fichiers de configuration (règles UFW, prisons/jails Fail2ban)
├── scripts/         # Script d'alerte et automatisation de la surveillance
├── docs/            # Documentation complémentaire et notes techniques
├── .gitignore       # Fichiers exclus du suivi Git
└── README.md        # Présentation, fonctionnement, tests et réalisations du projet

4. Étapes effectuées
A.	Structuration du projet : création de l'arborescence (config/, scripts/, docs/, .gitignore, README.md) dans le dossier local ~/Projet 11.
B.	Configuration du pare-feu UFW (config/) : mise en place des règles de filtrage pour n'autoriser que les ports et services strictement nécessaires.
C.	Configuration de Fail2ban (config/) : création et adaptation des règles de surveillance des journaux et de bannissement automatique (jails).
D.	Développement du script d'alerte (scripts/) : ajout d'un script dédié pour remonter les anomalies ou tentatives d'accès suspectes.
E.	Documentation (docs/ et README.md) : centralisation de la démarche et des vérifications.
F.	Initialisation Git & publication sécurisée :
- Initialisation du dépôt Git local et création du commit initial (19c114f).
- Génération d'une paire de clés SSH ed25519 pour remplacer l'authentification HTTPS.
- Liaison du dépôt distant et publication de la branche main sur GitHub (origin/main).
  
4. Fonctionnement
- Pare-feu (config/ — UFW) : agit en première ligne de défense en bloquant tout trafic entrant non autorisé explicitement et en laissant passer uniquement les connexions légitimes.
- Prévention d'intrusion (config/ — Fail2ban) : analyse en continu les fichiers de logs système (ex. tentatives de connexion SSH échouées). Lorsqu'une adresse IP dépasse le seuil défini, elle est temporairement bannie via les règles du pare-feu.
- Script d'alerte (scripts/) : automatise la surveillance et la remontée d'alertes lorsqu'un événement de sécurité est détecté, facilitant la réactivité de l'administrateur.
- Documentation (docs/) : rassemble les éléments de référence pour comprendre et reproduire l'installation.
  
5. Tests et vérifications
- Vérification du pare-feu : contrôle des règles actives avec sudo ufw status verbose.
- Vérification de Fail2ban : contrôle de l'état du service et des prisons (jails) actives avec sudo fail2ban-client status.
- Validation Git & SSH :
- Test de l'authentification SSH vers GitHub avec ssh -T git@github.com.
- Envoi vérifié du commit 19c114f vers la branche main (git push -u origin main).
- Contrôle de l'état propre du dépôt avec git status.
  
6. Réalisations
- Arborescence de projet organisée et versionnée (config/, scripts/, docs/, .gitignore, README.md).
- Configuration fonctionnelle de UFW et Fail2ban sauvegardée dans config/.
- Script d'alerte opérationnel centralisé dans scripts/.
- Documentation structurée dans docs/ et synthétisée dans README.md.
- Déploiement réussi sur GitHub via une authentification SSH ed25519 sécurisée.

