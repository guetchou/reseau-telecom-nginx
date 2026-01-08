# 🚀 Plan de Déploiement CI/CD avec GitHub Actions

**Date:** 2025-12-21  
**Architecture:** Nginx Centralisé + Docker Compose + Réseau `proxy-net`

## 📋 Vue d'Ensemble

Ce plan définit une stratégie de déploiement automatisé pour tous les projets hébergés sur le serveur, en respectant l'architecture centralisée avec nginx-proxy et le réseau `proxy-net`.

### Projets à Déployer

1. **LVAClean** - Next.js (Frontend) + NestJS (Backend) + MariaDB + Redis
2. **BantuDelice** - Laravel + PostgreSQL
3. **Chatwoot** - Ruby on Rails + PostgreSQL + Redis
4. **OrientationPro** - React (Frontend) + API
5. **Prefecture** - Directus CMS
6. **SignalCity** - Application React/Node.js

## 🏗️ Architecture CI/CD

```
┌─────────────────┐
│  GitHub Repo    │
│  (Code Source)  │
└────────┬────────┘
         │
         │ Push/PR
         ▼
┌─────────────────┐
│ GitHub Actions  │
│  (Workflows)    │
└────────┬────────┘
         │
         ├─► Build Docker Images
         ├─► Run Tests
         ├─► Push to Registry (optionnel)
         │
         ▼
┌─────────────────┐
│  Serveur Prod   │
│  (SSH Deploy)   │
└────────┬────────┘
         │
         ├─► Pull Code
         ├─► Build Images
         ├─► Run Migrations
         ├─► Restart Services
         └─► Health Checks
```

## 🔐 Configuration Requise

### 1. Secrets GitHub

À configurer dans les paramètres du dépôt GitHub :

- `DEPLOY_HOST` : Adresse IP du serveur (ex: `5.196.22.149`)
- `DEPLOY_USER` : Utilisateur SSH (ex: `root`)
- `DEPLOY_SSH_KEY` : Clé privée SSH pour l'authentification
- `DEPLOY_SSH_PASSPHRASE` : Passphrase de la clé SSH (si nécessaire)
- `DOCKER_REGISTRY` : URL du registry Docker (optionnel, ex: `ghcr.io`)
- `DOCKER_REGISTRY_USERNAME` : Nom d'utilisateur du registry
- `DOCKER_REGISTRY_PASSWORD` : Token/mot de passe du registry

### 2. Clé SSH sur le Serveur

```bash
# Sur le serveur, créer un utilisateur dédié (recommandé)
sudo useradd -m -s /bin/bash deploy
sudo mkdir -p /home/deploy/.ssh
sudo chmod 700 /home/deploy/.ssh

# Ajouter la clé publique GitHub Actions
sudo nano /home/deploy/.ssh/authorized_keys
# Coller la clé publique

# Permissions
sudo chmod 600 /home/deploy/.ssh/authorized_keys
sudo chown -R deploy:deploy /home/deploy/.ssh
```

### 3. Permissions Docker

```bash
# Ajouter l'utilisateur deploy au groupe docker
sudo usermod -aG docker deploy

# Vérifier
groups deploy
```

## 📁 Structure des Workflows

```
.github/
└── workflows/
    ├── lvaclean-deploy.yml      # LVAClean (Next.js + NestJS)
    ├── bantudelice-deploy.yml    # BantuDelice (Laravel)
    ├── chatwoot-deploy.yml       # Chatwoot (Rails)
    ├── orientationpro-deploy.yml # OrientationPro
    ├── prefecture-deploy.yml     # Prefecture (Directus)
    ├── signalcity-deploy.yml     # SignalCity
    └── common-deploy.yml         # Workflow réutilisable
```

## 🔄 Workflow Type par Technologie

### A. Next.js + NestJS (LVAClean)

**Étapes:**
1. Checkout code
2. Setup Node.js + pnpm
3. Install dependencies
4. Run tests (lint, unit, e2e)
5. Build frontend (Next.js)
6. Build backend (NestJS)
7. Build Docker images
8. Déploiement SSH
9. Health check

### B. Laravel (BantuDelice)

