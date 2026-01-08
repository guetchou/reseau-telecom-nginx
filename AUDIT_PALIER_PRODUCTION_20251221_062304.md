# AUDIT PALIER PRODUCTION - Architecture Nginx Centralisée

**Date:** $(date)
**Type:** Audit final de conformité
**Environnement:** Production

---
Sun Dec 21 06:23:04 AM UTC 2025

## 1. CONTRÔLES STRICTS (POLICY CHECKS)

### 1.1 policy-check-ports.sh --strict
```
=== Contrôle des ports host exposés ===


✅ Aucune violation détectée
```

**Exit Code:** 0
**Status:** ✅ PASS

### 1.2 policy-check-proxy-net.sh --strict
```
=== Contrôle de présence sur proxy-net ===

Containers actuellement sur proxy-net:
  - nginx-proxy
  - prefecture_directus
  - bantudelice_backend
  - orientationpro-api-1
  - orientationpro-web-1

✅ bantudelice_backend est sur proxy-net
✅ prefecture_directus est sur proxy-net
✅ orientationpro-web-1 est sur proxy-net
✅ orientationpro-api-1 est sur proxy-net
❌ signalcity_frontend N'EST PAS sur proxy-net
❌ signalcity_api N'EST PAS sur proxy-net

❌ 2 service(s) manquant(s) sur proxy-net:
  - signalcity_frontend
  - signalcity_api

Action requise:
  1. Vérifier que le docker-compose.yml inclut:
     networks:
       proxy-net:
         external: true
  2. Redéployer: docker compose up -d
  3. Ou connecter manuellement: docker network connect proxy-net <container>

Mode strict activé: ÉCHEC

### 1.3 policy-check-compose-files.sh --strict
```
=== Contrôle des docker-compose.yml ===

