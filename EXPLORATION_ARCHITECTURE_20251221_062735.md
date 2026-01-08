# EXPLORATION ARCHITECTURE - Analyse Complète

**Date:** $(date)
**Objectif:** Comprendre l'architecture existante avant toute modification

---
Sun Dec 21 06:27:35 AM UTC 2025

## 1. SCAN PORTS HÔTE

### 1.1 Ports ouverts sur l'hôte
```
LISTEN 0      4096         0.0.0.0:9443       0.0.0.0:*    users:(("docker-proxy",pid=4154,fd=7))       
LISTEN 0      4096         0.0.0.0:8282       0.0.0.0:*    users:(("docker-proxy",pid=5038,fd=7))       
LISTEN 0      511        127.0.0.1:45321      0.0.0.0:*    users:(("node",pid=1346316,fd=19))           
LISTEN 0      511          0.0.0.0:2000       0.0.0.0:*    users:(("next-server (v1",pid=4136106,fd=19))
LISTEN 0      4096         0.0.0.0:1530       0.0.0.0:*    users:(("docker-proxy",pid=5081,fd=7))       
LISTEN 0      4096         0.0.0.0:1200       0.0.0.0:*    users:(("docker-proxy",pid=3495,fd=7))       
LISTEN 0      4096         0.0.0.0:443        0.0.0.0:*    users:(("docker-proxy",pid=5279,fd=7))       
LISTEN 0      128          0.0.0.0:22         0.0.0.0:*    users:(("sshd",pid=830050,fd=3))             
LISTEN 0      4096         0.0.0.0:80         0.0.0.0:*    users:(("docker-proxy",pid=5241,fd=7))       
LISTEN 0      4096         0.0.0.0:4001       0.0.0.0:*    users:(("docker-proxy",pid=4947,fd=7))       
LISTEN 0      4096   127.0.0.53%lo:53         0.0.0.0:*    users:(("systemd-resolve",pid=692,fd=14))    
LISTEN 0      4096         0.0.0.0:3310       0.0.0.0:*    users:(("docker-proxy",pid=4487,fd=7))       
LISTEN 0      4096         0.0.0.0:3326       0.0.0.0:*    users:(("docker-proxy",pid=4769,fd=7))       
LISTEN 0      511        127.0.0.1:40881      0.0.0.0:*    users:(("node",pid=1346237,fd=19))           
LISTEN 0      4096         0.0.0.0:5433       0.0.0.0:*    users:(("docker-proxy",pid=4521,fd=7))       
LISTEN 0      4096         0.0.0.0:8080       0.0.0.0:*    users:(("docker-proxy",pid=4681,fd=7))       
LISTEN 0      4096         0.0.0.0:8000       0.0.0.0:*    users:(("docker-proxy",pid=4055,fd=7))       
LISTEN 0      10           0.0.0.0:7888       0.0.0.0:*    users:(("python",pid=4136060,fd=5))          
LISTEN 0      4096         0.0.0.0:7474       0.0.0.0:*    users:(("docker-proxy",pid=3350,fd=7))       
LISTEN 0      4096         0.0.0.0:6464       0.0.0.0:*    users:(("docker-proxy",pid=1551167,fd=7))    
LISTEN 0      4096         0.0.0.0:6370       0.0.0.0:*    users:(("docker-proxy",pid=4429,fd=7))       
LISTEN 0      4096         0.0.0.0:6379       0.0.0.0:*    users:(("docker-proxy",pid=4238,fd=7))       
LISTEN 0      4096            [::]:9443          [::]:*    users:(("docker-proxy",pid=4176,fd=7))       
LISTEN 0      4096            [::]:8282          [::]:*    users:(("docker-proxy",pid=5049,fd=7))       
LISTEN 0      4096            [::]:1530          [::]:*    users:(("docker-proxy",pid=5091,fd=7))       
LISTEN 0      4096            [::]:1200          [::]:*    users:(("docker-proxy",pid=3503,fd=7))       
LISTEN 0      4096            [::]:443           [::]:*    users:(("docker-proxy",pid=5287,fd=7))       
LISTEN 0      4096            [::]:80            [::]:*    users:(("docker-proxy",pid=5253,fd=7))       
LISTEN 0      4096            [::]:4001          [::]:*    users:(("docker-proxy",pid=4969,fd=7))       
LISTEN 0      511                *:4000             *:*    users:(("node",pid=4136718,fd=18))           
```

