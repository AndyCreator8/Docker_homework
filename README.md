## Шаблон для третьего ДЗ по ИПР

Условие дз доступно по [ссылке](https://github.com/Nikfilk2030/missing_semester_hse_cs/blob/main/2026/amcs/year_1/hw_3/README.md)

## Отчет по заданиям
***Задание на 4 балла:***

__docker run -d --name counter -p 8080:8000 docker_app__

__curl -fsS http://127.0.0.1:8080/__

{"greeting": "Hello, Docker!", "count": 0, "hostname": "e4daae5dc47b", "storage": "sqlite"}%   

__curl -fsS -X POST http://127.0.0.1:8080/increment__

{"greeting": "Hello, Docker!", "count": 1, "hostname": "e4daae5dc47b", "storage": "sqlite"}%       

__curl -fsS -X POST http://127.0.0.1:8080/increment__

{"greeting": "Hello, Docker!", "count": 2, "hostname": "e4daae5dc47b", "storage": "sqlite"}%             

__docker logs counter__

2026-11-22 18:22:41,896 listening port=8000 storage=sqlite
2026-11-22 18:22:46,866 http 192.168.65.1 "GET / HTTP/1.1" 200 -
2026-11-22 18:23:06,307 http 192.168.65.1 "POST /increment HTTP/1.1" 200 -
2026-11-22 18:23:08,023 http 192.168.65.1 "POST /increment HTTP/1.1" 200 -


***Задание на 6 и 8 баллов:***

__docker compose up -d --build__
[+] up 10/10
 ✔ Image redis:7.4-alpine Pulled                                                                                                         5.3s
[+] Building 0.8s (2/3)                                                                                                                      
[+] Building 0.9s (2/4)                                                                                                                      
[+] Building 1.6s (14/14) FINISHED                                                                                                           
 => [internal] load local bake definitions                                                                                              0.0s
 => => reading from stdin 486B                                                                                                          0.0s
 => [internal] load build definition from Dockerfile                                                                                    0.0s
 => => transferring dockerfile: 415B                                                                                                    0.0s
 => [internal] load metadata for docker.io/library/python:latest                                                                        1.2s
 => [auth] library/python:pull token for registry-1.docker.io                                                                           0.0s
 => [internal] load .dockerignore                                                                                                       0.0s
 => => transferring context: 78B                                                                                                        0.0s
 => [1/6] FROM docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => => resolve docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => [internal] load build context                                                                                                       0.0s
 => => transferring context: 160B                                                                                                       0.0s
 => CACHED [2/6] WORKDIR /app                                                                                                           0.0s
 => CACHED [3/6] RUN useradd --uid 10001 --create-home --shell /usr/sbin/nologin appuser && mkdir -p /data && chown -R appuser:appuser  0.0s
 => CACHED [4/6] COPY app/requirements.txt ./                                                                                           0.0s
 => CACHED [5/6] RUN pip install --no-cache-dir -r requirements.txt                                                                     0.0s
 => CACHED [6/6] COPY --chown=appuser:appuser app/ ./                                                                                   0.0s
 => exporting to image                                                                                                                  0.0s
 => => exporting layers                                                                                                                 0.0s
 => => exporting manifest sha256:94d4bb73487173b3f76aef5e64999205a89a222a24bea74c2e1a2c329d3062fb                                       0.0s
 => => exporting config sha256:781c31ea397dacf58ebf455613916745d8bd88e97349ef6b03d64be39781df3c                                         0.0s
 => => exporting attestation manifest sha256:1bfe26d7e8712da228b4a6b0b621f227780be25c048b4f04d7a5cd1b79fab5d7                           0.0s
 => => exporting manifest list sha256:cf473e98549f80f5ceff9d361bb4b6669e10cc6ef20a42a36961d1fef79934dd                                  0.0s
 => => naming to docker.io/library/docker-hw-app:latest                                                                                 0.0s
 => => unpacking to docker.io/library/docker-hw-app:latest                                                                              0.0s
 => resolving provenance for metadata file                                                                                              0.0s
[+] up 15/15
 ✔ Image redis:7.4-alpine      Pulled                                                                                                    5.3s
 ✔ Image docker-hw-app         Built                                                                                                     1.7s
 ✔ Network docker-hw_default   Created                                                                                                   0.0s
 ✔ Volume docker-hw_redis_data Created                                                                                                   0.0s
 ✔ Container docker-hw-redis-1 Healthy                                                                                                   5.8s
 ✔ Container docker-hw-app-1   Started
 

 __curl -fsS -X POST http://127.0.0.1:8080/increment__
 
{"greeting": "hello from docker compose", "count": 1, "hostname": "bd45e7fe63f0", "storage": "redis"}%      

__curl -fsS -X POST http://127.0.0.1:8080/increment__

{"greeting": "hello from docker compose", "count": 2, "hostname": "bd45e7fe63f0", "storage": "redis"}%        

__docker compose down__
[+] down 2/2
[+] down 3/3
 ✔ Container docker-hw-redis-1 Removed                                                                                                   0.1s
 ✔ Network docker-hw_default   Removed 

__docker compose up -d__
[+] up 2/2
 ✔ Container docker-hw-redis-1 Healthy                                                                                                   5.6s
 ✔ Container docker-hw-app-1   Started 
 
 __curl -fsS http://127.0.0.1:8080/__
 
{"greeting": "hello from docker compose", "count": 2, "hostname": "e7ac39870347", "storage": "redis"}%

__docker compose stop redis__
[+] stop 1/1
 ✔ Container docker-hw-redis-1 Stopped
 
 __curl -i http://127.0.0.1:8080__
 
HTTP/1.0 503 Service Unavailable
Server: BaseHTTP Python/3.15.2
Date: Sun, 22 Nov 2026 18:43:15 GMT
Content-Type: application/json; charset=utf-8
Content-Length: 32
Cache-Control: no-store

{"error": "storage_unavailable"}

__docker compose start redis__
[+] start 1/1
 ✔ Container docker-hw-redis-1 Started
 
 __url -fsS http://127.0.0.1:8080__
 
{"greeting": "hello from docker compose", "count": 2, "hostname": "e7ac39870347", "storage": "redis"}%


***Задание на 10 баллов:***

__chmod +x scripts/check.sh__

__./scripts/check.sh__
1. Запуск проекта
[+] Building 1.7s (14/14) FINISHED                                                                                                           
 => [internal] load local bake definitions                                                                                              0.0s
 => => reading from stdin 494B                                                                                                          0.0s
 => [internal] load build definition from Dockerfile                                                                                    0.0s
 => => transferring dockerfile: 415B                                                                                                    0.0s
 => [internal] load metadata for docker.io/library/python:latest                                                                        1.2s
 => [auth] library/python:pull token for registry-1.docker.io                                                                           0.0s
 => [internal] load .dockerignore                                                                                                       0.0s
 => => transferring context: 78B                                                                                                        0.0s
 => [1/6] FROM docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => => resolve docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => [internal] load build context                                                                                                       0.0s
 => => transferring context: 160B                                                                                                       0.0s
 => CACHED [2/6] WORKDIR /app                                                                                                           0.0s
 => CACHED [3/6] RUN useradd --uid 10001 --create-home --shell /usr/sbin/nologin appuser && mkdir -p /data && chown -R appuser:appuser  0.0s
 => CACHED [4/6] COPY app/requirements.txt ./                                                                                           0.0s
 => CACHED [5/6] RUN pip install --no-cache-dir -r requirements.txt                                                                     0.0s
 => CACHED [6/6] COPY --chown=appuser:appuser app/ ./                                                                                   0.0s
 => exporting to image                                                                                                                  0.1s
 => => exporting layers                                                                                                                 0.0s
 => => exporting manifest sha256:adf6366829e636ae5d093a3f8aa9be791f698e39ebbd3e956c2a6c42f564d254                                       0.0s
 => => exporting config sha256:9035e8a57c03bd44137ef933e96532ec6587d64c8a45716610ee6a0351058030                                         0.0s
 => => exporting attestation manifest sha256:56602bbfa71d5f0db4c344ab787dba2a98a4c1489ecb691c6bd675abeb3fb8a3                           0.0s
 => => exporting manifest list sha256:41dea2386af73749ffd66d843984b8f454cfa164e5d5f20f16c31405c338374f                                  0.0s
 => => naming to docker.io/library/test_hw_90396-app:latest                                                                             0.0s
 => => unpacking to docker.io/library/test_hw_90396-app:latest                                                                          0.0s
 => resolving provenance for metadata file                                                                                              0.0s
[+] up 5/5
 ✔ Image test_hw_90396-app         Built                                                                                                 3.8s
 ✔ Network test_hw_90396_default   Created                                                                                               0.0s
 ✔ Volume test_hw_90396_redis_data Created                                                                                               0.0s
 ✔ Container test_hw_90396-redis-1 Healthy                                                                                               5.7s
 ✔ Container test_hw_90396-app-1   Started                                                                                               5.8s
2. Проверка начального счётчика и инкремента
3. Пересоздание контейнера app
[+] up 1/1
 ✔ Container test_hw_90396-app-1 Started                                                                                                 3.3s
4. Остановка Redis
[+] stop 1/1
 ✔ Container test_hw_90396-redis-1 Stopped                                                                                               0.2s
5. Запуск Redis обратно
[+] start 1/1
 ✔ Container test_hw_90396-redis-1 Started                                                                                               0.1s
6. Резервная копия Redis
[+] stop 2/2
 ✔ Container test_hw_90396-redis-1 Stopped                                                                                               0.1s
 ✔ Container test_hw_90396-app-1   Stopped                                                                                               3.1s
Unable to find image 'alpine:latest' locally
latest: Pulling from library/alpine
b90627b8f429: Already exists 
a1c67c46f05a: Download complete 
417332e4182f: Download complete 
Digest: sha256:f59abe656b692d901e184be3445e084786602108599d2a51d229c0f5a48c71bf
Status: Downloaded newer image for alpine:latest
7. Удаление проекта
[+] down 4/4
 ✔ Container test_hw_90396-redis-1 Removed                                                                                               0.0s
 ✔ Container test_hw_90396-app-1   Removed                                                                                               0.0s
 ✔ Network test_hw_90396_default   Removed                                                                                               0.1s
 ✔ Volume test_hw_90396_redis_data Removed                                                                                               0.0s
Всё прошло успешно

__./scripts/check.sh__
1. Запуск проекта
[+] Building 0.7s (13/13) FINISHED                                                                                                           
 => [internal] load local bake definitions                                                                                              0.0s
 => => reading from stdin 494B                                                                                                          0.0s
 => [internal] load build definition from Dockerfile                                                                                    0.0s
 => => transferring dockerfile: 415B                                                                                                    0.0s
 => [internal] load metadata for docker.io/library/python:latest                                                                        0.3s
 => [internal] load .dockerignore                                                                                                       0.0s
 => => transferring context: 78B                                                                                                        0.0s
 => [1/6] FROM docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => => resolve docker.io/library/python:latest@sha256:46837ed3105db0029b6d656816185c6258e3b39690532fb782428e0a5fd76182                  0.0s
 => [internal] load build context                                                                                                       0.0s
 => => transferring context: 160B                                                                                                       0.0s
 => CACHED [2/6] WORKDIR /app                                                                                                           0.0s
 => CACHED [3/6] RUN useradd --uid 10001 --create-home --shell /usr/sbin/nologin appuser && mkdir -p /data && chown -R appuser:appuser  0.0s
 => CACHED [4/6] COPY app/requirements.txt ./                                                                                           0.0s
 => CACHED [5/6] RUN pip install --no-cache-dir -r requirements.txt                                                                     0.0s
 => CACHED [6/6] COPY --chown=appuser:appuser app/ ./                                                                                   0.0s
 => exporting to image                                                                                                                  0.0s
 => => exporting layers                                                                                                                 0.0s
 => => exporting manifest sha256:0678111f93835047c794d95b8df57b2bd02c4ef330db1a32ce9fa8ccdb420408                                       0.0s
 => => exporting config sha256:da17e2ca43ad78d9d2825e3de6fb28742d0a3bb7047734b47c65035c2268aca0                                         0.0s
 => => exporting attestation manifest sha256:5161367f401a89103490f1a024bd3bc66644f1d9c36b9552a114153f4a073344                           0.0s
 => => exporting manifest list sha256:329cb63d78be00029e8529e97a3221e4134c3c8bbdb9624f2e50c7939dd84a0e                                  0.0s
 => => naming to docker.io/library/test_hw_90574-app:latest                                                                             0.0s
 => => unpacking to docker.io/library/test_hw_90574-app:latest                                                                          0.0s
 => resolving provenance for metadata file                                                                                              0.0s
[+] up 5/5
 ✔ Image test_hw_90574-app         Built                                                                                                 0.8s
 ✔ Network test_hw_90574_default   Created                                                                                               0.0s
 ✔ Volume test_hw_90574_redis_data Created                                                                                               0.0s
 ✔ Container test_hw_90574-redis-1 Healthy                                                                                               5.7s
 ✔ Container test_hw_90574-app-1   Started                                                                                               5.8s
2. Проверка начального счётчика и инкремента
3. Пересоздание контейнера app
[+] up 1/1
 ✔ Container test_hw_90574-app-1 Started                                                                                                 3.3s
4. Остановка Redis
[+] stop 1/1
 ✔ Container test_hw_90574-redis-1 Stopped                                                                                               0.1s
5. Запуск Redis обратно
[+] start 1/1
 ✔ Container test_hw_90574-redis-1 Started                                                                                               0.1s
6. Резервная копия Redis
[+] stop 2/2
 ✔ Container test_hw_90574-redis-1 Stopped                                                                                               0.1s
 ✔ Container test_hw_90574-app-1   Stopped                                                                                               3.1s
7. Удаление проекта
[+] down 4/4
 ✔ Container test_hw_90574-app-1   Removed                                                                                               0.0s
 ✔ Container test_hw_90574-redis-1 Removed                                                                                               0.0s
 ✔ Network test_hw_90574_default   Removed                                                                                               0.1s
 ✔ Volume test_hw_90574_redis_data Removed                                                                                               0.0s
Всё прошло успешно


