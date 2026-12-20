#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi
  echo $1
  echo $2

git clone "https://github.com/$1" < /dev/null

IFS='/' read -r directory_name docker_repo<<EOF
$1
EOF

docker build -t "$2" ./$docker_repo

docker tag "$2:latest" "$2"

docker push "$2"
