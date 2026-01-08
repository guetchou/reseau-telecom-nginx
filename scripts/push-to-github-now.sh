#!/bin/bash
# Script pour pousser toutes les applications vers GitHub
# À exécuter APRÈS redémarrage en mode normal

GITHUB_USER="gess-galoyi"  # Modifiez si votre username GitHub est différent
GITHUB_EMAIL="gess.galoyi@gmail.com"

# Couleurs
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "=========================================="
echo "🚀 PUSH VERS GITHUB - gess.galoyi@gmail.com"
echo "=========================================="
echo ""

# Configurer Git
echo "[1] Configuration Git..."
git config --global user.email "$GITHUB_EMAIL"
git config --global user.name "Gess Galoyi"
echo "${GREEN}✅ Git configuré${NC}"
echo ""

# Tester SSH
echo "[2] Test connexion SSH GitHub..."
ssh-keyscan github.com >> ~/.ssh/known_hosts 2>/dev/null || true
if ssh -T git@github.com -o StrictHostKeyChecking=no 2>&1 | grep -qE "successfully authenticated|Hi.*!|You've successfully"; then
    echo "${GREEN}✅ Connexion SSH GitHub OK${NC}"
    # Détecter le username
    detected_user=$(ssh -T git@github.com -o StrictHostKeyChecking=no 2>&1 | grep -oP "(?<=Hi )\w+(?=!)" || echo "$GITHUB_USER")
    if [ "$detected_user" != "$GITHUB_USER" ] && [ -n "$detected_user" ]; then
        echo "${YELLOW}⚠️  Username détecté: $detected_user (utilisé à la place)${NC}"
        GITHUB_USER="$detected_user"
    fi
else
    echo "${RED}❌ Problème de connexion SSH${NC}"
    echo "Vérifiez que votre clé SSH est ajoutée à GitHub:"
    echo "  https://github.com/settings/keys"
    exit 1
fi
echo ""

# Liste des projets à sauvegarder
PROJECTS=(
    "/opt/lvaclean:lvaclean"
    "/opt/bantudelice242:bantudelice"
    "/opt/chatwoot:chatwoot"
    "/opt/nginx-docker:nginx-docker"
    "/opt/reseau-telecom-nginx:reseau-telecom-nginx"
    "/srv/topcenter/djoue-lefini-web-hub:prefecture-djouelefini"
    "/srv/topcenter/orientationpro:orientationpro"
    "/srv/topcenter/projetmosala:projetmosala"
)

SUCCESS=0
FAILED=0
NEEDS_REPO=0

echo "[3] Traitement des projets..."
echo ""

for project_info in "${PROJECTS[@]}"; do
    IFS=':' read -r project_path repo_name <<< "$project_info"
    project_name=$(basename "$project_path")
    
    if [ ! -d "$project_path" ]; then
        echo "${RED}❌ $project_name: Non trouvé${NC}"
        ((FAILED++))
        continue
    fi
    
    cd "$project_path" || {
        echo "${RED}❌ $project_name: Impossible d'accéder${NC}"
        ((FAILED++))
        continue
    }
    
    echo "${BLUE}📦 $project_name → $repo_name${NC}"
    
    # Initialiser Git si nécessaire
    if [ ! -d ".git" ]; then
        echo "   ${YELLOW}→ Initialisation Git...${NC}"
        git init
        git branch -M main
        
        # Créer .gitignore
        if [ ! -f ".gitignore" ]; then
            cat > .gitignore << 'GITIGNORE'
.env
.env.*
*.env.backup*
node_modules/
vendor/
__pycache__/
*.log
*.pem
*.key
*.crt
*.cert
certs/
ssl/
.DS_Store
*.backup
*.bak
GITIGNORE
            echo "   ${GREEN}✓ .gitignore créé${NC}"
        fi
    fi
    
    # Configurer remote
    if git remote get-url origin &>/dev/null; then
        current=$(git remote get-url origin)
        if [[ "$current" != *"$GITHUB_USER/$repo_name"* ]]; then
            git remote set-url origin "git@github.com:$GITHUB_USER/$repo_name.git"
            echo "   ${YELLOW}→ Remote mis à jour${NC}"
        fi
    else
        git remote add origin "git@github.com:$GITHUB_USER/$repo_name.git"
        echo "   ${YELLOW}→ Remote ajouté${NC}"
    fi
    
    # Ajouter fichiers
    git add . 2>/dev/null
    
    # Commit si changements
    if ! git diff --staged --quiet 2>/dev/null || ! git diff --quiet 2>/dev/null; then
        git commit -m "Backup serveur - $(date '+%Y-%m-%d %H:%M:%S')" 2>&1 | grep -v "^$" || true
        echo "   ${GREEN}✓ Commit créé${NC}"
    fi
    
    # Push
    if git push -u origin main 2>&1 | tee /tmp/git-push-$repo_name.log; then
        if grep -q "Repository not found\|ERROR: Repository not found" /tmp/git-push-$repo_name.log; then
            echo "   ${YELLOW}⚠️  Repository GitHub non trouvé${NC}"
            echo "      → Créez-le: https://github.com/new (nom: $repo_name, PRIVÉ)"
            ((NEEDS_REPO++))
        elif grep -q "successfully\|To github.com\|Everything up-to-date"; then
            echo "   ${GREEN}✅ Poussé avec succès${NC}"
            ((SUCCESS++))
        else
            echo "   ${YELLOW}⚠️  Vérifiez les logs${NC}"
            ((FAILED++))
        fi
    else
        if grep -q "Repository not found" /tmp/git-push-$repo_name.log; then
            echo "   ${YELLOW}⚠️  Repository à créer sur GitHub${NC}"
            ((NEEDS_REPO++))
        else
            echo "   ${RED}❌ Erreur lors du push${NC}"
            ((FAILED++))
        fi
    fi
    
    echo ""
done

echo "=========================================="
echo "📊 RÉSUMÉ"
echo "=========================================="
echo "${GREEN}✅ Réussis: $SUCCESS${NC}"
echo "${YELLOW}⚠️  Repositories à créer: $NEEDS_REPO${NC}"
echo "${RED}❌ Échoués: $FAILED${NC}"
echo ""

if [ $NEEDS_REPO -gt 0 ]; then
    echo "${YELLOW}💡 Créez les repositories manquants:${NC}"
    echo "   https://github.com/new"
    echo ""
    echo "   Pour chaque repository:"
    echo "   1. Nom: (voir ci-dessus)"
    echo "   2. Visibilité: PRIVÉ (recommandé)"
    echo "   3. Ne pas initialiser avec README"
    echo ""
    echo "   Puis relancez ce script."
fi

echo "=========================================="
