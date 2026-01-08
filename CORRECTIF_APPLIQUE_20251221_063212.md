# CORRECTIF APPLIQUÉ - Sites Bloqués

**Date:** $(date)
**Méthode:** Corrections ciblées sans modifier l'existant

---
Sun Dec 21 06:32:12 AM UTC 2025

## CORRECTIONS APPLIQUÉES

### 1. LVAClean - Export authOptions

**Fichier:** /opt/lvaclean/lib/auth.ts

**Modification:**
```typescript
export const authOptions = authConfig;
```

**Raison:** NextAuth v4 avec Next.js 15 nécessite authOptions pour getServerSession

### 2. BantuDelice - Correction DB

**Fichier:** /opt/bantudelice242/.env

**Modifications:**
- DB_CONNECTION: mysql → pgsql
- DB_HOST: 172.21.0.2 → 172.24.0.4
- DB_PORT: 3306 → 5432

**Sauvegarde:** /opt/bantudelice242/.env.backup.*

**Raison:** Le container utilise PostgreSQL, pas MySQL

## TESTS POST-CORRECTION

### LVAClean
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0  7271    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
```

### BantuDelice
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
```

