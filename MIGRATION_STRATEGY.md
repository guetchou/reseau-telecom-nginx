# Stratégie de Migration : Architecture Nginx Centralisée

## Objectif
Éliminer les Nginx applicatifs redondants et router directement depuis nginx-proxy vers les backends via le réseau Docker partagé `proxy-net`.

## État Actuel (Avant Migration)

### Réseaux Docker isolés
- `bantudelice_network` : bantudelice_backend, bantudelice_nginx
- `prefecture_isolated_network` : prefecture_directus, prefecture_nginx
- `orientationpro_default` : orientationpro-web-1, orientationpro-api-1
- `nginx-proxy-network` : nginx-proxy (central)

### Problèmes identifiés
1. **Proxy vers proxy** : nginx-proxy → host.docker.internal:8100 → prefecture_nginx → prefecture_directus
2. **Réseaux isolés** : nginx-proxy ne peut pas joindre directement les backends
3. **Ports host multiples** : 8088, 8448, 8100, 8400, 7474, 6464 (risque de conflits)
4. **Nginx applicatifs unhealthy** : bantudelice_nginx (403), prefecture_nginx (Connection refused)

## Architecture Cible (Après Migration)

### Réseau Docker unique partagé
- `proxy-net` : Tous les services (nginx-proxy + backends)

### Routage direct
- nginx-proxy → `bantudelice_backend:3001` (API NestJS)
- nginx-proxy → `prefecture_directus:8055` (CMS Directus)
- nginx-proxy → `orientationpro-web-1:80` (Frontend React)
- nginx-proxy → `orientationpro-api-1:6464` (Backend API)

### Ports host supprimés
- Plus d'exposition publique des Nginx applicatifs
- Seul nginx-proxy expose 80/443

## Plan de Migration Domaine par Domaine

### Étape 1 : Préparation (DÉJÀ FAIT)
✅ Réseau `proxy-net` créé
✅ docker-compose.yml modifiés pour inclure `proxy-net`
✅ Configurations nginx-proxy mises à jour

### Étape 2 : Reconnecter les containers existants au réseau proxy-net

```bash
# Connecter nginx-proxy (déjà fait via docker-compose)
docker network connect proxy-net nginx-proxy

# Connecter les backends
docker network connect proxy-net bantudelice_backend
docker network connect proxy-net prefecture_directus
docker network connect proxy-net orientationpro-web-1
docker network connect proxy-net orientationpro-api-1
```

### Étape 3 : Tester la configuration nginx-proxy

```bash
# Tester la syntaxe
docker exec nginx-proxy nginx -t

# Si OK, recharger (utiliser le script sécurisé)
/usr/local/bin/nginx-proxy-safe-reload.sh
```

### Étape 4 : Validation domaine par domaine

#### 4.1 Prefecture (cms.prefecturedjouelefini.cg)
**Avant** : nginx-proxy → host.docker.internal:8100 → prefecture_nginx → prefecture_directus
**Après** : nginx-proxy → prefecture_directus:8055

**Test** :
```bash
# Vérifier que prefecture_directus est accessible depuis nginx-proxy
docker exec nginx-proxy wget -O- http://prefecture_directus:8055/health 2>&1 | head -5

# Tester depuis l'extérieur
curl -I https://cms.prefecturedjouelefini.cg
```

**Si OK** : On peut supprimer l'exposition de ports de prefecture_nginx (8100/8400)

#### 4.2 OrientationPro (orientationpro.cg)
**Avant** : nginx-proxy → host.docker.internal:7474 → orientationpro-web-1
**Après** : nginx-proxy → orientationpro-web-1:80

**Test** :
```bash
# Vérifier que orientationpro-web-1 est accessible
docker exec nginx-proxy wget -O- http://orientationpro-web-1:80 2>&1 | head -5

# Tester depuis l'extérieur
curl -I https://orientationpro.cg
```

**Si OK** : Supprimer l'exposition de ports (7474) dans docker-compose.yml

#### 4.3 BantuDelice (bantudelice.cg)
**État actuel** : Utilise PHP-FPM via socket Unix (Laravel)
**Note** : Si besoin d'ajouter l'API NestJS, ajouter dans bantudelice.conf :
```nginx
location /api/v1/ {
    proxy_pass http://bantudelice_backend:3001;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
}
```