### 1.2 Ports Docker exposés
```
NAMES                         PORTS
prefecture_nginx              80/tcp, 443/tcp
prefecture_directus           8055/tcp
bantudelice_nginx             80/tcp, 443/tcp
bantudelice_backend           3001/tcp
nginx-proxy                   0.0.0.0:80->80/tcp, [::]:80->80/tcp, 0.0.0.0:443->443/tcp, [::]:443->443/tcp
bantudelice_postgres          0.0.0.0:1530->5432/tcp, [::]:1530->5432/tcp
bantudelice_redis             0.0.0.0:6370->6379/tcp, [::]:6370->6379/tcp
signalcity_api                3001/tcp
signalcity_postgres           5432/tcp
signalcity_redis              6379/tcp
signalcity_admin              80/tcp, 3000/tcp
signalcity_frontend           80/tcp, 3000/tcp
signalcity_cms                80/tcp, 3000/tcp
signalcity_monitoring         80/tcp, 3000/tcp
orientationpro-web-1          0.0.0.0:7474->80/tcp, [::]:7474->80/tcp
orientationpro-api-1          3000/tcp, 0.0.0.0:6464->6464/tcp, [::]:6464->6464/tcp
orientationpro-phpmyadmin-1   0.0.0.0:8282->80/tcp, [::]:8282->80/tcp
orientationpro-db-1           33060/tcp, 0.0.0.0:3310->3306/tcp, [::]:3310->3306/tcp
mosala-frontend               0.0.0.0:1200->80/tcp, [::]:1200->80/tcp
mosala-postgres               0.0.0.0:5433->5432/tcp, [::]:5433->5432/tcp
mosala-db                     33060/tcp, 0.0.0.0:3326->3306/tcp, [::]:3326->3306/tcp
prefecture_postgres           5432/tcp
prefecture_redis              6379/tcp
nginx-certbot                 80/tcp, 443/tcp
lvaclean-phpmyadmin           0.0.0.0:8080->80/tcp, [::]:8080->80/tcp
lvaclean-redis                0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp
lvaclean-db                   0.0.0.0:4001->3306/tcp, [::]:4001->3306/tcp
portainer                     0.0.0.0:8000->8000/tcp, [::]:8000->8000/tcp, 0.0.0.0:9443->9443/tcp, [::]:9443->9443/tcp, 9000/tcp
```

## 2. RÉSEAUX DOCKER

### 2.1 Liste des réseaux
```
NETWORK ID     NAME                          DRIVER    SCOPE
cb9cc216aa0f   bantudelice_network           bridge    local
92ccda4f1fbd   bridge                        bridge    local
e195aec482bc   host                          host      local
7c85af7e17e2   lvaclean-network              bridge    local
b84c519cd68f   nginx-proxy-network           bridge    local
9c1d372abd7f   none                          null      local
52920b293345   orientationpro_default        bridge    local
47ca80d64608   prefecture_isolated_network   bridge    local
175785c09aee   projetmosala_mosala-net       bridge    local
74b91ef3426f   proxy-net                     bridge    local
e855351284b0   signalcity_proxy              bridge    local
```

### 2.2 Détail proxy-net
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
        "EndpointID": "35197604bfe83d3fcd8c24df6d5000281107340dbbc1bd45cde4e5ca2b8780a4",
        "MacAddress": "fe:d4:0f:c5:87:dd",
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

## 3. CONFIGURATIONS NGINX EXISTANTES