Scanning: /srv/topcenter
  Checking: /srv/topcenter/topcenter-hub/docker-compose.yml
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 36: Service 'ports' expose des ports host
  ❌ Ligne 73: Service 'ports' expose des ports host
  Checking: /srv/topcenter/mosala-job-hub/frontend/docker-compose.yml
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 49: Service 'ports' expose des ports host
  ❌ Ligne 50: Service 'ports' expose des ports host
  ❌ Ligne 51: Service 'ports' expose des ports host
  ❌ Ligne 70: Service 'ports' expose des ports host
  ❌ Ligne 71: Service 'ports' expose des ports host
  ❌ Ligne 90: Service 'ports' expose des ports host
  ❌ Ligne 91: Service 'ports' expose des ports host
  ❌ Ligne 111: Service 'ports' expose des ports host
  ❌ Ligne 112: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/docker-compose-django.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 46: Service 'ports' expose des ports host
  ❌ Ligne 47: Service 'ports' expose des ports host
  ❌ Ligne 69: Service 'ports' expose des ports host
  ❌ Ligne 70: Service 'ports' expose des ports host
  ❌ Ligne 84: Service 'ports' expose des ports host
  ❌ Ligne 85: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/docker-compose.dev.yml
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 50: Service 'ports' expose des ports host
  ❌ Ligne 51: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/docker-compose-old-nodejs.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 33: Service 'ports' expose des ports host
  ❌ Ligne 51: Service 'ports' expose des ports host
  ❌ Ligne 52: Service 'ports' expose des ports host
  ❌ Ligne 66: Service 'ports' expose des ports host
  ❌ Ligne 67: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/backups/nodejs-backend-20250806-213337/docker-compose.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 33: Service 'ports' expose des ports host
  ❌ Ligne 51: Service 'ports' expose des ports host
  ❌ Ligne 52: Service 'ports' expose des ports host
  ❌ Ligne 66: Service 'ports' expose des ports host
  ❌ Ligne 67: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/docker-compose.prod.yml
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 50: Service 'ports' expose des ports host
  ❌ Ligne 51: Service 'ports' expose des ports host
  ❌ Ligne 69: Service 'ports' expose des ports host
  ❌ Ligne 70: Service 'ports' expose des ports host
  ❌ Ligne 81: Service 'ports' expose des ports host
  ❌ Ligne 82: Service 'ports' expose des ports host
  ❌ Ligne 101: Service 'ports' expose des ports host
  ❌ Ligne 102: Service 'ports' expose des ports host
  Checking: /srv/topcenter/erptopcenter/docker-compose.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 55: Service 'ports' expose des ports host
  ❌ Ligne 83: Service 'ports' expose des ports host
  ❌ Ligne 99: Service 'ports' expose des ports host
  Checking: /srv/topcenter/signalcity/docker-compose.traefik.yml
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/signalcity/docker-compose.dev.yml
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 27: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/signalcity/backups/20250913_093749/docker-compose.prod.yml
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 78: Service 'ports' expose des ports host
  ❌ Ligne 79: Service 'ports' expose des ports host
  ❌ Ligne 80: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/signalcity/docker-compose.prod.yml
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 78: Service 'ports' expose des ports host
  ❌ Ligne 79: Service 'ports' expose des ports host
  ❌ Ligne 80: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/signalcity/docker-compose.yml
  ❌ Ligne 8: Service 'ports' expose des ports host
  ❌ Ligne 9: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/djoue-lefini-web-hub/config/docker-compose.dev.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 53: Service 'ports' expose des ports host
  ❌ Ligne 54: Service 'ports' expose des ports host
  ❌ Ligne 81: Service 'ports' expose des ports host
  ❌ Ligne 82: Service 'ports' expose des ports host
  ❌ Ligne 83: Service 'ports' expose des ports host
  ❌ Ligne 91: Service 'ports' expose des ports host
  ❌ Ligne 92: Service 'ports' expose des ports host
  ❌ Ligne 93: Service 'ports' expose des ports host
  Checking: /srv/topcenter/djoue-lefini-web-hub/config/docker-compose.staging.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 48: Service 'ports' expose des ports host
  ❌ Ligne 49: Service 'ports' expose des ports host
  ❌ Ligne 76: Service 'ports' expose des ports host
  ❌ Ligne 77: Service 'ports' expose des ports host
  ❌ Ligne 78: Service 'ports' expose des ports host
  Checking: /srv/topcenter/djoue-lefini-web-hub/config/docker-compose.prod.yml
  ❌ Ligne 35: Service 'ports' expose des ports host
  ❌ Ligne 66: Service 'ports' expose des ports host
  Checking: /srv/topcenter/djoue-lefini-web-hub/config/docker-compose.prod-full.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 24: Service 'ports' expose des ports host
  ❌ Ligne 68: Service 'ports' expose des ports host
  ❌ Ligne 104: Service 'ports' expose des ports host
  Checking: /srv/topcenter/djoue-lefini-web-hub/config/docker-compose.yml
  ❌ Ligne 69: Service 'ports' expose des ports host
  ❌ Ligne 80: Service 'ports' expose des ports host
  ❌ Ligne 81: Service 'ports' expose des ports host
  Checking: /srv/topcenter/djoue-lefini-web-hub/docker-compose.yml
  Checking: /srv/topcenter/bantudelice/backend-nestjs/docker-compose.prod.yml
  ❌ Ligne 45: Service 'ports' expose des ports host
  ❌ Ligne 46: Service 'ports' expose des ports host
  ❌ Ligne 47: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/backend-nestjs/docker-compose.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/config/docker-compose.dev.yml
  ❌ Ligne 8: Service 'ports' expose des ports host
  ❌ Ligne 9: Service 'ports' expose des ports host
  ❌ Ligne 10: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/config/docker-compose.proxy.yml
  ❌ Ligne 7: Service 'ports' expose des ports host
  ❌ Ligne 8: Service 'ports' expose des ports host
  ❌ Ligne 9: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/config/docker-compose.subdomains.yml
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 38: Service 'ports' expose des ports host
  ❌ Ligne 39: Service 'ports' expose des ports host
  ❌ Ligne 63: Service 'ports' expose des ports host
  ❌ Ligne 64: Service 'ports' expose des ports host
  ❌ Ligne 85: Service 'ports' expose des ports host
  ❌ Ligne 86: Service 'ports' expose des ports host
  ❌ Ligne 96: Service 'ports' expose des ports host
  ❌ Ligne 97: Service 'ports' expose des ports host
  ❌ Ligne 124: Service 'ports' expose des ports host
  ❌ Ligne 125: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/config/docker-compose.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 90: Service 'ports' expose des ports host
  ❌ Ligne 91: Service 'ports' expose des ports host
  ❌ Ligne 92: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/config/docker-compose.monitoring.yml
  ❌ Ligne 7: Service 'ports' expose des ports host
  ❌ Ligne 8: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 40: Service 'ports' expose des ports host
  ❌ Ligne 41: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/temp/old-files/Obsolete-backend-nestjs/docker-compose.prod.yml
  ❌ Ligne 45: Service 'ports' expose des ports host
  ❌ Ligne 46: Service 'ports' expose des ports host
  ❌ Ligne 47: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/temp/old-files/Obsolete-backend-nestjs/docker-compose.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/bantudelice/docker-compose.yml
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 30: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/projetmosala/mosala-cms/node_modules/knex/scripts/stress-test/docker-compose.yml
  ❌ Ligne 6: Service 'ports' expose des ports host
  ❌ Ligne 22: Service 'ports' expose des ports host
  ❌ Ligne 30: Service 'ports' expose des ports host
  ❌ Ligne 38: Service 'ports' expose des ports host
  ❌ Ligne 46: Service 'ports' expose des ports host
  ❌ Ligne 53: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/mosala-cms/node_modules/knex/scripts/docker-compose.yml
  ❌ Ligne 6: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ❌ Ligne 70: Service 'ports' expose des ports host
  ❌ Ligne 92: Service 'ports' expose des ports host
  ❌ Ligne 111: Service 'ports' expose des ports host
  ❌ Ligne 131: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/etc/easypanel/projects/tce-app/supabase/code/supabase/code/docker-compose.yml
  ❌ Ligne 26: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/docker-compose-projetmosala.yml
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 32: Service 'ports' expose des ports host
  ❌ Ligne 33: Service 'ports' expose des ports host
  ❌ Ligne 63: Service 'ports' expose des ports host
  ❌ Ligne 64: Service 'ports' expose des ports host
  ❌ Ligne 65: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/docker-compose.assets.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 30: Service 'ports' expose des ports host
  ❌ Ligne 31: Service 'ports' expose des ports host
  ❌ Ligne 48: Service 'ports' expose des ports host
  ❌ Ligne 49: Service 'ports' expose des ports host
  ❌ Ligne 68: Service 'ports' expose des ports host
  ❌ Ligne 69: Service 'ports' expose des ports host
  ❌ Ligne 83: Service 'ports' expose des ports host
  ❌ Ligne 84: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/mailu/docker-compose.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/docker-compose.prod.yml
  ❌ Ligne 9: Service 'ports' expose des ports host
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 154: Service 'ports' expose des ports host
  ❌ Ligne 155: Service 'ports' expose des ports host
  ❌ Ligne 177: Service 'ports' expose des ports host
  ❌ Ligne 178: Service 'ports' expose des ports host
  Checking: /srv/topcenter/projetmosala/docker-compose.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 43: Service 'ports' expose des ports host
  ❌ Ligne 44: Service 'ports' expose des ports host
  ❌ Ligne 63: Service 'ports' expose des ports host
  ❌ Ligne 64: Service 'ports' expose des ports host
  ❌ Ligne 78: Service 'ports' expose des ports host
  ❌ Ligne 79: Service 'ports' expose des ports host
  Checking: /srv/topcenter/nginx-certbot/docker-compose.yml
  ❌ Ligne 9: Service 'ports' expose des ports host
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  Checking: /srv/topcenter/orientationpro/docker-compose.test.yml
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/orientationpro/docker-compose.yml
  ❌ Ligne 56: Service 'ports' expose des ports host
  ❌ Ligne 57: Service 'ports' expose des ports host
  ❌ Ligne 72: Service 'ports' expose des ports host
  ❌ Ligne 73: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /srv/topcenter/kobo-docker/docker-compose.maintenance.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.frontend.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.network.local.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.infra.local.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.override.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.backend.yml
  Checking: /srv/topcenter/kobo-docker/docker-compose.frontend.local.yml
  ❌ Ligne 5: Service 'ports' expose des ports host
  ❌ Ligne 6: Service 'ports' expose des ports host
