# DIAGNOSTIC ET CORRECTIF - Sites Bloqués

**Date:** $(date)
**Méthode:** Exploration complète de l'architecture existante

---
Sun Dec 21 06:29:06 AM UTC 2025

## PROBLÈMES IDENTIFIÉS

### 1. BantuDelice (HTTP 500)
- **Cause:** Extension PDO MySQL manquante ou DB non accessible
- **Erreur:** 'could not find driver' (Connection: mysql)
- **Erreur:** 'Connection refused' (DB)
- **Routage Nginx:** ✅ OK (PHP-FPM socket accessible)

### 2. LVAClean (HTTP 500)
- **Cause:** Erreur code Next.js (authOptions manquant)
- **Port 2000:** ✅ Accessible (next-server répond)
- **Port 4000:** ✅ Accessible (API Node.js répond 404 normal)
- **Routage Nginx:** ✅ OK (host.docker.internal:2000 accessible)

### 3. OrientationPro (DNS)
- **Cause:** Domaine inexistant (NXDOMAIN)
- **Routage Nginx:** ✅ OK
- **Action:** Créer A record DNS

## CORRECTIONS À APPLIQUER

### Correction 1: LVAClean - Export authOptions manquant

**Problème:** /opt/lvaclean/app/api/notifications/route.ts importe authOptions mais /opt/lvaclean/lib/auth.ts n'exporte que authConfig

**Solution:** Ajouter export authOptions dans /opt/lvaclean/lib/auth.ts

### Correction 2: BantuDelice - Connexion DB

**Problème:** DB_HOST=172.21.0.2:3306 non accessible

**Solution:** Vérifier quel container DB correspond et corriger DB_HOST dans .env
