# INSTALLATION PORTAINER.IO

**Date:** $(date)
**Méthode:** Installation conforme à l'architecture centralisée

---

## INSTALLATION

### 1. Répertoire créé
- `/opt/portainer/` - Répertoire de configuration Portainer

### 2. Docker Compose
- Fichier: `/opt/portainer/docker-compose.yml`
- Image: `portainer/portainer-ce:latest`
- Réseau: `proxy-net` (réseau partagé avec nginx-proxy)
- Volume: `portainer_data` (persistance des données)

### 3. Configuration Nginx
- Fichier: `/opt/nginx-docker/conf.d/portainer.conf`
- Domaine: `portainer.cg` et `www.portainer.cg`
- Port interne: 9000 (exposé uniquement via nginx-proxy)

---

## ACCÈS

### URL
- **HTTPS:** https://portainer.cg
- **HTTP:** http://portainer.cg (redirection automatique vers HTTPS)

### Première connexion
1. Accéder à https://portainer.cg
2. Créer un compte administrateur
3. Sélectionner "Docker" comme environnement

---

## SÉCURITÉ

### Mesures appliquées
- ✅ Pas d'exposition directe sur l'hôte (pas de ports mappés)
- ✅ Routage via nginx-proxy centralisé
- ✅ SSL/TLS via Let's Encrypt (à configurer)
- ✅ Headers de sécurité HTTPS
- ✅ `no-new-privileges` activé
- ✅ Volume de données persistantes

### Recommandations
- ⚠️  **Important:** Configurer l'authentification forte
- ⚠️  **Important:** Limiter l'accès par IP (whitelist) si possible
- ⚠️  **Important:** Générer les certificats SSL avec Certbot

---

## GÉNÉRATION CERTIFICATS SSL

Pour générer les certificats SSL pour portainer.cg:

```bash
docker exec certbot certonly \
  --webroot \
  --webroot-path=/var/www/certbot \
  --email votre-email@example.com \
  --agree-tos \
  --no-eff-email \
  -d portainer.cg \
  -d www.portainer.cg
```

---

## VÉRIFICATION

### Statut du container
```bash
docker ps | grep portainer
```

### Logs
```bash
docker logs portainer
```

### Test de connectivité
```bash
curl -I http://portainer:9000
```

---

## COMMANDES UTILES

### Redémarrer Portainer
```bash
cd /opt/portainer
docker compose restart
```

### Arrêter Portainer
```bash
cd /opt/portainer
docker compose down
```

### Mettre à jour Portainer
```bash
cd /opt/portainer
docker compose pull
docker compose up -d
```

---

## ARCHITECTURE

```
Internet
   ↓
nginx-proxy (80/443)
   ↓
portainer.cg → portainer:9000
```

**Avantages:**
- Architecture centralisée conforme
- Pas de ports exposés sur l'hôte
- Gestion SSL centralisée
- Conforme à la gouvernance (proxy-net)

---

**Fichier:** $INSTALL_REPORT
**Date:** $(date)
Sun Dec 21 06:41:04 AM UTC 2025
