#!/bin/bash
# Script de récupération après redémarrage du serveur
# Ce script doit être exécuté après le redémarrage pour restaurer tous les services

# Ne pas s'arrêter immédiatement en cas d'erreur pour permettre la gestion des erreurs
set +e

echo "=========================================="
echo "🔧 RÉCUPÉRATION APRÈS REDÉMARRAGE"
echo "=========================================="
echo ""

# Couleurs pour les messages
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Fonction pour afficher les messages
info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# 1. Vérifier Docker
info "Vérification de Docker..."
if systemctl is-active --quiet docker; then
    info "✅ Docker est actif"
    docker ps
else
    error "❌ Docker n'est pas actif, tentative de démarrage..."
    systemctl start docker || true
    sleep 5
    if systemctl is-active --quiet docker; then
        info "✅ Docker démarré avec succès"
    else
        error "❌ Impossible de démarrer Docker"
        echo ""
        warning "⚠️  Docker ne peut pas démarrer. Cela indique un problème système."
        warning "⚠️  Le serveur doit être redémarré pour résoudre ce problème."
        echo ""
        error "État de Docker:"
        systemctl status docker --no-pager | head -15
        echo ""
        error "Veuillez redémarrer le serveur avec: sudo reboot"
        error "Puis réexécutez ce script après le redémarrage."
        echo ""
        exit 1
    fi
fi

# 2. Vérifier le réseau proxy-net
info "Vérification du réseau Docker proxy-net..."
if docker network ls | grep -q "proxy-net"; then
    info "✅ Le réseau proxy-net existe"
else
    warning "⚠️  Le réseau proxy-net n'existe pas, création..."
    docker network create proxy-net
    info "✅ Réseau proxy-net créé"
fi

# 3. Redémarrer nginx-proxy
info "Redémarrage de nginx-proxy..."
cd /opt/nginx-docker
if docker-compose ps | grep -q "nginx-proxy"; then
    info "Nginx-proxy est déjà en cours d'exécution"
    docker-compose restart nginx-proxy
else
    info "Démarrage de nginx-proxy..."
    docker-compose up -d nginx-proxy
fi
sleep 3
if docker ps | grep -q "nginx-proxy"; then
    info "✅ Nginx-proxy est actif"
else
    error "❌ Nginx-proxy n'a pas démarré"
    docker-compose logs nginx-proxy | tail -20
fi

# 4. Redémarrer LVAClean
info "Redémarrage de LVAClean..."
cd /opt/lvaclean
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
    sleep 5
    if docker ps | grep -q "lvaclean"; then
        info "✅ LVAClean est actif"
    else
        error "❌ LVAClean n'a pas démarré"
        docker-compose logs | tail -20
    fi
else
    warning "⚠️  docker-compose.yml non trouvé pour LVAClean"
fi

# 5. Redémarrer BantuDelice
info "Redémarrage de BantuDelice..."
cd /opt/bantudelice242
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
    sleep 5
    if docker ps | grep -q "bantudelice"; then
        info "✅ BantuDelice est actif"
    else
        error "❌ BantuDelice n'a pas démarré"
        docker-compose logs | tail -20
    fi
else
    warning "⚠️  docker-compose.yml non trouvé pour BantuDelice"
fi

# 6. Redémarrer Chatwoot
info "Redémarrage de Chatwoot..."
cd /opt/chatwoot
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
    sleep 5
    if docker ps | grep -q "chatwoot"; then
        info "✅ Chatwoot est actif"
    else
        error "❌ Chatwoot n'a pas démarré"
        docker-compose logs | tail -20
    fi
else
    warning "⚠️  docker-compose.yml non trouvé pour Chatwoot"
fi

# 7. Redémarrer Prefecture Djouelifini
info "Redémarrage de Prefecture Djouelifini..."
cd /srv/topcenter/djoue-lefini-web-hub
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
    sleep 5
    if docker ps | grep -q "prefecture"; then
        info "✅ Prefecture Djouelifini est actif"
    else
        error "❌ Prefecture Djouelifini n'a pas démarré"
        docker-compose logs | tail -20
    fi
else
    warning "⚠️  docker-compose.yml non trouvé pour Prefecture"
fi

# 8. Redémarrer OrientationPro
info "Redémarrage de OrientationPro..."
cd /srv/topcenter/orientationpro
if [ -f "docker-compose.yml" ]; then
    docker-compose up -d
    sleep 5
    if docker ps | grep -q "orientationpro"; then
        info "✅ OrientationPro est actif"
    else
        error "❌ OrientationPro n'a pas démarré"
        docker-compose logs | tail -20
    fi
else
    warning "⚠️  docker-compose.yml non trouvé pour OrientationPro"
fi

# 9. Vérifier l'état de tous les conteneurs
info "État de tous les conteneurs Docker:"
echo ""
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo ""

# 10. Vérifier l'accessibilité des sites
info "Vérification de l'accessibilité des sites..."
echo ""

sites=(
    "https://lvaclean.cg"
    "https://www.lvaclean.cg"
    "https://bantudelice.cg"
    "https://www.bantudelice.cg"
    "https://chatwoot.cg"
    "https://www.chatwoot.cg"
    "https://prefecturedjouelefini.cg"
    "https://www.prefecturedjouelefini.cg"
    "https://cms.prefecturedjouelefini.cg"
    "https://orientationpro.cg"
)

for site in "${sites[@]}"; do
    if curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$site" | grep -q "200\|301\|302"; then
        info "✅ $site est accessible"
    else
        error "❌ $site n'est pas accessible"
    fi
done

echo ""
echo "=========================================="
info "Récupération terminée!"
echo "=========================================="
echo ""
info "Pour voir les logs d'un service:"
echo "  docker-compose -f /chemin/vers/docker-compose.yml logs -f"
echo ""
info "Pour vérifier l'état d'un service:"
echo "  docker-compose -f /chemin/vers/docker-compose.yml ps"
echo ""

