# RAPPORT CORRECTIF - BantuDelice (Application Laravel)

**Date:** $(date)
**Domaine:** bantudelice.cg
**Problème:** HTTP/2 500 (Erreur application Laravel)
**Scope:** Application uniquement (Nginx/Proxy hors de cause)

---
Sun Dec 21 06:21:40 AM UTC 2025

## 1. INSPECTION LOGS LARAVEL

### 1.1 Derniers logs Laravel
```
#33 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(67): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#34 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle()
#35 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#36 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Pipeline\\Pipeline->then()
#37 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(777): Illuminate\\Routing\\Router->runRouteWithinStack()
#38 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(741): Illuminate\\Routing\\Router->runRoute()
#39 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(730): Illuminate\\Routing\\Router->dispatchToRoute()
#40 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): Illuminate\\Routing\\Router->dispatch()
#41 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(141): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}()
#42 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#43 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/ConvertEmptyStringsToNull.php(31): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#44 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\ConvertEmptyStringsToNull->handle()
#45 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#46 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(40): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#47 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle()
#48 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#49 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\ValidatePostSize->handle()
#50 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(99): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#51 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle()
#52 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(39): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#53 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Http\\Middleware\\TrustProxies->handle()
#54 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#55 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then()
#56 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter()
#57 /opt/bantudelice242/public/index.php(52): Illuminate\\Foundation\\Http\\Kernel->handle()
#58 {main}

[previous exception] [object] (PDOException(code: 2002): SQLSTATE[HY000] [2002] Connection refused at /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/Connector.php:65)
[stacktrace]
#0 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/Connector.php(65): PDO->__construct()
#1 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/Connector.php(83): Illuminate\\Database\\Connectors\\Connector->createPdoConnection()
#2 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/Connector.php(49): Illuminate\\Database\\Connectors\\Connector->tryAgainIfCausedByLostConnection()
#3 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/MySqlConnector.php(24): Illuminate\\Database\\Connectors\\Connector->createConnection()
#4 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connectors/ConnectionFactory.php(184): Illuminate\\Database\\Connectors\\MySqlConnector->connect()
#5 [internal function]: Illuminate\\Database\\Connectors\\ConnectionFactory->Illuminate\\Database\\Connectors\\{closure}()
#6 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(1292): call_user_func()
#7 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(1328): Illuminate\\Database\\Connection->getPdo()
#8 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(521): Illuminate\\Database\\Connection->getReadPdo()
#9 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(416): Illuminate\\Database\\Connection->getPdoForSelect()
#10 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(788): Illuminate\\Database\\Connection->Illuminate\\Database\\{closure}()
#11 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(951): Illuminate\\Database\\Connection->runQueryCallback()
#12 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(931): Illuminate\\Database\\Connection->tryAgainIfCausedByLostConnection()
#13 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(758): Illuminate\\Database\\Connection->handleQueryException()
#14 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Connection.php(424): Illuminate\\Database\\Connection->run()
#15 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(2752): Illuminate\\Database\\Connection->select()
#16 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(2740): Illuminate\\Database\\Query\\Builder->runSelect()
#17 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(3294): Illuminate\\Database\\Query\\Builder->Illuminate\\Database\\Query\\{closure}()
#18 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Query/Builder.php(2741): Illuminate\\Database\\Query\\Builder->onceWithColumns()
#19 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(735): Illuminate\\Database\\Query\\Builder->get()
#20 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Database/Eloquent/Builder.php(719): Illuminate\\Database\\Eloquent\\Builder->getModels()
#21 /opt/bantudelice242/app/Services/DataSyncService.php(83): Illuminate\\Database\\Eloquent\\Builder->get()
#22 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Cache/Repository.php(397): App\\Services\\DataSyncService::App\\Services\\{closure}()
#23 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Cache/CacheManager.php(429): Illuminate\\Cache\\Repository->remember()
#24 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Support/Facades/Facade.php(353): Illuminate\\Cache\\CacheManager->__call()
#25 /opt/bantudelice242/app/Services/DataSyncService.php(92): Illuminate\\Support\\Facades\\Facade::__callStatic()
#26 /opt/bantudelice242/app/Http/Controllers/IndexController.php(33): App\\Services\\DataSyncService::getActiveRestaurants()
#27 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Controller.php(54): App\\Http\\Controllers\\IndexController->home()
#28 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/ControllerDispatcher.php(43): Illuminate\\Routing\\Controller->callAction()
#29 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Route.php(260): Illuminate\\Routing\\ControllerDispatcher->dispatch()
#30 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Route.php(205): Illuminate\\Routing\\Route->runController()
#31 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(799): Illuminate\\Routing\\Route->run()
#32 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(141): Illuminate\\Routing\\Router->Illuminate\\Routing\\{closure}()
#33 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Middleware/SubstituteBindings.php(50): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#34 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Routing\\Middleware\\SubstituteBindings->handle()
#35 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/VerifyCsrfToken.php(78): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#36 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\VerifyCsrfToken->handle()
#37 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/View/Middleware/ShareErrorsFromSession.php(49): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#38 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\View\\Middleware\\ShareErrorsFromSession->handle()
#39 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(121): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#40 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Session/Middleware/StartSession.php(64): Illuminate\\Session\\Middleware\\StartSession->handleStatefulRequest()
#41 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Session\\Middleware\\StartSession->handle()
#42 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/AddQueuedCookiesToResponse.php(37): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#43 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Cookie\\Middleware\\AddQueuedCookiesToResponse->handle()
#44 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Cookie/Middleware/EncryptCookies.php(67): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#45 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Cookie\\Middleware\\EncryptCookies->handle()
#46 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#47 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(800): Illuminate\\Pipeline\\Pipeline->then()
#48 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(777): Illuminate\\Routing\\Router->runRouteWithinStack()
#49 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(741): Illuminate\\Routing\\Router->runRoute()
#50 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Routing/Router.php(730): Illuminate\\Routing\\Router->dispatchToRoute()
#51 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(200): Illuminate\\Routing\\Router->dispatch()
#52 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(141): Illuminate\\Foundation\\Http\\Kernel->Illuminate\\Foundation\\Http\\{closure}()
#53 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#54 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/ConvertEmptyStringsToNull.php(31): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#55 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\ConvertEmptyStringsToNull->handle()
#56 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TransformsRequest.php(21): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#57 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/TrimStrings.php(40): Illuminate\\Foundation\\Http\\Middleware\\TransformsRequest->handle()
#58 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\TrimStrings->handle()
#59 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/ValidatePostSize.php(27): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#60 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\ValidatePostSize->handle()
#61 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Middleware/PreventRequestsDuringMaintenance.php(99): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#62 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Foundation\\Http\\Middleware\\PreventRequestsDuringMaintenance->handle()
#63 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Http/Middleware/TrustProxies.php(39): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#64 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(180): Illuminate\\Http\\Middleware\\TrustProxies->handle()
#65 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Pipeline/Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()
#66 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(175): Illuminate\\Pipeline\\Pipeline->then()
#67 /opt/bantudelice242/vendor/laravel/framework/src/Illuminate/Foundation/Http/Kernel.php(144): Illuminate\\Foundation\\Http\\Kernel->sendRequestThroughRouter()
#68 /opt/bantudelice242/public/index.php(52): Illuminate\\Foundation\\Http\\Kernel->handle()
#69 {main}
"} 
```

