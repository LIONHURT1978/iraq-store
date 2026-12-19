#!/bin/bash
cd "$(dirname "$0")"
export ADMIN_PASSWORD=${ADMIN_PASSWORD:-admin123}
node server.js
