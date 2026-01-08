# Instructions de Récupération Après Redémarrage

## 🚨 Situation Actuelle

Docker ne démarre pas correctement. Le processus `dockerd` est tué immédiatement au démarrage, ce qui indique un problème système nécessitant un redémarrage du serveur.

## 📋 Étapes de Récupération

### 1. Redémarrer le Serveur

```bash
sudo reboot
```

**OU** si vous avez accès à l'interface de gestion OVH/Cloud :
- Redémarrer via le panneau de contrôle

### 2. Après le Redémarrage

Une fois le serveur redémarré, connectez-vous en SSH et exécutez le script de récupération :

```bash
cd /opt/reseau-telecom-nginx
./scripts/recovery-after-reboot.sh
```

Ce script va :
- ✅ Vérifier que Docker fonctionne
- ✅ Créer le réseau `proxy-net` si nécessaire
- ✅ Redémarrer nginx-proxy
- ✅ Redémarrer tous les projets (LVAClean, BantuDelice, Chatwoot, Prefecture, OrientationPro)
- ✅ Vérifier l'accessibilité de tous les sites

### 3. Vérification Manuelle (Optionnel)

Si vous voulez vérifier manuellement chaque service :

#### Vérifier Docker
```bash
systemctl status docker
docker ps
```

#### Vérifier nginx-proxy
```bash
cd /opt/nginx-docker
docker-compose ps
docker-compose logs nginx-proxy
```

#### Vérifier LVAClean
```bash
cd /opt/lvaclean
docker-compose ps
docker-compose logs
```

#### Vérifier BantuDelice
```bash
cd /opt/bantudelice242
docker-compose ps
docker-compose logs
```

#### Vérifier Chatwoot
```bash
cd /opt/chatwoot
docker-compose ps
docker-compose logs
```

#### Vérifier Prefecture Djouelifini
```bash
cd /srv/topcenter/djoue-lefini-web-hub
docker-compose ps
docker-compose logs
```

#### Vérifier OrientationPro
```bash
cd /srv/topcenter/orientationpro
docker-compose ps
docker-compose logs
```

### 4. Vérifier les Sites Web

Testez l'accessibilité de chaque site :

```bash
# LVAClean
curl -I https://lvaclean.cg
curl -I https://www.lvaclean.cg

# BantuDelice
curl -I https://bantudelice.cg
curl -I https://www.bantudelice.cg

# Chatwoot
curl -I https://chatwoot.cg
curl -I https://www.chatwoot.cg

# Prefecture
curl -I https://prefecturedjouelefini.cg
curl -I https://www.prefecturedjouelefini.cg
curl -I https://cms.prefecturedjouelefini.cg

# OrientationPro
curl -I https://orientationpro.cg
```

## 🔍 En Cas de Problème

### Docker ne démarre toujours pas après redémarrage

1. Vérifier les logs :
```bash
journalctl -u docker.service -n 50 --no-pager
```

2. Vérifier containerd :
```bash
systemctl status containerd
```

3. Vérifier les modules kernel :
```bash
lsmod | grep overlay
modprobe overlay
```

### Un service ne démarre pas

1. Vérifier les logs du service :
```bash
cd /chemin/vers/projet
docker-compose logs
```

2. Vérifier les ports utilisés :
```bash
netstat -tulpn | grep PORT_NUMBER
```

3. Vérifier les ressources système :
```bash
free -h
df -h
```

## 📞 Support

Si le problème persiste après le redémarrage, vérifiez :
- Les logs système : `journalctl -xe`
- Les logs Docker : `journalctl -u docker.service`
- L'espace disque : `df -h`
- La mémoire : `free -h`

## ✅ Checklist Post-Redémarrage

- [ ] Docker est actif (`systemctl status docker`)
- [ ] Le réseau `proxy-net` existe (`docker network ls`)
- [ ] nginx-proxy est actif (`docker ps | grep nginx-proxy`)
- [ ] Tous les projets sont actifs (`docker ps`)
- [ ] Tous les sites répondent (test avec `curl`)