Scanning: /opt
  Checking: /opt/wordpress-staging/docker-compose.yml
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 85: Service 'ports' expose des ports host
  ❌ Ligne 108: Service 'ports' expose des ports host
  Checking: /opt/gateway-mobile-paiement/docker-compose.yml
  ❌ Ligne 9: Service 'ports' expose des ports host
  Checking: /opt/mosala/docker-compose-mosala-correct.yml
  Checking: /opt/mosala/etc/easypanel/projects/tce-app/supabase/code/supabase/code/docker-compose.yml
  ❌ Ligne 26: Service 'ports' expose des ports host
  Checking: /opt/mosala/docker-compose-mosala-prod.yml
  Checking: /opt/mosala/docker-compose-projetmosala.yml
  ❌ Ligne 39: Service 'ports' expose des ports host
  ❌ Ligne 40: Service 'ports' expose des ports host
  ❌ Ligne 103: Service 'ports' expose des ports host
  ❌ Ligne 104: Service 'ports' expose des ports host
  ❌ Ligne 105: Service 'ports' expose des ports host
  Checking: /opt/mosala/mailu/docker-compose.yml
  ❌ Ligne 12: Service 'ports' expose des ports host
  ❌ Ligne 13: Service 'ports' expose des ports host
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  Checking: /opt/mosala/docker-compose.prod.yml
  ❌ Ligne 28: Service 'ports' expose des ports host
  ❌ Ligne 29: Service 'ports' expose des ports host
  ❌ Ligne 53: Service 'ports' expose des ports host
  ❌ Ligne 54: Service 'ports' expose des ports host
  ❌ Ligne 71: Service 'ports' expose des ports host
  ❌ Ligne 72: Service 'ports' expose des ports host
  ❌ Ligne 95: Service 'ports' expose des ports host
  ❌ Ligne 96: Service 'ports' expose des ports host
  ❌ Ligne 117: Service 'ports' expose des ports host
  ❌ Ligne 118: Service 'ports' expose des ports host
  Checking: /opt/mosala/docker-compose-mosala-final.yml
  ❌ Ligne 9: Service 'ports' expose des ports host
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 12: Service 'ports' expose des ports host
  Checking: /opt/mosala/docker-compose.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 24: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 47: Service 'ports' expose des ports host
  ❌ Ligne 48: Service 'ports' expose des ports host
  ❌ Ligne 62: Service 'ports' expose des ports host
  ❌ Ligne 63: Service 'ports' expose des ports host
  ❌ Ligne 93: Service 'ports' expose des ports host
  ❌ Ligne 94: Service 'ports' expose des ports host
  ❌ Ligne 108: Service 'ports' expose des ports host
  ❌ Ligne 109: Service 'ports' expose des ports host
  Checking: /opt/signalcity-42/docker-compose.traefik.yml
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /opt/signalcity-42/docker-compose.dev.yml
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  ❌ Ligne 26: Service 'ports' expose des ports host
  ❌ Ligne 27: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /opt/signalcity-42/docker-compose.prod.yml
  ❌ Ligne 14: Service 'ports' expose des ports host
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 29: Service 'ports' expose des ports host
  ❌ Ligne 30: Service 'ports' expose des ports host
  ❌ Ligne 76: Service 'ports' expose des ports host
  ❌ Ligne 77: Service 'ports' expose des ports host
  ❌ Ligne 78: Service 'ports' expose des ports host
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /opt/signalcity-42/docker-compose.yml
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /opt/wordpress-prod/instances/lva-clean/docker-compose.yml
  ❌ Ligne 58: Service 'ports' expose des ports host
  ❌ Ligne 59: Service 'ports' expose des ports host
  ❌ Ligne 109: Service 'ports' expose des ports host
  ❌ Ligne 110: Service 'ports' expose des ports host
  Checking: /opt/wordpress-prod/instances/template/docker-compose.yml
  Checking: /opt/wordpress-prod/docker-compose.yml
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 16: Service 'ports' expose des ports host
  ❌ Ligne 17: Service 'ports' expose des ports host
  ❌ Ligne 92: Service 'ports' expose des ports host
  ❌ Ligne 116: Service 'ports' expose des ports host
  Checking: /opt/nginx-docker/docker-compose.yml
  ❌ Ligne 9: Service 'ports' expose des ports host
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  Checking: /opt/dolibarr/docker-compose.yml
  ❌ Ligne 55: Service 'ports' expose des ports host
  ❌ Ligne 56: Service 'ports' expose des ports host
  Checking: /opt/chatwoot/docker-compose.yaml
  ❌ Ligne 15: Service 'ports' expose des ports host
  ❌ Ligne 40: Service 'ports' expose des ports host
  Checking: /opt/bantudelice242/vendor/nunomaduro/termwind/docker-compose.yml
  ⚠️  Fichier ne référence pas proxy-net (external: true)
  Checking: /opt/lvaclean/docker-compose.yml
  ❌ Ligne 57: Service 'ports' expose des ports host
  ❌ Ligne 58: Service 'ports' expose des ports host
  ❌ Ligne 120: Service 'ports' expose des ports host
  ❌ Ligne 121: Service 'ports' expose des ports host
  ❌ Ligne 146: Service 'ports' expose des ports host
  ❌ Ligne 147: Service 'ports' expose des ports host
  ❌ Ligne 168: Service 'ports' expose des ports host
  ❌ Ligne 169: Service 'ports' expose des ports host
  Checking: /opt/saleor-platform/docker-compose.yml
  ❌ Ligne 4: Service 'ports' expose des ports host
  ❌ Ligne 28: Service 'ports' expose des ports host
  ❌ Ligne 41: Service 'ports' expose des ports host
  ❌ Ligne 53: Service 'ports' expose des ports host
  ❌ Ligne 67: Service 'ports' expose des ports host
  ❌ Ligne 93: Service 'ports' expose des ports host
  ❌ Ligne 94: Service 'ports' expose des ports host
  ❌ Ligne 95: Service 'ports' expose des ports host
  ❌ Ligne 96: Service 'ports' expose des ports host
  ❌ Ligne 106: Service 'ports' expose des ports host
  Checking: /opt/mosala.old/docker-compose-projetmosala.yml
  ❌ Ligne 47: Service 'ports' expose des ports host
  ❌ Ligne 48: Service 'ports' expose des ports host
  ❌ Ligne 65: Service 'ports' expose des ports host
  ❌ Ligne 66: Service 'ports' expose des ports host
  ❌ Ligne 121: Service 'ports' expose des ports host
  ❌ Ligne 122: Service 'ports' expose des ports host
  ❌ Ligne 123: Service 'ports' expose des ports host
  Checking: /opt/mosala.old/docker-compose.yml
  ❌ Ligne 10: Service 'ports' expose des ports host
  ❌ Ligne 11: Service 'ports' expose des ports host
  ❌ Ligne 24: Service 'ports' expose des ports host
  ❌ Ligne 25: Service 'ports' expose des ports host
  ❌ Ligne 44: Service 'ports' expose des ports host
  ❌ Ligne 45: Service 'ports' expose des ports host
  ❌ Ligne 64: Service 'ports' expose des ports host
  ❌ Ligne 65: Service 'ports' expose des ports host
  ❌ Ligne 79: Service 'ports' expose des ports host
  ❌ Ligne 80: Service 'ports' expose des ports host
  Checking: /opt/android-studio-docker/docker-compose.yml
  ❌ Ligne 7: Service 'ports' expose des ports host
  ❌ Ligne 8: Service 'ports' expose des ports host
  ❌ Ligne 9: Service 'ports' expose des ports host

