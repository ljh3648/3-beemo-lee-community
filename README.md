# 커뮤니티 웹 사이트
https://dev.idontwannabeyouanymore.com/

![demo](.github/assets/01-community.webp)

## 커뮤니티 서버 Local 환경 실행

### Docker 설치 
https://docs.docker.com/engine/install/

### .env 파일 작성
1. S3 버킷 생성
2. 루트 디렉토리에 .env 생성 후 작성 합니다.

### 도커 실행
```bash
$ docker compose -f docker-compose-local.yaml up
```

## 아키텍처 구성

### 전체 아키텍처
![img](.github/assets/arch.jpg)

### CI/CD


## Repository

### LB & Proxy - Nginx
https://github.com/ljh3648/3-beemo-lee-community-nginx\
(TSL 인증서 관리 봇)\
https://github.com/ljh3648/3-beemo-lee-community-cert

### FE - Web Server
https://github.com/ljh3648/3-beemo-lee-community-FE

### BE - REST API Server
https://github.com/ljh3648/3-beemo-lee-community-BE

### DB - MySQL DataBase
https://github.com/ljh3648/3-beemo-lee-community-mysql
