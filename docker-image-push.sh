#!/bin/sh
# 로컬에서 이미지 빌드

# 환경 변수 입력
set -a
source .env
set +a

# Docker Hub 로그아웃
echo "Docker Hub 인증 상태 재설정 및 로그인 시도."
docker logout 2>/dev/null

# Docker Hub 로그인 시도
if printf "%s" "${DOCKER_TOKEN}" | docker login -u "${DOCKER_USER_NAME}" --password-stdin; then
	echo "[OK] Docker Hub 로그인 성공."
else
	echo "[FAIL] Docker Hub 로그인 실패."
	exit 1
fi

# certbot 이미지 빌드
docker build -f ./app/certbot/Dockerfile \
	-t ${DOCKER_REG_ORG}/${CERTBOT_IMG_NAME}:${CERTBOT_IMG_TAG} \
	./app/certbot

docker build -f ./app/web-server/Dockerfile \
	-t ${DOCKER_REG_ORG}/${WS_IMG_NAME}:${WS_IMG_TAG:-latest} \
	./app/web-server

docker build -f ./app/web-app-server/Dockerfile \
	-t ${DOCKER_REG_ORG}/${API_SERVER_IMG_NAME}:${API_SERVER_IMG_TAG} \
	./app/web-app-server

docker push ${DOCKER_REG_ORG}/${CERTBOT_IMG_NAME}:${CERTBOT_IMG_TAG}
docker push ${DOCKER_REG_ORG}/${WS_IMG_NAME}:${WS_IMG_TAG}
docker push ${DOCKER_REG_ORG}/${API_SERVER_IMG_NAME}:${API_SERVER_IMG_TAG}