### 3.1 Fichiers de configuration
```
-rwxr-xr-x 1 root root 4825 Dec 16 17:28 /opt/nginx-docker/conf.d/bantudelice.conf
-rw-r--r-- 1 root root 1731 Dec 21 04:58 /opt/nginx-docker/conf.d/cms.prefecturedjouelefini.cg.conf
-rw-r--r-- 1 root root  383 Dec 14 08:35 /opt/nginx-docker/conf.d/default.conf
-rw-r--r-- 1 root root 5715 Dec 18 09:51 /opt/nginx-docker/conf.d/dev.bantudelice.cg.conf
-rw-r--r-- 1 root root 1720 Dec 14 08:35 /opt/nginx-docker/conf.d/example-app.conf
-rw-r--r-- 1 root root 1448 Dec 15 16:26 /opt/nginx-docker/conf.d/lvaclean.conf
-rw-r--r-- 1 root root 2138 Dec 21 04:58 /opt/nginx-docker/conf.d/orientationpro.cg.conf
-rw-r--r-- 1 root root 1591 Dec 15 16:58 /opt/nginx-docker/conf.d/projetmosala.org.conf
```

### 3.2 Contenu des configurations

**bantudelice.conf:**
```
# Configuration Nginx pour TheDrop247 (Laravel)
# Remplace BantuDelice - Compatible avec nginx-proxy Docker
# Date: $(date +"%Y-%m-%d")

# PHP-FPM upstream - Socket Unix monté depuis l'hôte
upstream thedrop247_php {
    zone upstream_zone_thedrop247_php 64k;
    server unix:/var/run/php/php8.1-fpm.sock;
}

server {
    listen 80;
    server_name bantudelice.cg www.bantudelice.cg;

    location /.well-known/acme-challenge/ {
        root /var/www/certbot;
        allow all;
    }

    location / {
        return 301 https://$host$request_uri;
    }
}

server {
    listen 443 ssl;
    http2 on;
    server_name bantudelice.cg www.bantudelice.cg;

    # Certificats SSL Let's Encrypt
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL sécurisée (inline car ssl-params.conf non monté)
    ssl_protocols       TLSv1.2 TLSv1.3;
    ssl_ciphers         ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers on;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 10m;
    ssl_session_tickets off;
    
    # Headers de sécurité HTTPS
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains; preload" always;
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;

    # Root Laravel
    root /var/www/bantudelice242;
    index index.php index.html;
```

**cms.prefecturedjouelefini.cg.conf:**
```
# HTTP: Redirection vers HTTPS
server {
    listen 80;
    listen [::]:80;
    server_name cms.prefecturedjouelefini.cg;
    
    location / {
        return 301 https://$host$request_uri;
    }
}

# HTTPS: Application Djoué-Lefini (cms.prefecturedjouelefini.cg)
server {
    listen 443 ssl;
    http2 on;
    server_name cms.prefecturedjouelefini.cg;

    # Certificat SSL (à adapter selon le certificat disponible)
    ssl_certificate     /etc/nginx/certs/cms.prefecturedjouelefini.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/cms.prefecturedjouelefini.cg/privkey.pem;
    
    # Configuration SSL moderne et sécurisée
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;
    ssl_session_tickets off;
    
    # Protocoles SSL/TLS modernes
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;

    location / {
        # Route directe vers Directus CMS (plus de proxy vers nginx applicatif)
        proxy_pass http://prefecture_directus:8055;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 60s;
    }
}
```

**default.conf:**
```
# Configuration par défaut - Page d'accueil Nginx
server {
    listen 80 default_server;
    server_name _;

    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    # Health check endpoint
    location /health {
        access_log off;
        return 200 "healthy\n";
        add_header Content-Type text/plain;
    }
}
```

**dev.bantudelice.cg.conf:**
```
# Configuration Nginx pour TheDrop247 (Laravel)
# Remplace BantuDelice sur dev.bantudelice.cg
# Date: $(date)

# HTTP: Redirection vers HTTPS + ACME challenge
server {
    listen 80;
    listen [::]:80;
    server_name dev.bantudelice.cg api.dev.bantudelice.cg;

    # ACME challenge pour Let's Encrypt
    location /.well-known/acme-challenge/ {
        root /var/www/letsencrypt;
        try_files $uri =404;
    }

    # Redirection HTTPS pour tout le reste
    location / {
        return 301 https://$host$request_uri;
    }
}

# HTTPS: Application Laravel TheDrop247 (dev.bantudelice.cg)
server {
    listen 443 ssl http2;
    listen [::]:443 ssl http2;
    server_name dev.bantudelice.cg;

    # Certificat SSL
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL moderne et sécurisée
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;
    ssl_session_tickets off;
    
    # Protocoles SSL/TLS modernes
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;

    # OCSP Stapling
    # ssl_stapling on;
    # ssl_stapling_verify on;
    # ssl_trusted_certificate /etc/nginx/certs/bantudelice.cg/chain.pem;

    # Headers de sécurité
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header X-Frame-Options "SAMEORIGIN" always;
```