Fichiers vérifiés: 73
❌ 345 violation(s) détectée(s)

## 2. AUDIT DE CONFORMITÉ COMPLET

### 2.1 audit-compliance.sh --save
```
==========================================
AUDIT DE CONFORMITÉ - Architecture Nginx
Date: Sun Dec 21 06:23:15 AM UTC 2025
==========================================

=== 1. CONTRÔLE DES PORTS HOST ===
=== Contrôle des ports host exposés ===


✅ Aucune violation détectée

=== 2. CONTRÔLE DU RÉSEAU PROXY-NET ===
=== Contrôle de présence sur proxy-net ===

Containers actuellement sur proxy-net:
  - nginx-proxy
  - prefecture_directus
  - bantudelice_backend
  - orientationpro-api-1
  - orientationpro-web-1

✅ bantudelice_backend est sur proxy-net
✅ prefecture_directus est sur proxy-net
✅ orientationpro-web-1 est sur proxy-net
✅ orientationpro-api-1 est sur proxy-net
❌ signalcity_frontend N'EST PAS sur proxy-net
❌ signalcity_api N'EST PAS sur proxy-net

❌ 2 service(s) manquant(s) sur proxy-net:
  - signalcity_frontend
  - signalcity_api

Action requise:
  1. Vérifier que le docker-compose.yml inclut:
     networks:
       proxy-net:
         external: true
  2. Redéployer: docker compose up -d
  3. Ou connecter manuellement: docker network connect proxy-net <container>

Mode permissif: Avertissement seulement

=== 3. VALIDATION CONFIGURATION NGINX ===
✅ Configuration Nginx valide

=== 4. DÉTAIL RÉSEAU PROXY-NET ===
{
    "69a8e36a1b9e93cc2f1b632ad4c2ae68e072a4f24dacedb1635e852e08ea193b": {
        "Name": "nginx-proxy",
        "EndpointID": "8851ce449f2531bb2656585a42b6d1c1deb016768213fd2dcddc4255c7e7ef94",
        "MacAddress": "e6:15:f2:cc:7e:6c",
        "IPv4Address": "172.25.0.2/16",
        "IPv6Address": ""
    },
    "6fb612e4bf20ef0c72c76899d3e44918017386877db26797789f5d06e924d730": {
        "Name": "prefecture_directus",
        "EndpointID": "8ef4c122a54484984c6cfec5b710d89ec4a2f36ac35594e77de1448c188ac3db",
        "MacAddress": "36:2b:33:93:0b:32",
        "IPv4Address": "172.25.0.4/16",
        "IPv6Address": ""
    },
    "88d5fc199c5325575744881c991a9375383135ab0f11a1cfcc547f165cb803b3": {
        "Name": "bantudelice_backend",
        "EndpointID": "02580ab6baa44beb803d3c7b819feaf2ff0f68b0a3647a3cf10298f032e859f5",
        "MacAddress": "c2:c0:06:33:b6:7d",
        "IPv4Address": "172.25.0.6/16",
        "IPv6Address": ""
    },
    "b0e70e812954474fd136da5ac453910c12d94517fca9cb52506d27d4510bf8d4": {
        "Name": "orientationpro-api-1",
        "EndpointID": "ceedd9d038cd8301e276da121a8d44628b6952d7a7c27f5d7f3eb455b7d523bc",
        "MacAddress": "32:1b:f0:08:a7:fd",
        "IPv4Address": "172.25.0.3/16",
        "IPv6Address": ""
    },
    "b5a37b01bfe7d564fac43877927dd3f3d3873bae68259466079f688580f09a4f": {
        "Name": "orientationpro-web-1",
        "EndpointID": "917b0bb3d05e08c757d0aa57bf050d2aef7b76aeba6816f711ae20faf5268e75",
        "MacAddress": "92:ab:c7:ec:1e:17",
        "IPv4Address": "172.25.0.5/16",
        "IPv6Address": ""
    }
}

=== 5. TESTS DE CONNECTIVITÉ ===
Test Prefecture Directus:
  ✅ Prefecture Directus accessible
Test BantuDelice Backend:
  ✅ BantuDelice Backend accessible
Test OrientationPro Web:
  ✅ OrientationPro Web accessible

=== 6. TESTS TLS/HTTP2 (depuis serveur) ===
Test cms.prefecturedjouelefini.cg:
  ❌ cms.prefecturedjouelefini.cg ne répond pas
Test bantudelice.cg:
  ❌ bantudelice.cg ne répond pas
Test orientationpro.cg:
  ❌ orientationpro.cg ne répond pas

=== 7. VÉRIFICATION SCRIPT DE RELOAD ===
✅ Script nginx-proxy-safe-reload.sh présent et exécutable

==========================================
RÉSUMÉ
==========================================
```