## 2. VÉRIFICATION PERMISSIONS

### 2.1 Permissions storage/
```
total 28
drwxrwxr-x  5 www-data www-data 4096 Dec 15 16:36 .
drwxrwxrwx 16 root     root     4096 Dec 18 11:53 ..
drwxrwxr-x  4 www-data www-data 4096 Dec  1 15:02 app
drwxrwxr-x  6 www-data www-data 4096 Dec  1 15:02 framework
drwxrwxr-x  2 www-data www-data 4096 Dec 21 00:17 logs
-rwxrwxr-x  1 www-data www-data 3322 Dec  2 09:04 oauth-private.key
-rwxrwxr-x  1 www-data www-data  812 Dec  2 09:04 oauth-public.key
```

### 2.2 Permissions bootstrap/cache
```
total 40
drwxrwxr-x 2 www-data www-data  4096 Dec 18 11:42 .
drwxrwxrwx 3 root     root      4096 Dec  1 15:02 ..
-rwxrwxr-x 1 www-data www-data    14 Jun 22  2020 .gitignore
-rwxr-xr-x 1 root     root      1457 Dec 18 11:42 packages.php
-rwxr-xr-x 1 root     root     20489 Dec 18 11:42 services.php
```

## 3. VÉRIFICATION .env

### 3.1 Variables critiques (masquées)
```
APP_KEY=***
APP_DEBUG=***
DB_CONNECTION=***
DB_HOST=***
DB_PORT=***
DB_DATABASE=***
DB_USERNAME=***
DB_PASSWORD=***
CACHE_DRIVER=***
QUEUE_CONNECTION=***
```

