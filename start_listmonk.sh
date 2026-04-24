#!/bin/bash

# 1. Start PostgresApp if it's not running
echo "🐘 Starting PostgresApp..."
open -a /Applications/Postgres.app

# 2. Wait a few seconds for Postgres to be ready
sleep 3

# 3. Navigate to the script's directory
cd "$(dirname "$0")"

# 4. Start listmonk
echo "🚀 Launching listmonk dashboard at http://localhost:9000"
echo "Press Ctrl+C to stop it."
./listmonk