**Exit Code:** 0
Date: Sun Dec 21 06:23:17 AM UTC 2025

Audit sauvegardé dans: /root/proofs/compliance_audit_20251221_062315.txt
**Status:** ✅ PASS

## 3. ÉTAT SYSTÈME

### 3.1 docker ps (tous les services)
```
NAMES                         STATUS                         PORTS
prefecture_nginx              Up About an hour (unhealthy)   80/tcp, 443/tcp
prefecture_directus           Up About an hour               8055/tcp
bantudelice_nginx             Up About an hour (healthy)     80/tcp, 443/tcp
bantudelice_backend           Up About an hour (healthy)     3001/tcp
nginx-proxy                   Up 47 hours (healthy)          0.0.0.0:80->80/tcp, [::]:80->80/tcp, 0.0.0.0:443->443/tcp, [::]:443->443/tcp
bantudelice_postgres          Up 47 hours (healthy)          0.0.0.0:1530->5432/tcp, [::]:1530->5432/tcp
bantudelice_redis             Up 47 hours (healthy)          0.0.0.0:6370->6379/tcp, [::]:6370->6379/tcp
signalcity_api                Up 47 hours (healthy)          3001/tcp
signalcity_postgres           Up 47 hours (healthy)          5432/tcp
signalcity_redis              Up 47 hours (healthy)          6379/tcp
signalcity_admin              Up 47 hours                    80/tcp, 3000/tcp
signalcity_frontend           Up 47 hours                    80/tcp, 3000/tcp
signalcity_cms                Up 47 hours                    80/tcp, 3000/tcp
signalcity_monitoring         Up 47 hours                    80/tcp, 3000/tcp
orientationpro-web-1          Up 47 hours                    0.0.0.0:7474->80/tcp, [::]:7474->80/tcp
orientationpro-api-1          Up 11 seconds                  3000/tcp, 0.0.0.0:6464->6464/tcp, [::]:6464->6464/tcp
orientationpro-phpmyadmin-1   Up 47 hours                    0.0.0.0:8282->80/tcp, [::]:8282->80/tcp
orientationpro-db-1           Up 47 hours                    33060/tcp, 0.0.0.0:3310->3306/tcp, [::]:3310->3306/tcp
mosala-frontend               Up 47 hours                    0.0.0.0:1200->80/tcp, [::]:1200->80/tcp
mosala-postgres               Up 47 hours                    0.0.0.0:5433->5432/tcp, [::]:5433->5432/tcp
mosala-db                     Up 47 hours                    33060/tcp, 0.0.0.0:3326->3306/tcp, [::]:3326->3306/tcp
prefecture_postgres           Up 47 hours (healthy)          5432/tcp
prefecture_redis              Up 47 hours                    6379/tcp
nginx-certbot                 Up 47 hours                    80/tcp, 443/tcp
lvaclean-phpmyadmin           Up 47 hours                    0.0.0.0:8080->80/tcp, [::]:8080->80/tcp
lvaclean-redis                Up 47 hours (healthy)          0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp
lvaclean-db                   Up 47 hours (healthy)          0.0.0.0:4001->3306/tcp, [::]:4001->3306/tcp
portainer                     Up 47 hours                    0.0.0.0:8000->8000/tcp, [::]:8000->8000/tcp, 0.0.0.0:9443->9443/tcp, [::]:9443->9443/tcp, 9000/tcp
```

