# Community Web Platform

카카오테크 부트캠프 개인 프로젝트로, Docker 기반의 커뮤니티 웹 플랫폼입니다.
클라우드 네이티브 환경에서 실무 수준의 배포 프로세스를 구축하는 것과 기술 함양을 목표로 진행했습니다.

**배포 환경**: https://dev.idontwannabeyouanymore.com/

![demo](.github/assets/01-community.webp)

## 기술 스택

### Frontend (Web Server)
- Express.js
- Vanilla JavaScript

### Backend (Web Application Server)
- Spring Boot 3.5.6
- Java 21
- Spring Security (JWT)
- JPA / Hibernate

### Database
- MySQL 8.0.44

### Infrastructure
- Docker / Docker Compose
- Nginx (Reverse Proxy & Load Balancer)
- Certbot (SSL/TLS 자동 갱신)
- Let's Encrypt (와일드카드 인증서)

## 프로젝트 목표

이전 **창업 경험**에서 느꼈던 **배포 환경의 한계**를 개선하고자 다음 목표를 설정했습니다.

| 목표 | 핵심 내용 |
|------|-----------|
| **환경별 배포 분리** | Local / Develop / Staging / Production 4단계 환경 분리 |
| **Git 브랜치 전략** | Git Flow 적용 및 브랜치별 환경변수 관리 |
| **CI/CD 파이프라인** | GitHub Actions 기반 자동 빌드/배포 |
| **트래픽 대응** | 오토스케일링을 통한 트래픽 증가 대응 학습 |
| **마이크로서비스** | Docker 기반 서비스 분리 및 독립 배포 |

<details>
<summary><b>📝 상세 내용 보기</b></summary>

### 1. 환경별 배포 분리

이전에 **'과팅(미팅 중개 서비스)'**, **'QR주차안심번호'** 서비스를 운영하면서 가장 큰 문제는 환경 분리가 안 되어 있다는 점이었습니다. 프로덕션 서버에서 개발, 테스트, 운영을 모두 진행하다 보니 배포할 때마다 불안했고, 버그가 발생하면 실사용자에게 그대로 노출되는 위험한 구조였습니다.

이번 프로젝트에서는 **Local / Develop / Staging / Production** 4가지 환경을 분리하고자 하였습니다. 각 환경에서 충분히 검증한 후 다음 단계로 올리는 안정적인 배포 프로세스를 만들어가고 있습니다.

### 2. Git 브랜치 전략 적용

이전 프로젝트는 3명이서 함께 개발했는데, Git 개념이 부족해서 메신저로 코드 파일을 주고받는 식으로 작업했습니다. 나중에 Git을 제대로 써보려고 했지만 이미 코드가 뒤엉켜서 정리하기 힘들었고, 누가 어떤 부분을 수정했는지 추적도 어려웠습니다.

이번 개인 프로젝트에서는 **Git Flow 전략**을 적용해서 브랜치를 관리하고자 하였습니다.
- 각 브랜치(`main`, `staging`, `develop`)마다 환경변수를 분리해서 배포 환경과 1:1 매칭
- 조직 레포지토리에서 개인이 포크해서 작업 후 PR 올리는 방식으로 협업 구조 개선
- 브랜치별로 자동 배포 트리거 설정 (`develop` → Dev 서버, `staging` → Staging 서버, `main` → Production)
- Git Submodule로 각 서비스(Frontend, Backend, Nginx 등)를 독립적으로 관리하면서도 통합 배포 가능하게 구성

### 3. CI/CD 파이프라인 구축

이전에는 모든 배포를 수동으로 했습니다. 로컬에서 테스트할 때마다 DB에 테스트 데이터를 직접 넣어야 했고, 빌드가 끝나면 파일을 서버로 옮겨서 실행시키는 식이었습니다. 코드 수정 한 번 하고 배포하는 데 매번 많은 시간이 걸려서 많은 시간 낭비를 하게 되었습니다.

이번 프로젝트에서는 **GitHub Actions**를 활용해 자동화된 CI/CD 파이프라인을 구성했습니다:
- 브랜치에 푸시하면 자동으로 빌드 및 테스트 실행
- Docker 이미지로 빌드해서 Docker Hub에 자동 푸시
- 타겟 서버에서 새 이미지를 받아서 자동 재배포
- 브랜치별로 다른 서버에 배포 (`develop` → Dev 서버, `staging` → Staging 서버, `main` → Production)

덕분에 코드 푸시 후 5분 안에 배포가 완료되고, 수동 작업으로 인한 실수도 줄어들었습니다. 테스트 코드는 아직 기본적인 수준이라 더 보강할 예정입니다.

### 4. 트래픽 증가 대응 전략

과팅 서비스를 운영할 때 마케팅을 통해 사용자가 급격하게 증가하는 걸 경험했습니다. 처음엔 몇십 명 수준이었는데 순식간에 **800명**을 넘어섰고, 다행히 서버리스 환경(Firebase)이라 트래픽 자체는 문제가 되지 않았습니다. 당시엔 서비스가 잘 돌아가는 것만으로도 만족했지만, 당시에 만약 서버리스가 아니었다면 어땠을까 걱정이 됐습니다. 서버 증설은 어떻게 하고, 비용은 어느 정도 나올지, 트래픽 폭증에 어떻게 대응했을지 막막했을 것 같습니다.

