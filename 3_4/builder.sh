#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

if [ -z "$DOCKER_USER" ] || [ -z "$DOCKER_PWD" ]; then
  echo "Error: DOCKER_USER and DOCKER_PWD must be set."
  exit 1
fi

git clone "https://github.com/$1" < /dev/null

IFS='/' read -r directory_name docker_repo<<EOF
$1
EOF

docker build -t "$2" ./$docker_repo

docker tag "$2:latest" "$2"

docker login -u "$DOCKER_USER" --password "$DOCKER_PWD"

docker push "$2"