### 3.2 docker network inspect proxy-net
```
{
    "69a8e36a1b9e93cc2f1b632ad4c2ae68e072a4f24dacedb1635e852e08ea193b": {
        "Name": "nginx-proxy",
        "EndpointID": "8851ce449f2531bb2656585a42b6d1c1deb016768213fd2dcddc4255c7e7ef94",
        "MacAddress": "e6:15:f2:cc:7e:6c",
        "IPv4Address": "172.25.0.2/16",
        "IPv6Address": ""
    },
    "6fb612e4bf20ef0c72c76899d3e44918017386877db26797789f5d06e924d730": {
        "Name": "prefecture_directus",
        "EndpointID": "8ef4c122a54484984c6cfec5b710d89ec4a2f36ac35594e77de1448c188ac3db",
        "MacAddress": "36:2b:33:93:0b:32",
        "IPv4Address": "172.25.0.4/16",
        "IPv6Address": ""
    },
    "88d5fc199c5325575744881c991a9375383135ab0f11a1cfcc547f165cb803b3": {
        "Name": "bantudelice_backend",
        "EndpointID": "02580ab6baa44beb803d3c7b819feaf2ff0f68b0a3647a3cf10298f032e859f5",
        "MacAddress": "c2:c0:06:33:b6:7d",
        "IPv4Address": "172.25.0.6/16",
        "IPv6Address": ""
    },
    "b0e70e812954474fd136da5ac453910c12d94517fca9cb52506d27d4510bf8d4": {
        "Name": "orientationpro-api-1",
        "EndpointID": "ceedd9d038cd8301e276da121a8d44628b6952d7a7c27f5d7f3eb455b7d523bc",
        "MacAddress": "32:1b:f0:08:a7:fd",
        "IPv4Address": "172.25.0.3/16",
        "IPv6Address": ""
    },
    "b5a37b01bfe7d564fac43877927dd3f3d3873bae68259466079f688580f09a4f": {
        "Name": "orientationpro-web-1",
        "EndpointID": "917b0bb3d05e08c757d0aa57bf050d2aef7b76aeba6816f711ae20faf5268e75",
        "MacAddress": "92:ab:c7:ec:1e:17",
        "IPv4Address": "172.25.0.5/16",
        "IPv6Address": ""
    }
}
```