이번 프로젝트에서는 인스턴스 기반 환경에서 **오토스케일링**을 적용해 트래픽 증가에 유연하게 대응하는 방법을 학습하고자 합니다. 목표 아키텍처에서 로드 밸런서와 오토스케일링 그룹을 구성해 트래픽에 따라 서버가 자동으로 늘었다 줄었다 하는 구조를 만들 계획입니다.

### 5. 마이크로서비스 아키텍처 구성

**언제든지 아키텍처를 바꿀 수 있는 유연한 구조**를 만들고 싶었습니다. Docker로 Frontend, Backend, Database, Nginx를 각각 독립적인 컨테이너로 분리해서 모듈화된 구조로 구성했습니다. 각 컴포넌트 간 느슨한 결합(Loose Coupling)을 유지하면서 필요한 부분만 교체하거나 확장할 수 있도록 고려하였습니다.

Git Submodule로 각 서비스의 코드도 독립적으로 관리하고 있어서, 하나의 서비스만 수정해도 다른 서비스에 영향을 주지 않습니다.

</details>

## 빠른 시작

### 사전 요구사항
- Docker & Docker Compose 설치 ([guide](https://docs.docker.com/engine/install/))
- S3 버킷 (이미지 업로드용)

### 로컬 환경 실행

1. **환경 변수 설정**

루트 디렉토리에 `.env` 파일을 생성하고 필요한 환경 변수를 작성합니다.

2. **Docker Compose 실행**

```bash
docker compose -f docker-compose-local.yaml up -d
```

3. **접속**
- nginx: http://localhost:80
- Frontend: http://localhost:3000
- Backend API: http://localhost:8080

### 프로덕션 배포

클라우드 환경 배포는 CI/CD 파이프라인을 통해 자동으로 진행됩니다. (아래 CI/CD 섹션 참고)

## 아키텍처

### 현재 아키텍처 (3-Tier)

![현재 아키텍처](.github/assets/arch.jpg)

**구성 요소**
- **Nginx**: HTTPS 리버스 프록시, 라우팅 (/api → Backend, / → Frontend)
- **Certbot**: Let's Encrypt 와일드카드 SSL/TSL 인증서 자동 갱신
- **Web Server**: Express.js 기반 정적 파일 서빙
- **API Server**: Spring Boot REST API
- **Database**: MySQL 8.0
- **Bucket**: AWS S3

### 목표 아키텍처

![목표 아키텍처](.github/assets/arch-goal.jpg)

## CI/CD

### 개요

멀티 레포지토리 구조를 모노레포로 통합하되, 각 서비스를 독립적으로 배포할 수 있도록 구성했습니다. Git Submodule을 활용해 서브 레포지토리를 관리하고, 4가지 환경(Local, Develop, Stage, Production)을 분리했습니다.

### 배포 플로우

1. 각 브랜치에 코드 푸시
2. GitHub Actions 워크플로우 트리거
3. 테스트 진행
4. Docker 이미지 빌드
5. Docker Hub에 푸시
6. EC2에서 이미지 pull 및 deploy
   
### 환경별 브랜치 전략

| 환경 | 브랜치 | 배포 트리거 |
|------|--------|-------------|
| Local | - | 수동 실행 |
| Develop | `develop` | Push 시 자동 배포 |
| Stage | `stage` | Push 시 자동 배포 |
| Production | `main` | Tag 푸시 시 배포 |

## 프로젝트 구조

```
3-beemo-lee-community/
├── app/
│   ├── nginx/              # Nginx 리버스 프록시
│   ├── certbot/            # SSL 인증서 자동 갱신
│   ├── web-server/         # Express Frontend
│   ├── web-app-server/     # Spring Boot Backend
│   └── database/           # MySQL 데이터베이스
├── docker-compose.yml      # 프로덕션 환경 설정
├── docker-compose-local.yml # 로컬 환경 설정
├── docker-launch.sh        # Docker 이미지 빌드 & 푸시 스크립트
└── .env                    # 환경 변수 설정
```

## 서브 레포지토리 (Git Submodule)

각 서비스는 독립적인 레포지토리로 관리되며, Git Submodule을 통해 통합됩니다.

| 서비스 | 레포지토리 |
|--------|-----------|
| Nginx (Reverse Proxy) | [3-beemo-lee-community-nginx](https://github.com/ljh3648/3-beemo-lee-community-nginx) |
| Certbot (SSL) | [3-beemo-lee-community-cert](https://github.com/ljh3648/3-beemo-lee-community-cert) |
| Frontend (Web Server) | [3-beemo-lee-community-FE](https://github.com/ljh3648/3-beemo-lee-community-FE) |
| Backend (API Server) | [3-beemo-lee-community-BE](https://github.com/ljh3648/3-beemo-lee-community-BE) |
| Database (MySQL) | [3-beemo-lee-community-mysql](https://github.com/ljh3648/3-beemo-lee-community-mysql) |
