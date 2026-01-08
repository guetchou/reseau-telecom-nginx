# 🛡️ Gouvernance et Anti-Régression - Guide Rapide

## 🎯 Objectif

Empêcher qu'un futur déploiement réintroduise des ports host, casse le réseau partagé, ou surcharge la configuration Nginx.

## ⚡ Commandes Essentielles

### Avant chaque déploiement
```bash
# Vérifier toutes les politiques (mode strict)
/usr/local/bin/policy-check-ports.sh --strict
/usr/local/bin/policy-check-proxy-net.sh --strict
/usr/local/bin/policy-check-compose-files.sh --strict
```

### Audit complet
```bash
# Audit avec sauvegarde
/usr/local/bin/audit-compliance.sh --save
```

### Recharger Nginx (UNIQUEMENT via ce script)
```bash
/usr/local/bin/nginx-proxy-safe-reload.sh
```

## 📋 Scripts Disponibles

| Script | Description | Usage |
|--------|-------------|-------|
| `policy-check-ports.sh` | Vérifie les ports host | `--strict` pour échouer si violation |
| `policy-check-proxy-net.sh` | Vérifie présence sur proxy-net | `--strict` pour échouer si violation |
| `policy-check-compose-files.sh` | Vérifie les docker-compose.yml | `--strict` pour échouer si violation |
| `audit-compliance.sh` | Audit complet | `--save` pour sauvegarder |
| `nginx-proxy-safe-reload.sh` | Reload sécurisé Nginx | Teste avant de recharger |

## 🔒 Règles d'Or

1. **Jamais de ports host** (sauf nginx-proxy 80/443)
2. **Tous les backends sur proxy-net**
3. **Reload Nginx uniquement via le script sécurisé**
4. **1 domaine = 1 fichier** dans `/opt/nginx-docker/conf.d/`

## ⚠️ État Actuel (Réserves)

### Services à migrer vers proxy-net
- `signalcity_frontend`
- `signalcity_api`

### Ports host résiduels (à supprimer)
- `orientationpro-web-1` : 7474
- `orientationpro-api-1` : 6464
- `mosala-frontend` : 1200

### Sécurité Portainer
- Exposé sur 8000/9443
- **Action:** IP whitelist + Basic Auth, ou VPN uniquement

## 📚 Documentation Complète

- `GOVERNANCE.md` : Guide complet de gouvernance
- `AUDIT_CONFORMITE.md` : Résultats de l'audit
- `MIGRATION_COMPLETE.md` : Résumé de la migration
- `/root/proofs/` : Archives des audits

## 🚨 En Cas de Violation

1. Identifier le service: `docker ps | grep <service>`
2. Localiser le compose: `docker inspect <container> | grep working_dir`
3. Corriger: Supprimer `ports:`, ajouter `proxy-net`
4. Redéployer: `docker compose up -d`
5. Vérifier: `policy-check-ports.sh --strict`

## 📊 Conformité Actuelle

- **Ports:** ✅ 100%
- **Réseau:** ⚠️ 83% (5/6 services)
- **Config:** ✅ 100%
- **Global:** ✅ 94%