**Test** :
```bash
# Vérifier que bantudelice_backend est accessible
docker exec nginx-proxy wget -O- http://bantudelice_backend:3001/api/health 2>&1 | head -5

# Tester depuis l'extérieur
curl -I https://bantudelice.cg
```

**Si OK** : Supprimer l'exposition de ports de bantudelice_nginx (8088/8448)

### Étape 5 : Supprimer les Nginx applicatifs (APRÈS VALIDATION)

Une fois tous les domaines validés et fonctionnels :

#### 5.1 Modifier docker-compose.yml pour supprimer les ports

**bantudelice/docker-compose.yml** :
```yaml
nginx:
  # SUPPRIMER ces lignes :
  # ports:
  #   - "8088:80"
  #   - "8448:443"
  
  # OU commenter/désactiver complètement le service nginx
```

**djoue-lefini-web-hub/docker-compose.yml** :
```yaml
nginx:
  # SUPPRIMER ces lignes :
  # ports:
  #   - "8100:80"
  #   - "8400:443"
  
  # OU commenter/désactiver complètement le service nginx
```

#### 5.2 Redéployer les stacks

```bash
cd /srv/topcenter/bantudelice
docker-compose up -d --remove-orphans

cd /srv/topcenter/djoue-lefini-web-hub
docker-compose up -d --remove-orphans
```

#### 5.3 Vérifier que les ports ne sont plus exposés

```bash
docker ps --format "table {{.Names}}\t{{.Ports}}" | grep -E "(8088|8448|8100|8400)"
# Ne doit rien retourner
```

## Script de Reload Sécurisé

**Emplacement** : `/usr/local/bin/nginx-proxy-safe-reload.sh`

**Usage** :
```bash
/usr/local/bin/nginx-proxy-safe-reload.sh
```

**Règle d'or** : **JAMAIS** de `docker exec nginx-proxy nginx -s reload` sans test préalable.

## Commandes Utiles

### Vérifier la connectivité réseau
```bash
# Lister les réseaux d'un container
docker inspect nginx-proxy --format '{{range $k, $v := .NetworkSettings.Networks}}{{$k}} {{end}}'

# Tester la résolution DNS depuis nginx-proxy
docker exec nginx-proxy nslookup bantudelice_backend
docker exec nginx-proxy nslookup prefecture_directus
docker exec nginx-proxy nslookup orientationpro-web-1
```

### Vérifier les logs
```bash
# Logs nginx-proxy
docker logs --tail=100 nginx-proxy

# Logs d'un backend
docker logs --tail=100 bantudelice_backend
docker logs --tail=100 prefecture_directus
```

### Rollback en cas de problème
```bash
# Restaurer l'ancienne config (si sauvegardée)
cp /opt/nginx-docker/conf.d/cms.prefecturedjouelefini.cg.conf.backup \
   /opt/nginx-docker/conf.d/cms.prefecturedjouelefini.cg.conf

# Recharger
/usr/local/bin/nginx-proxy-safe-reload.sh
```

## Checklist de Migration

- [x] Réseau proxy-net créé
- [x] docker-compose.yml modifiés
- [x] Configurations nginx-proxy mises à jour
- [x] Script de reload sécurisé créé
- [ ] Containers reconnectés au réseau proxy-net
- [ ] Tests de connectivité réussis
- [ ] Validation domaine prefecture
- [ ] Validation domaine orientationpro
- [ ] Validation domaine bantudelice
- [ ] Suppression des ports host des Nginx applicatifs
- [ ] Suppression complète des services nginx applicatifs (optionnel)

## Notes Importantes

1. **Ne jamais supprimer les Nginx applicatifs avant validation complète** : Garder les ports exposés pendant la phase de test pour rollback rapide.

2. **Tester en heures creuses** : Effectuer les changements pendant les heures de faible trafic.

3. **Monitoring** : Surveiller les logs et métriques après chaque changement.

4. **Backup** : Sauvegarder les configurations avant modification :
```bash
cp /opt/nginx-docker/conf.d/*.conf /opt/nginx-docker/conf.d/backup/
```

5. **Ordre de migration recommandé** :
   1. Prefecture (moins critique)
   2. OrientationPro
   3. BantuDelice (plus critique)