**example-app.conf:**
```
# Exemple de configuration reverse proxy pour une application
# Copiez ce fichier et modifiez-le pour chaque nouvelle application
# Nom du fichier: nom-app.conf

# server {
#     listen 80;
#     server_name votre-domaine.com;
# 
#     # Redirection HTTPS (décommentez après avoir configuré SSL)
#     # return 301 https://$server_name$request_uri;
# 
#     location / {
#         proxy_pass http://localhost:PORT_DE_L_APPLICATION;
#         proxy_http_version 1.1;
#         proxy_set_header Upgrade $http_upgrade;
#         proxy_set_header Connection 'upgrade';
#         proxy_set_header Host $host;
#         proxy_set_header X-Real-IP $remote_addr;
#         proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
#         proxy_set_header X-Forwarded-Proto $scheme;
#         proxy_cache_bypass $http_upgrade;
#     }
# }

# Configuration HTTPS (décommentez après avoir ajouté les certificats SSL)
# server {
#     listen 443 ssl http2;
#     server_name votre-domaine.com;
# 
#     ssl_certificate /etc/nginx/ssl/votre-domaine.com.crt;
#     ssl_certificate_key /etc/nginx/ssl/votre-domaine.com.key;
# 
#     ssl_protocols TLSv1.2 TLSv1.3;
#     ssl_ciphers HIGH:!aNULL:!MD5;
#     ssl_prefer_server_ciphers on;
# 
#     location / {
#         proxy_pass http://localhost:PORT_DE_L_APPLICATION;
#         proxy_http_version 1.1;
#         proxy_set_header Upgrade $http_upgrade;
#         proxy_set_header Connection 'upgrade';
#         proxy_set_header Host $host;
#         proxy_set_header X-Real-IP $remote_addr;
#         proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
#         proxy_set_header X-Forwarded-Proto $scheme;
#         proxy_cache_bypass $http_upgrade;
#     }
# }
```

**lvaclean.conf:**
```
# Reverse proxy pour lvaclean
server {
    listen 80;
    server_name lvaclean.cg www.lvaclean.cg;

    location /.well-known/acme-challenge/ { root /usr/share/nginx/html; }
    location / { return 301 https://$host$request_uri; }
}

server {
    listen 443 ssl;
    http2 on;
    server_name lvaclean.cg www.lvaclean.cg;

    ssl_certificate     /etc/nginx/certs/lvaclean.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/lvaclean.cg/privkey.pem;

    location / {
        proxy_pass http://host.docker.internal:2000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 30s;
    }

    location /api/ {
        proxy_pass http://host.docker.internal:4000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 30s;
    }
}
```

**orientationpro.cg.conf:**
```
# HTTP: Redirection vers HTTPS
server {
    listen 80;
    listen [::]:80;
    server_name orientationpro.cg;
    
    location / {
        return 301 https://$host$request_uri;
    }
}

# HTTPS: Application OrientationPro (orientationpro.cg)
server {
    listen 443 ssl;
    http2 on;
    server_name orientationpro.cg;

    # Certificat SSL (à adapter selon le certificat disponible)
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL moderne et sécurisée
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;
    ssl_session_tickets off;
    
    # Protocoles SSL/TLS modernes
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;

    location / {
        # Route directe vers le frontend React (plus de proxy vers port host)
        proxy_pass http://orientationpro-web-1:80;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 60s;
    }
    
    # API backend pour OrientationPro
    location /api/ {
```

**projetmosala.org.conf:**
```
# HTTP: Redirection vers HTTPS
server {
    listen 80;
    listen [::]:80;
    server_name projetmosala.org www.projetmosala.org;
    
    location / {
        return 301 https://$host$request_uri;
    }
}

# HTTPS: Application Mosala (projetmosala.org)
server {
    listen 443 ssl;
    http2 on;
    server_name projetmosala.org www.projetmosala.org;

    # Certificat SSL (à adapter selon le certificat disponible)
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL moderne et sécurisée
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;
    ssl_session_tickets off;
    
    # Protocoles SSL/TLS modernes
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;

    location / {
        proxy_pass http://host.docker.internal:1200;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
    }
}
```

