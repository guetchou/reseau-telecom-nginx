# PORTAINER - Solutions d'Accès (Sans Domaine .cg)

**Date:** $(date)
**Problème:** Domaine .cg non disponible pour Portainer

---

## SOLUTIONS DISPONIBLES

### Solution 1: Accès via IP avec Basic Auth ✅ RECOMMANDÉE

**Avantages:**
- ✅ Pas besoin de domaine
- ✅ Sécurisé avec authentification HTTP Basic
- ✅ Accessible immédiatement
- ✅ Pas de configuration DNS requise

**Configuration:**
- Fichier: `/opt/nginx-docker/conf.d/portainer-ip.conf`
- URL: `https://5.196.22.149/portainer/`
- Authentification: HTTP Basic Auth

**Mise en place:**
1. Créer le fichier d'authentification:
   ```bash
   docker exec nginx-proxy sh -c 'echo "admin:$(openssl passwd -apr1 VOTRE_MOT_DE_PASSE)" > /etc/nginx/.htpasswd-portainer'
   ```
   Ou depuis l'hôte:
   ```bash
   htpasswd -c /opt/nginx-docker/.htpasswd-portainer admin
   docker cp /opt/nginx-docker/.htpasswd-portainer nginx-proxy:/etc/nginx/.htpasswd-portainer
   ```

2. Tester la configuration:
   ```bash
   docker exec nginx-proxy nginx -t
   docker exec nginx-proxy nginx -s reload
   ```

3. Accéder à: `https://5.196.22.149/portainer/`

---

### Solution 2: Sous-domaine d'un domaine existant

**Avantages:**
- ✅ Utilise un domaine existant
- ✅ Certificat SSL facile à obtenir
- ✅ URL plus professionnelle

**Options possibles:**
- `portainer.topcenter.cg`
- `portainer.projetmosala.org`
- `portainer.signal242.cg`

**Configuration:**
- Fichier exemple: `/opt/nginx-docker/conf.d/portainer-subdomain.conf.example`
- À adapter avec votre domaine existant

**Mise en place:**
1. Copier l'exemple:
   ```bash
   cp /opt/nginx-docker/conf.d/portainer-subdomain.conf.example \
      /opt/nginx-docker/conf.d/portainer-subdomain.conf
   ```

2. Modifier le domaine dans le fichier

3. Créer le sous-domaine DNS (A record ou CNAME)

4. Générer le certificat SSL

5. Recharger Nginx

---

### Solution 3: Accès local via tunnel SSH

**Avantages:**
- ✅ Très sécurisé (tunnel SSH)
- ✅ Pas d'exposition publique
- ✅ Pas besoin de configuration Nginx

**Mise en place:**
```bash
# Depuis votre machine locale
ssh -L 9000:localhost:9000 user@5.196.22.149

# Puis accéder à: http://localhost:9000
```

---

## RECOMMANDATION

**Solution 1 (Accès via IP avec Basic Auth)** est recommandée car:
- ✅ Fonctionne immédiatement
- ✅ Pas de dépendance DNS
- ✅ Sécurisé
- ✅ Facile à mettre en place

---

## FICHIERS CRÉÉS

- `/opt/nginx-docker/conf.d/portainer-ip.conf` - Configuration accès IP
- `/opt/nginx-docker/conf.d/portainer-subdomain.conf.example` - Exemple sous-domaine
- `/opt/nginx-docker/conf.d/portainer.conf.disabled` - Ancienne config (.cg)

---

**Fichier:** $SOLUTIONS_REPORT
**Date:** $(date)
Sun Dec 21 06:44:05 AM UTC 2025