**Étapes:**
1. Checkout code
2. Setup PHP + Composer
3. Install dependencies
4. Run tests (PHPUnit)
5. Build Docker images
6. Déploiement SSH
7. Run migrations
8. Clear cache
9. Health check

### C. Ruby on Rails (Chatwoot)

**Étapes:**
1. Checkout code
2. Setup Ruby + Bundler
3. Install dependencies
4. Run tests (RSpec)
5. Build Docker images
6. Déploiement SSH
7. Run migrations
8. Precompile assets
9. Health check

## 🛡️ Sécurité et Conformité

### Vérifications Automatiques

Chaque déploiement doit exécuter les scripts de gouvernance :

```bash
# Vérifier les ports host
/usr/local/bin/policy-check-ports.sh --strict

# Vérifier le réseau proxy-net
/usr/local/bin/policy-check-proxy-net.sh --strict

# Vérifier les docker-compose.yml
/usr/local/bin/policy-check-compose-files.sh --strict
```

### Rollback Automatique

En cas d'échec du health check :
1. Restaurer l'image Docker précédente
2. Redémarrer les services
3. Notifier l'équipe (email, Slack, etc.)

## 📊 Stratégies de Déploiement

### 1. Déploiement Direct (Production)

- **Trigger:** Push sur `main` ou `master`
- **Environnement:** Production
- **Rollback:** Automatique si échec

### 2. Déploiement Staging (Optionnel)

- **Trigger:** Push sur `develop` ou `staging`
- **Environnement:** Staging (port différent, base de données séparée)
- **Rollback:** Manuel

### 3. Pull Request Preview (Optionnel)

- **Trigger:** Ouverture d'une PR
- **Environnement:** Éphémère (supprimé après merge/close)
- **Rollback:** Automatique (suppression)

## 🔧 Script de Déploiement Serveur

Le script `/usr/local/bin/deploy-project.sh` sera créé pour :

1. Vérifier les prérequis
2. Backup de l'état actuel
3. Pull du code
4. Build des images Docker
5. Exécuter les migrations
6. Redémarrer les services
7. Vérifier la conformité
8. Health checks
9. Rollback si échec

## 📝 Checklist de Déploiement

### Avant le Déploiement
- [ ] Code testé localement
- [ ] Tests CI passent
- [ ] Migrations testées
- [ ] Variables d'environnement à jour
- [ ] Documentation mise à jour

### Pendant le Déploiement
- [ ] Backup automatique créé
- [ ] Services arrêtés proprement
- [ ] Images Docker buildées
- [ ] Migrations exécutées
- [ ] Services redémarrés
- [ ] Conformité vérifiée

### Après le Déploiement
- [ ] Health checks passent
- [ ] Tests fonctionnels passent
- [ ] Logs vérifiés
- [ ] Performance vérifiée
- [ ] Notification envoyée

## 🚨 Gestion des Erreurs

### Erreurs Communes

1. **Échec de connexion SSH**
   - Vérifier la clé SSH
   - Vérifier les permissions
   - Vérifier le firewall

2. **Échec de build Docker**
   - Vérifier les Dockerfiles
   - Vérifier les dépendances
   - Vérifier l'espace disque

3. **Échec de migration**
   - Vérifier la base de données
   - Vérifier les permissions
   - Restaurer depuis backup

4. **Échec de health check**
   - Vérifier les logs
   - Vérifier la configuration
   - Rollback automatique

## 📈 Monitoring et Notifications

### Notifications

- **Email:** En cas d'échec de déploiement
- **Slack/Discord:** (Optionnel) Webhook pour notifications
- **GitHub:** Commentaires sur les PRs

### Monitoring

- Health checks toutes les 5 minutes
- Logs centralisés (optionnel: ELK, Loki)
- Métriques de performance (optionnel: Prometheus)

## 🔄 Prochaines Étapes

1. ✅ Créer les workflows GitHub Actions
2. ✅ Créer le script de déploiement serveur
3. ⏳ Configurer les secrets GitHub
4. ⏳ Tester sur un projet pilote (LVAClean)
5. ⏳ Étendre aux autres projets
6. ⏳ Mettre en place le monitoring
7. ⏳ Documenter les procédures de rollback

## 📚 Références

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Architecture Nginx Centralisée](./GOVERNANCE.md)