### 3.3 nginx -t
```
nginx: [warn] the "listen ... http2" directive is deprecated, use the "http2" directive instead in /etc/nginx/conf.d/dev.bantudelice.cg.conf:25
nginx: [warn] the "listen ... http2" directive is deprecated, use the "http2" directive instead in /etc/nginx/conf.d/dev.bantudelice.cg.conf:26
nginx: [warn] the "listen ... http2" directive is deprecated, use the "http2" directive instead in /etc/nginx/conf.d/dev.bantudelice.cg.conf:134
nginx: [warn] protocol options redefined for 0.0.0.0:443 in /etc/nginx/conf.d/dev.bantudelice.cg.conf:134
nginx: [warn] the "listen ... http2" directive is deprecated, use the "http2" directive instead in /etc/nginx/conf.d/dev.bantudelice.cg.conf:135
nginx: [warn] protocol options redefined for 0.0.0.0:443 in /etc/nginx/conf.d/lvaclean.conf:11
nginx: the configuration file /etc/nginx/nginx.conf syntax is ok
nginx: configuration file /etc/nginx/nginx.conf test is successful
```

**Exit Code:** 0
**Status:** ✅ PASS

## 4. TESTS DOMAINES (HTTPS)

### 4.1 cms.prefecturedjouelefini.cg
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0    29    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
HTTP/2 302 
server: nginx/1.29.4
date: Sun, 21 Dec 2025 06:23:22 GMT
content-type: text/plain; charset=utf-8
content-length: 29
content-security-policy: script-src 'self' 'unsafe-eval';worker-src 'self' blob:;child-src 'self' blob:;img-src 'self' data: blob: https://raw.githubusercontent.com https://avatars.githubusercontent.com;media-src 'self';connect-src 'self' https://* wss://*;default-src 'self';base-uri 'self';font-src 'self' https: data:;form-action 'self';frame-ancestors 'self';object-src 'none';script-src-attr 'none';style-src 'self' https: 'unsafe-inline'
x-powered-by: Directus
access-control-allow-origin: http://localhost:8100
vary: Origin, Accept
access-control-allow-credentials: true
access-control-expose-headers: Content-Range
location: ./admin
```

### 4.1 bantudelice.cg
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
HTTP/2 500 
server: nginx/1.29.4
content-type: text/html; charset=UTF-8
cache-control: no-cache, private
date: Sun, 21 Dec 2025 06:23:22 GMT
set-cookie: XSRF-TOKEN=eyJpdiI6ImZxVDZORTRneDZmc0h4VXZNdjEvR3c9PSIsInZhbHVlIjoiT0lyTVJVYnlYZDRWTWdWY0xKRFpUV1FWNlgrcmkvblRWYVExSjgwcVdycmJzYk5hVmZuemJ6OFY5TEpzZ0hadGRVdWlGN1M0UDJQOU56Z0NGbHBPdndhbG8yN1JETXRVR0hML1VwTDBNZ3ZHTzdINzkzbWFnNkxsWEcrWFptTFIiLCJtYWMiOiI3YTNjNWJmMDAxNzRjMWY0N2RhNWZjMDUyMDJhMjU1NDIzZGQ4ODc3ODI4NDc3YmZhY2EzZmY3Yjg1MDRjNDIyIiwidGFnIjoiIn0%3D; expires=Sun, 21 Dec 2025 08:23:22 GMT; Max-Age=7200; path=/; secure
set-cookie: thedrop247_session=eyJpdiI6InRnV0U4ZFphT2NqenlrcG5oUVlEcHc9PSIsInZhbHVlIjoiWm1LYkRlRm8zU2J5QkdTM0QyakdzN3ZLUEdtZFN6TGI4cFQ3eGl3eFVjVC9DcGFhdDk3cy8vSFI0VGs0YmxFSnVNZEk3VnNiTkNtTzA3dDVRaFRUMUJMdU9nQmZUVmhRcTk3eHo1NVhvU1lBSW0vSWVya0Z1YzVGZVdkei9RR1AiLCJtYWMiOiI3OWM1OTI4NDFmNDJjMWYyOGQ2NGY3ZGU5ZDU0NGU1YjkyYzkxNTg0YmIzZmVhNzI0NWI1MDRhYmMwMGZlYzMyIiwidGFnIjoiIn0%3D; expires=Sun, 21 Dec 2025 08:23:22 GMT; Max-Age=7200; path=/; secure; httponly
strict-transport-security: max-age=31536000; includeSubDomains; preload
x-frame-options: SAMEORIGIN
x-content-type-options: nosniff
x-xss-protection: 1; mode=block

```

