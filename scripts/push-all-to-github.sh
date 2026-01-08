#!/bin/bash
# Script pour pousser toutes les applications vers GitHub
# Usage: ./push-all-to-github.sh [--dry-run]

GITHUB_USER="gess-galoyi"  # Modifiez si différent
DRY_RUN=false

if [ "$1" == "--dry-run" ]; then
    DRY_RUN=true
    echo "🔍 MODE DRY-RUN (simulation)"
fi

# Couleurs
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "=========================================="
echo "🚀 PUSH VERS GITHUB"
echo "=========================================="
echo "Compte: gess.galoyi@gmail.com"
echo "User: $GITHUB_USER"
echo ""

# Configurer Git
git config --global user.email "gess.galoyi@gmail.com"
git config --global user.name "Gess Galoyi"

# Tester SSH
echo "[1] Test connexion SSH..."
if ssh -T git@github.com 2>&1 | grep -q "successfully authenticated\|Hi"; then
    echo "${GREEN}✅ Connexion SSH OK${NC}"
else
    echo "${RED}❌ Problème de connexion SSH${NC}"
    ssh -T git@github.com 2>&1 | head -3
    exit 1
fi
echo ""

# Liste des projets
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
SKIPPED=0

echo "[2] Traitement des projets..."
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
    
    echo "${BLUE}📦 $project_name${NC}"
    
    # Vérifier Git
    if [ ! -d ".git" ]; then
        echo "   ${YELLOW}⚠️  Pas de Git, initialisation...${NC}"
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
*.log
*.pem
*.key
*.crt
certs/
ssl/
.DS_Store
GITIGNORE
        fi
    fi
    
    # Vérifier remote
    if ! git remote get-url origin &>/dev/null; then
        echo "   ${YELLOW}⚠️  Pas de remote, ajout...${NC}"
        git remote add origin "git@github.com:$GITHUB_USER/$repo_name.git"
    else
        # Mettre à jour si nécessaire
        current=$(git remote get-url origin)
        if [[ "$current" != *"$GITHUB_USER/$repo_name"* ]]; then
            git remote set-url origin "git@github.com:$GITHUB_USER/$repo_name.git"
        fi
    fi
    
    # Ajouter les fichiers
    git add . 2>/dev/null
    
    # Vérifier s'il y a des changements
    if git diff --staged --quiet && git diff --quiet 2>/dev/null; then
        echo "   ${YELLOW}⚠️  Aucun changement${NC}"
        ((SKIPPED++))
    else
        # Commit
        if [ "$DRY_RUN" = false ]; then
            git commit -m "Backup serveur - $(date '+%Y-%m-%d %H:%M:%S')" 2>&1 | grep -v "^$" || true
        else
            echo "   ${BLUE}[DRY-RUN] Commit serait créé${NC}"
        fi
        
        # Push
        if [ "$DRY_RUN" = false ]; then
            if git push -u origin main 2>&1 | tee /tmp/git-push.log | grep -q "successfully\|To github.com"; then
                echo "   ${GREEN}✅ Poussé avec succès${NC}"
                ((SUCCESS++))
            else
                if grep -q "Repository not found" /tmp/git-push.log; then
                    echo "   ${YELLOW}⚠️  Repository GitHub non trouvé${NC}"
                    echo "      Créez-le: https://github.com/new (nom: $repo_name)"
                elif grep -q "Permission denied" /tmp/git-push.log; then
                    echo "   ${RED}❌ Permission refusée${NC}"
                else
                    echo "   ${RED}❌ Erreur lors du push${NC}"
                fi
                ((FAILED++))
            fi
        else
            echo "   ${BLUE}[DRY-RUN] Push serait effectué${NC}"
        fi
    fi
    
    echo ""
done

echo "=========================================="
echo "📊 RÉSUMÉ"
echo "=========================================="
echo "${GREEN}✅ Réussis: $SUCCESS${NC}"
echo "${YELLOW}⚠️  Ignorés: $SKIPPED${NC}"
echo "${RED}❌ Échoués: $FAILED${NC}"
echo ""

if [ $FAILED -gt 0 ]; then
    echo "${YELLOW}💡 Vérifiez que tous les repositories existent sur GitHub${NC}"
    echo "   https://github.com/$GITHUB_USER?tab=repositories"
fi