## 4. DOCKER-COMPOSE FICHIERS

### 4.1 Localisation des docker-compose.yml
```
/srv/topcenter/topcenter-hub/docker-compose.yml
/srv/topcenter/mosala-job-hub/frontend/docker-compose.yml
/srv/topcenter/erptopcenter/docker-compose-django.yml
/srv/topcenter/erptopcenter/docker-compose.dev.yml
/srv/topcenter/erptopcenter/docker-compose-old-nodejs.yml
/srv/topcenter/erptopcenter/backups/nodejs-backend-20250806-213337/docker-compose.yml
/srv/topcenter/erptopcenter/docker-compose.prod.yml
/srv/topcenter/erptopcenter/docker-compose.yml
/srv/topcenter/signalcity/docker-compose.traefik.yml
/srv/topcenter/signalcity/docker-compose.dev.yml
/srv/topcenter/signalcity/backups/20250913_093749/docker-compose.prod.yml
/srv/topcenter/signalcity/docker-compose.prod.yml
/srv/topcenter/signalcity/docker-compose.yml
/srv/topcenter/djoue-lefini-web-hub/config/docker-compose.dev.yml
/srv/topcenter/djoue-lefini-web-hub/config/docker-compose.staging.yml
/srv/topcenter/djoue-lefini-web-hub/config/docker-compose.prod.yml
/srv/topcenter/djoue-lefini-web-hub/config/docker-compose.prod-full.yml
/srv/topcenter/djoue-lefini-web-hub/config/docker-compose.yml
/srv/topcenter/djoue-lefini-web-hub/docker-compose.yml
/srv/topcenter/bantudelice/backend-nestjs/docker-compose.prod.yml
```

### 4.2 Analyse des services par projet

**bantudelice:**
```
  postgres:
    ports:
    networks:
  redis:
    ports:
    networks:
  backend:
    networks:
  #   networks:
  nginx:
    networks:
networks:
  proxy-net:
```

**djoue-lefini-web-hub:**
```
  nginx:
    networks:
  directus:
    networks:
  postgres:
    networks:
  redis:
    networks:
networks:
  proxy-net:
```

**orientationpro:**
```
  web:
    networks:
  api:
    networks:
  db:
    ports:
  phpmyadmin:
    ports:
networks:
  proxy-net:
```

**signalcity:**
```
  app:
    ports:
    networks:
networks:
  app-network:
```

**nginx-docker:**
```
  nginx-proxy:
    ports:
    networks:
  certbot:
    networks:
networks:
  nginx-proxy-network:
  proxy-net:
```

## 5. DIAGNOSTIC SITES BLOQUÉS

### 5.1 BantuDelice (HTTP 500)

**Configuration Nginx:**
```
    server_name bantudelice.cg www.bantudelice.cg;

    location /.well-known/acme-challenge/ {
        root /var/www/certbot;
        allow all;
    }

    location / {
        return 301 https://$host$request_uri;
    }
}

server {
    listen 443 ssl;
    http2 on;
    server_name bantudelice.cg www.bantudelice.cg;

    # Certificats SSL Let's Encrypt
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL sécurisée (inline car ssl-params.conf non monté)
    ssl_protocols       TLSv1.2 TLSv1.3;
    ssl_ciphers         ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers on;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 10m;
    ssl_session_tickets off;
    
    # Headers de sécurité HTTPS
```

**Service backend:**
```
bantudelice_nginx	Up About an hour (healthy)	80/tcp, 443/tcp
bantudelice_backend	Up About an hour (healthy)	3001/tcp
bantudelice_postgres	Up 47 hours (healthy)	0.0.0.0:1530->5432/tcp, [::]:1530->5432/tcp
bantudelice_redis	Up 47 hours (healthy)	0.0.0.0:6370->6379/tcp, [::]:6370->6379/tcp
```

### 5.2 LVAClean (HTTP 500)

