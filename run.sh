#!/usr/bin/env bash
source ./config.sh

bench() {
  local name=$1
  local method=$2
  local path=$3
  local script=$4

  echo "==== $name ===="
  wrk -t$THREADS -c$CONNECTIONS -d$DURATION \
      -s ./endpoints/$script \
      $BASE_URL$path
  echo
}

bench "Health"          GET  /health                      health.lua
bench "Sign In"         POST /api/v1/iam/auth/sign-in     iam/auth/sign_in.lua
bench "Refresh Token"   GET /api/v1/iam/auth/renew-token  iam/auth/renew_token.lua
bench "Profile"         GET  /api/v1/iam/auth/profile     iam/auth/profile.lua
bench "Create User"     POST /api/v1/iam/users            iam/user/create_user.lua
bench "User List"       GET  /api/v1/iam/users            iam/user/pagination_user.lua