## 4. VÉRIFICATION PHP-FPM / SOCKET

### 4.1 Socket PHP-FPM
```
srw-rw-rw- 1 www-data www-data 0 Dec 19 06:58 /run/php/php8.1-fpm.sock
```

### 4.2 Processus PHP-FPM
```
root         739  0.0  0.1 217888 25888 ?        Ss   Dec19   0:09 php-fpm: master process (/etc/php/8.1/fpm/php-fpm.conf)
www-data     831  0.0  0.1 223272 43796 ?        S    Dec19   0:51 php-fpm: pool www
www-data     832  0.0  0.1 223196 42200 ?        S    Dec19   0:52 php-fpm: pool www
www-data     833  0.0  0.1 223208 42252 ?        S    Dec19   0:52 php-fpm: pool www
root     1537861  0.0  0.0   9556  5792 ?        Ss   06:21   0:00 /usr/bin/bash -O extglob -c snap=$(command cat <&3) && builtin shopt -s extglob && builtin eval -- "$snap" && { builtin set +u 2>/dev/null || true; builtin export PWD="$(builtin pwd)"; builtin eval "$1" < /dev/null; }; COMMAND_EXIT_CODE=$?; dump_bash_state >&4; builtin exit $COMMAND_EXIT_CODE -- REPORT_FILE=$(ls -t /opt/reseau-telecom-nginx/CORRECTIF_BANTUDELICE_*.md | head -1) && echo "" >> "$REPORT_FILE" && echo "## 4. VÉRIFICATION PHP-FPM / SOCKET" >> "$REPORT_FILE" && echo "" >> "$REPORT_FILE" && echo "### 4.1 Socket PHP-FPM" >> "$REPORT_FILE" && echo "\`\`\`" >> "$REPORT_FILE" && ls -la /run/php/php8.1-fpm.sock 2>&1 >> "$REPORT_FILE" && echo "\`\`\`" >> "$REPORT_FILE" && echo "" >> "$REPORT_FILE" && echo "### 4.2 Processus PHP-FPM" >> "$REPORT_FILE" && echo "\`\`\`" >> "$REPORT_FILE" && ps aux | grep -E "php-fpm|php8.1" | head -5 >> "$REPORT_FILE" || echo "PHP-FPM non détecté dans les processus" >> "$REPORT_FILE" && echo "\`\`\`" >> "$REPORT_FILE" && echo "Section 4 complétée"
```

## 5. DIAGNOSTIC ET ACTIONS CORRECTIVES

### 5.1 Analyse des erreurs détectées

❌ **Erreur base de données détectée**
Action: Vérifier connexion DB, credentials .env

## 6. CONCLUSION

**Rapport généré:** Sun Dec 21 06:21:53 AM UTC 2025
**Fichier:** /opt/reseau-telecom-nginx/CORRECTIF_BANTUDELICE_20251221_062140.md

⚠️ **IMPORTANT:** Ce rapport concerne uniquement l'application Laravel.
Le reverse proxy nginx-proxy est hors de cause (routage OK).