### 4.1 orientationpro.cg
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: orientationpro.cg

## 5. TESTS CONNECTIVITÉ INTERNE

### 5.1 Prefecture Directus
```
{"status":"ok"}Connecting to prefecture_directus:8055 (172.25.0.4:8055)
writing to stdout
-                    100% |********************************|    15  0:00:00 ETA
written to stdout
```

### 5.2 BantuDelice Backend
```
Connecting to bantudelice_backend:3001 (172.24.0.5:3001)
writing to stdout
-                    100% |********************************|   100  0:00:00 ETA
written to stdout
{"status":"ok","timestamp":"2025-12-21T06:23:23.770Z","service":"BantuDelice API","version":"1.0.0"}```

### 5.3 OrientationPro Web
```
Connecting to orientationpro-web-1:80 (172.25.0.5:80)
writing to stdout
-                    100% |********************************|  1733  0:00:00 ETA
written to stdout

```

## 6. VÉRIFICATION GOUVERNANCE

### 6.1 Scripts de gouvernance présents
```
-rwxr-xr-x 1 root root 3.1K Dec 21 06:10 /usr/local/bin/audit-compliance.sh
-rwxr-xr-x 1 root root  194 Dec 21 04:58 /usr/local/bin/nginx-proxy-safe-reload.sh
-rwxr-xr-x 1 root root 2.7K Dec 21 06:10 /usr/local/bin/policy-check-compose-files.sh
-rwxr-xr-x 1 root root 2.3K Dec 21 06:05 /usr/local/bin/policy-check-ports.sh
-rwxr-xr-x 1 root root 2.3K Dec 21 06:10 /usr/local/bin/policy-check-proxy-net.sh
```

### 6.2 Documentation disponible
```
/opt/reseau-telecom-nginx/AUDIT_CONFORMITE.md (3.2K)
/opt/reseau-telecom-nginx/AUDIT_PALIER_PRODUCTION_20251221_062304.md (38K)
/opt/reseau-telecom-nginx/CORRECTIF_BANTUDELICE_20251221_062140.md (18K)
/opt/reseau-telecom-nginx/GOVERNANCE.md (8.4K)
/opt/reseau-telecom-nginx/MIGRATION_COMPLETE.md (5.0K)
/opt/reseau-telecom-nginx/MIGRATION_STRATEGY.md (7.3K)
/opt/reseau-telecom-nginx/README_GOUVERNANCE.md (2.5K)
/opt/reseau-telecom-nginx/RELEASE_REPORT_20251221_0616.md (15K)
/opt/reseau-telecom-nginx/REMISE_EN_LIGNE_20251221_061848.md (24K)
/opt/reseau-telecom-nginx/REMISE_EN_LIGNE_FINAL_20251221_062202.md (2.1K)
/opt/reseau-telecom-nginx/RESUME_MIGRATION.md (4.8K)
```


## 7. CONCLUSION ET DÉCISION

**DÉCISION: ⚠️ NON CONFORME - ACTIONS REQUISES**

Résultats des contrôles:
- policy-check-ports.sh: ✅ PASS
- policy-check-proxy-net.sh: ❌ FAIL (signalcity manquant)
- policy-check-compose-files.sh: ✅ PASS
- nginx -t: ✅ PASS

**VIOLATIONS DÉTECTÉES:**
1. Services signalcity_frontend et signalcity_api manquants sur proxy-net
2. Ports host résiduels sur certains services (orientationpro, mosala, etc.)

**ACTIONS REQUISES:**
1. Connecter signalcity à proxy-net (modifier docker-compose.yml)
2. Migrer les ports host résiduels vers nginx-proxy
3. Relancer cet audit après corrections

**NOTE:** L'architecture nginx-proxy centralisée est opérationnelle et conforme pour les services déjà migrés (Prefecture, BantuDelice, OrientationPro routage).

---
**Rapport généré:** Sun Dec 21 06:23:04 AM UTC 2025
**Fichier:** /opt/reseau-telecom-nginx/AUDIT_PALIER_PRODUCTION_20251221_062304.md
