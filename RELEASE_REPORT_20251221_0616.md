# RELEASE REPORT - Architecture Nginx Centralisée

**Date:** Sun Dec 21 06:17:06 AM UTC 2025
**Environnement:** Production
**Procédure:** RQC Strict

---
Sun Dec 21 06:16:21 AM UTC 2025


## A. PRÉ-FLIGHT CHECKS

### A1. policy-check-ports.sh --strict
```
=== Contrôle des ports host exposés ===


✅ Aucune violation détectée
```

**Exit Code:** 0
**Status:** ✅ PASS

### A2. policy-check-proxy-net.sh --strict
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

### A3. audit-compliance.sh --save
```
==========================================
AUDIT DE CONFORMITÉ - Architecture Nginx
Date: Sun Dec 21 06:16:26 AM UTC 2025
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
        "EndpointID": "2b450310d8d221988e0bda12434184c4c8af6521278cdf9297c849cc9cdf0991",
        "MacAddress": "3e:dc:1b:c2:7a:f9",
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
Date: Sun Dec 21 06:16:28 AM UTC 2025

Audit sauvegardé dans: /root/proofs/compliance_audit_20251221_061626.txt
```

**Exit Code:** 0
**Status:** ✅ PASS

## B. ÉTAT SYSTÈME (AVANT DÉPLOIEMENT)

### B1. docker ps (ports exposés)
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
orientationpro-api-1          Up 15 seconds                  3000/tcp, 0.0.0.0:6464->6464/tcp, [::]:6464->6464/tcp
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

### B2. docker network inspect proxy-net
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
        "EndpointID": "b5e169f8940ef9005be3e0360a0243197ee7e87518617b8a412401b136be43ba",
        "MacAddress": "fa:db:12:2f:85:0c",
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

### B3. nginx -t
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

## C. TESTS POST-DÉPLOIEMENT

### C1. Tests TLS/HTTP2 (domaines principaux)

**cms.prefecturedjouelefini.cg:**
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0    29    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
HTTP/2 302 
server: nginx/1.29.4
date: Sun, 21 Dec 2025 06:16:33 GMT
content-type: text/plain; charset=utf-8
content-length: 29
content-security-policy: script-src 'self' 'unsafe-eval';worker-src 'self' blob:;child-src 'self' blob:;img-src 'self' data: blob: https://raw.githubusercontent.com https://avatars.githubusercontent.com;media-src 'self';connect-src 'self' https://* wss://*;default-src 'self';base-uri 'self';font-src 'self' https: data:;form-action 'self';frame-ancestors 'self';object-src 'none';script-src-attr 'none';style-src 'self' https: 'unsafe-inline'
x-powered-by: Directus
```

**bantudelice.cg:**
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
HTTP/2 500 
server: nginx/1.29.4
content-type: text/html; charset=UTF-8
cache-control: no-cache, private
date: Sun, 21 Dec 2025 06:16:33 GMT
set-cookie: XSRF-TOKEN=eyJpdiI6ImovTDExYlRET1krYVp4ZGt4UG9aRHc9PSIsInZhbHVlIjoiNjBheCszUDV0bitoMzFVcnlkMjNLZ3lHT1I4M1gxWTBDQ2JrWk1vWTU1TERNSUJjUG1JOXhlaG5tRlpEM1JrZnRDb2VJaVprQlRVM3lDOVlXcnhKNDhHTUp5UTJpaDg3ckVDamJOYTNHdmdwS0xFMzJnc1dCQmJoYWtza3Z2UkciLCJtYWMiOiI2MzNkNmQ4ZjFjMDI3NGE4ZGMxZDUxOGY2MTczOGYzMTM3OGFjYmM2NzNkZThlN2RjZDI5ZmQwMzg3Y2RiYTIzIiwidGFnIjoiIn0%3D; expires=Sun, 21 Dec 2025 08:16:33 GMT; Max-Age=7200; path=/; secure
set-cookie: thedrop247_session=eyJpdiI6ImV5b0hqWlNKL1VxTHowaklMdmxGZlE9PSIsInZhbHVlIjoiNHljMUsxOUJrbGUyQWd1VnRYM2NESVdibTZ6MlY4c2RHZ1Mrb083MUxNVFlBNmFqQkZZUTQvbC9nZXMxbHJDWmkxTWNidFN1L2M2VVZGRUx0bmd1SThySFY1SzlrMzEvRDBvUTdGTkpDVjZBWHFXdkNqWG9mRjBEcGN0Y2E0VUYiLCJtYWMiOiI4ZWVkYWEzNDQxNTgyNWRiMjcwYjJkZWYxZWE5MjM1Yzk1MjA4MDJhZDVmOWIxNTVhNTQzNzgxYTRiM2E0NmU2IiwidGFnIjoiIn0%3D; expires=Sun, 21 Dec 2025 08:16:33 GMT; Max-Age=7200; path=/; secure; httponly
```

**orientationpro.cg:**
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: orientationpro.cg
### C2. Tests Health Endpoints

**Prefecture Directus:**
```
Connecting to prefecture_directus:8055 (172.25.0.4:8055)
writing to stdout
-                    100% |********************************|    15  0:00:00 ETA
written to stdout
{"status":"ok"}```

**BantuDelice Backend:**
```
{"status":"ok","timestamp":"2025-12-21T06:16:36.716Z","service":"BantuDelice API","version":"1.0.0"}Connecting to bantudelice_backend:3001 (172.24.0.5:3001)
writing to stdout
-                    100% |********************************|   100  0:00:00 ETA
written to stdout
```

**OrientationPro Web:**
```
Connecting to orientationpro-web-1:80 (172.25.0.5:80)
writing to stdout
-                    100% |********************************|  1733  0:00:00 ETA
written to stdout

```


## D. CONCLUSION


## D. CONCLUSION

**DÉCISION: ❌ NO-GO**

Résultats des contrôles:
- policy-check-ports.sh: ✅ PASS (Exit Code: 0)
- policy-check-proxy-net.sh: ❌ FAIL (Exit Code: 1)
- audit-compliance.sh: ✅ PASS (Exit Code: 0)
- nginx -t: ✅ PASS (Exit Code: 0)

**VIOLATION DÉTECTÉE:**
Services manquants sur proxy-net:
- signalcity_frontend
- signalcity_api

**ACTION REQUISE:**
1. Modifier `/srv/topcenter/signalcity/docker-compose.yml` pour ajouter:
   ```yaml
   networks:
     proxy-net:
       external: true
   ```
2. Connecter les services:
   ```yaml
   services:
     frontend:
       networks:
         - proxy-net
     api:
       networks:
         - proxy-net
   ```
3. Redéployer: `cd /srv/topcenter/signalcity && docker compose up -d`
4. Vérifier: `/usr/local/bin/policy-check-proxy-net.sh --strict`
5. Relancer cette procédure RQC après correction

**AUCUN DÉPLOIEMENT AUTORISÉ TANT QUE CETTE VIOLATION N'EST PAS CORRIGÉE.**

---
**Rapport généré:** Sun Dec 21 06:17:06 AM UTC 2025
**Fichier:** /opt/reseau-telecom-nginx/RELEASE_REPORT_20251221_0616.md
Sun Dec 21 06:17:06 AM UTC 2025
