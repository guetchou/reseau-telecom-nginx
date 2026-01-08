# Gouvernance et Anti-Régression - Architecture Nginx Centralisée

## 🎯 Objectif

Empêcher qu'un futur déploiement réintroduise des ports host, casse le réseau partagé, ou surcharge la configuration Nginx.

## 📋 Scripts de Contrôle Disponibles

### 1. `policy-check-ports.sh`
Vérifie qu'aucun service (sauf whitelist) n'expose de ports host.

**Usage:**
```bash
/usr/local/bin/policy-check-ports.sh          # Mode permissif (avertissements)
/usr/local/bin/policy-check-ports.sh --strict # Mode strict (échoue si violation)
```

**Whitelist actuelle:**
- `nginx-proxy` : ports 80, 443
- `nginx-certbot` : ports 80, 443

**Ajouter un service à la whitelist:**
Éditer `/usr/local/bin/policy-check-ports.sh` et ajouter dans `WHITELIST`:
```bash
WHITELIST=(
    "nginx-proxy:80,443"
    "nginx-certbot:80,443"
    "mon-service:8080"  # Exemple
)
```

### 2. `policy-check-proxy-net.sh`
Vérifie que tous les services applicatifs sont sur le réseau `proxy-net`.

**Usage:**
```bash
/usr/local/bin/policy-check-proxy-net.sh          # Mode permissif
/usr/local/bin/policy-check-proxy-net.sh --strict # Mode strict
```

**Services requis sur proxy-net:**
- `bantudelice_backend`
- `prefecture_directus`
- `orientationpro-web-1`
- `orientationpro-api-1`
- `signalcity_frontend` (⚠️ actuellement manquant)
- `signalcity_api` (⚠️ actuellement manquant)

### 3. `policy-check-compose-files.sh`
Vérifie les docker-compose.yml pour violations de politique.

**Usage:**
```bash
/usr/local/bin/policy-check-compose-files.sh          # Mode permissif
/usr/local/bin/policy-check-compose-files.sh --strict # Mode strict
```

**Vérifications:**
- Détection de `ports:` dans les services (sauf whitelist)
- Présence de `proxy-net: external: true` pour les services applicatifs

### 4. `audit-compliance.sh`
Audit complet de conformité (tous les contrôles + tests).

**Usage:**
```bash
/usr/local/bin/audit-compliance.sh           # Affichage console
/usr/local/bin/audit-compliance.sh --save    # Sauvegarde dans /root/proofs/
```

**Contrôles effectués:**
1. Ports host exposés
2. Réseau proxy-net
3. Validation configuration Nginx
4. Détail réseau proxy-net
5. Tests de connectivité interne
6. Tests TLS/HTTP2 externes
7. Vérification script de reload

## 🔒 Verrous Techniques

### A. Politique "ports:" Interdits

**Règle:** Aucun service (sauf whitelist) ne doit exposer de ports host.

**Contrôle:** `policy-check-ports.sh`

**Action en cas de violation:**
1. Identifier le service dans le docker-compose.yml
2. Remplacer `ports:` par `expose:` pour les services internes
3. Supprimer complètement `ports:` si le service n'a pas besoin d'être accessible depuis l'hôte

**Exemple:**
```yaml
# ❌ AVANT (mauvais)
services:
  backend:
    ports:
      - "3001:3001"

# ✅ APRÈS (bon)
services:
  backend:
    expose:
      - "3001"
    networks:
      - proxy-net
```

### B. Politique "proxy-net Obligatoire"

**Règle:** Tous les services applicatifs (backends/frontends) doivent être sur `proxy-net`.

**Contrôle:** `policy-check-proxy-net.sh`

**Action en cas de violation:**
1. Ajouter dans le docker-compose.yml:
```yaml
networks:
  proxy-net:
    external: true
```
2. Connecter le service:
```yaml
services:
  mon-service:
    networks:
      - proxy-net
      - default  # Si besoin du réseau par défaut aussi
```
3. Redéployer: `docker compose up -d`

### C. Reload Nginx "Safe Only"

**Règle:** Jamais de reload sans test préalable.

**Script:** `/usr/local/bin/nginx-proxy-safe-reload.sh`

**Usage:**
```bash
/usr/local/bin/nginx-proxy-safe-reload.sh
```

**Interdiction:**
- ❌ `docker exec nginx-proxy nginx -s reload` (sans test)
- ❌ `docker restart nginx-proxy` (sans test)
- ✅ Uniquement via le script sécurisé

### D. Organisation Nginx: 1 Domaine = 1 Fichier

**Règle:** Chaque domaine a son propre fichier de configuration.

**Structure actuelle:**
```
/opt/nginx-docker/conf.d/
├── bantudelice.conf
├── cms.prefecturedjouelefini.cg.conf
├── orientationpro.cg.conf
├── lvaclean.conf
└── ...
```

**Bonnes pratiques:**
- 1 fichier par domaine
- Utiliser des snippets communs si nécessaire (headers, gzip, security)
- Ne jamais écraser un fichier existant sans backup

## 📊 Standard "Reverse Proxy"

