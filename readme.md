# NovaTech — Infrastructure sécurisée multi-sites

Projet académique de Mastère Expert en cybersécurité consacré à la conception, au déploiement et à la gouvernance d'une infrastructure souveraine et majoritairement open source.

> Le dépôt documente une architecture de laboratoire. Les identifiants, adresses et paramètres fournis sont des exemples à adapter avant tout déploiement.

Les schémas et documents PDF sont conservés séparément pour vérification avant publication.

## Objectifs

- Concevoir une architecture multi-sites segmentée et résiliente
- Centraliser les identités et les accès avec FreeIPA
- Provisionner et configurer l'infrastructure de manière reproductible
- Mettre en œuvre le stockage, la sauvegarde et la restauration
- Formaliser les flux, les responsabilités et les procédures de changement

## Réalisations techniques

| Périmètre | Mise en œuvre |
| --- | --- |
| Architecture | Schémas, dimensionnement, analyse des risques et objectifs RTO/RPO |
| Virtualisation | Proxmox VE, modèles cloud-init et machines virtuelles |
| Conteneurs | Docker et étude d'une orchestration k3s |
| Identités | FreeIPA, enrôlement automatisé des clients Linux |
| Réseau | Segmentation VLAN, routage, filtrage et matrice de flux |
| Stockage | OpenZFS, iSCSI, NAS/SAN et mesures de performance |
| Continuité | Sauvegardes Restic, politique de rétention et scénario de restauration |
| Automatisation | Terraform et Ansible |
| Gouvernance | RFC, matrice RACI, capacité et politique d'accès |

## Structure du dépôt

```text
.
├── 01-architecture/       # Schémas, dimensionnement et dossier d'architecture
├── 02-virtualisation/     # Terraform, Ansible et choix de virtualisation
├── 03-stockage/           # Sauvegarde, restauration et mesures
├── 04-reseau-securite/    # Matrice de flux et règles de communication
└── gouvernance/           # Gouvernance, RACI, RFC et politique d'accès
```

## Points de sécurité

- Segmentation des usages par VLAN et politique de flux explicite
- Séparation des rôles d'administration, de production et de sauvegarde
- Gestion des secrets hors du code avec variables Terraform, variables d'environnement et Ansible Vault
- Sauvegardes avec rétention et procédure de restauration documentée
- Traçabilité des changements par RFC et clarification des responsabilités par RACI

## Consulter le projet

- [Dossier d'architecture](01-architecture/dossier-architecture.md)
- [Provisionnement Terraform](02-virtualisation/Provisionning/main.tf)
- [Enrôlement FreeIPA avec Ansible](02-virtualisation/Ansible/Client%20-%20FreeIPA/playbook-freeipa.yaml)
- [Matrice de flux](04-reseau-securite/matrice-flux.md)
- [Dossier de gouvernance](gouvernance/dossier-gouvernance.md)
- [Sauvegarde FreeIPA avec Restic](03-stockage/backup-ipa-restic.sh)

## Utilisation

1. Cloner le dépôt dans un environnement de laboratoire isolé.
2. Copier les fichiers d'exemple de variables et renseigner les valeurs propres à l'environnement.
3. Initialiser Terraform depuis `02-virtualisation/Provisionning/`.
4. Chiffrer les variables Ansible sensibles avec `ansible-vault`.
5. Valider les plans et playbooks sur une plateforme de test avant déploiement.

Ce dépôt n'est pas un produit prêt pour la production : les scripts et configurations illustrent les choix réalisés pendant le projet et nécessitent une revue adaptée à chaque environnement.

## Équipe

Projet académique réalisé en équipe. Les livrables comprennent des contributions collectives.