**Configuration Nginx:**
```
# Reverse proxy pour lvaclean
server {
    listen 80;
    server_name lvaclean.cg www.lvaclean.cg;

    location /.well-known/acme-challenge/ { root /usr/share/nginx/html; }
    location / { return 301 https://$host$request_uri; }
}

server {
    listen 443 ssl;
    http2 on;
    server_name lvaclean.cg www.lvaclean.cg;

    ssl_certificate     /etc/nginx/certs/lvaclean.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/lvaclean.cg/privkey.pem;

    location / {
        proxy_pass http://host.docker.internal:2000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 30s;
    }

    location /api/ {
        proxy_pass http://host.docker.internal:4000;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 30s;
    }
}
```

**Services LVAClean:**
```
lvaclean-phpmyadmin	Up 47 hours	0.0.0.0:8080->80/tcp, [::]:8080->80/tcp
lvaclean-redis	Up 47 hours (healthy)	0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp
lvaclean-db	Up 47 hours (healthy)	0.0.0.0:4001->3306/tcp, [::]:4001->3306/tcp
```

### 5.3 OrientationPro (DNS)

**Configuration Nginx:**
```
# HTTP: Redirection vers HTTPS
server {
    listen 80;
    listen [::]:80;
    server_name orientationpro.cg;
    
    location / {
        return 301 https://$host$request_uri;
    }
}

# HTTPS: Application OrientationPro (orientationpro.cg)
server {
    listen 443 ssl;
    http2 on;
    server_name orientationpro.cg;

    # Certificat SSL (à adapter selon le certificat disponible)
    ssl_certificate     /etc/nginx/certs/bantudelice.cg/fullchain.pem;
    ssl_certificate_key /etc/nginx/certs/bantudelice.cg/privkey.pem;
    
    # Configuration SSL moderne et sécurisée
    ssl_session_timeout 1d;
    ssl_session_cache shared:MozSSL:10m;
    ssl_session_tickets off;
    
    # Protocoles SSL/TLS modernes
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;

    location / {
        # Route directe vers le frontend React (plus de proxy vers port host)
        proxy_pass http://orientationpro-web-1:80;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 60s;
    }
    
    # API backend pour OrientationPro
    location /api/ {
        proxy_pass http://orientationpro-api-1:6464;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        proxy_connect_timeout 10s;
        proxy_send_timeout 30s;
        proxy_read_timeout 60s;
    }
}
```

**Services OrientationPro:**
```
orientationpro-web-1	Up 47 hours	0.0.0.0:7474->80/tcp, [::]:7474->80/tcp
orientationpro-api-1	Up 2 seconds	3000/tcp, 0.0.0.0:6464->6464/tcp, [::]:6464->6464/tcp
orientationpro-phpmyadmin-1	Up 47 hours	0.0.0.0:8282->80/tcp, [::]:8282->80/tcp
orientationpro-db-1	Up 47 hours	33060/tcp, 0.0.0.0:3310->3306/tcp, [::]:3310->3306/tcp
```

## 6. CONNECTIVITÉ RÉSEAU

### 6.1 Test depuis nginx-proxy vers backends

**Prefecture Directus:**
```
Connecting to prefecture_directus:8055 (172.25.0.4:8055)
writing to stdout
-                    100% |********************************|    15  0:00:00 ETA
```

**BantuDelice Backend:**
```
Connecting to bantudelice_backend:3001 (172.24.0.5:3001)
writing to stdout
-                    100% |********************************|   100  0:00:00 ETA

## 7. DIAGNOSTIC DÉTAILLÉ SITES BLOQUÉS

### 7.1 LVAClean - Ports réels détectés
```
Port 2000: next-server (processus hôte)
Port 4000: node (processus hôte)
Test depuis nginx-proxy: host.docker.internal:2000 → HTTP 500
Test depuis hôte: localhost:2000 →   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
```

### 7.2 BantuDelice - État PHP-FPM et permissions
```
Socket PHP-FPM: srw-rw-rw- www-data www-data
Permissions storage: drwxrwxr-x www-data www-data
Permissions bootstrap/cache: drwxrwxr-x www-data www-data
.env existe: Oui
```