### Headers Proxy Standard

Toutes les configurations proxy doivent inclure:
```nginx
proxy_set_header Host $host;
proxy_set_header X-Real-IP $remote_addr;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto $scheme;
```

Pour WebSocket:
```nginx
proxy_set_header Upgrade $http_upgrade;
proxy_set_header Connection 'upgrade';
```

### Timeouts Cohérents

**API (upload possible):**
```nginx
proxy_connect_timeout 10s;
proxy_send_timeout 30s;
proxy_read_timeout 60s;
```

**Frontend (statique):**
```nginx
proxy_connect_timeout 5s;
proxy_send_timeout 10s;
proxy_read_timeout 30s;
```

### Health Endpoints

Chaque backend doit exposer un endpoint de santé:
- `/health` ou `/api/health`
- Retourne `{"status":"ok"}` ou code HTTP 200

**Exemples:**
- `bantudelice_backend:3001/api/health`
- `prefecture_directus:8055/server/health`

## 🔄 Procédure de Déploiement

### Avant chaque déploiement

1. **Vérifier les politiques:**
```bash
/usr/local/bin/policy-check-ports.sh --strict
/usr/local/bin/policy-check-proxy-net.sh --strict
/usr/local/bin/policy-check-compose-files.sh --strict
```

2. **Backup de la config Nginx:**
```bash
docker exec nginx-proxy nginx -T > /root/backups/nginx-config-$(date +%Y%m%d_%H%M%S).txt
```

3. **Tester la nouvelle config:**
```bash
docker exec nginx-proxy nginx -t
```

### Après chaque déploiement

1. **Audit de conformité:**
```bash
/usr/local/bin/audit-compliance.sh --save
```

2. **Vérifier les logs:**
```bash
docker logs --tail=50 nginx-proxy
docker logs --tail=50 <nouveau-service>
```

3. **Tests fonctionnels:**
```bash
curl -I https://nouveau-domaine.cg
docker exec nginx-proxy wget -O- http://nouveau-backend:port/health
```

## 📁 Organisation des Preuves

Tous les audits sont sauvegardés dans `/root/proofs/`:
- `audit_YYYYMMDD_HHMMSS.txt` : Preuves brutes
- `compliance_audit_YYYYMMDD_HHMMSS.txt` : Audit complet de conformité

**Conserver les audits:**
- Audit mensuel minimum
- Audit avant/après chaque changement majeur
- Audit en cas d'incident

## ⚠️ Points d'Attention

### Portainer (8000/9443)

Portainer est actuellement exposé publiquement. **Recommandations:**

1. **Option 1: IP Whitelist + Basic Auth**
   - Configurer fail2ban
   - Ajouter authentification basique

2. **Option 2: VPN uniquement**
   - Accès via Tailscale/WireGuard
   - Supprimer les ports host

3. **Option 3: Reverse Proxy avec Auth**
   - Router via nginx-proxy
   - Ajouter authentification (Basic Auth ou OAuth)

### Services avec Ports Host Résiduels

**Détectés dans l'audit:**
- `orientationpro-web-1` : 7474
- `orientationpro-api-1` : 6464
- `orientationpro-phpmyadmin-1` : 8282
- `mosala-frontend` : 1200
- `lvaclean-phpmyadmin` : 8080
- `portainer` : 8000, 9443

**Action requise:**
1. Migrer vers nginx-proxy (pour les frontends/APIs)
2. Supprimer les ports host
3. Ajouter à la whitelist si vraiment nécessaire (phpmyadmin, portainer)

## 🚨 En Cas de Violation

### Violation détectée par les scripts

1. **Identifier le service:**
   ```bash
   docker ps --format "table {{.Names}}\t{{.Ports}}" | grep <service>
   ```

2. **Localiser le docker-compose.yml:**
   ```bash
   docker inspect <container> --format '{{index .Config.Labels "com.docker.compose.project.working_dir"}}'
   ```

3. **Corriger le docker-compose.yml:**
   - Supprimer `ports:`
   - Ajouter `expose:` si nécessaire
   - Vérifier `proxy-net: external: true`

4. **Redéployer:**
   ```bash
   cd <project-dir>
   docker compose up -d
   ```

5. **Vérifier:**
   ```bash
   /usr/local/bin/policy-check-ports.sh --strict
   ```

## 📝 Checklist de Déploiement

- [ ] Exécuter `policy-check-ports.sh --strict`
- [ ] Exécuter `policy-check-proxy-net.sh --strict`
- [ ] Exécuter `policy-check-compose-files.sh --strict`
- [ ] Backup config Nginx
- [ ] Tester config: `docker exec nginx-proxy nginx -t`
- [ ] Déployer les changements
- [ ] Exécuter `audit-compliance.sh --save`
- [ ] Vérifier les logs
- [ ] Tests fonctionnels
- [ ] Documenter les changements

## 🔗 Références

- `MIGRATION_STRATEGY.md` : Stratégie de migration initiale
- `MIGRATION_COMPLETE.md` : Résumé de la migration
- `/root/proofs/` : Archives des audits

