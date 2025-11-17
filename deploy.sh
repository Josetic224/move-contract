#!/bin/bash

# MOVE Contract Deployment Script
# This script helps deploy the basic_coin contract to Aptos network

set -e

PROJECT_DIR="/home/olive_thinkpad/Downloads/MOVE_CONTRACT"

echo "=== MOVE Contract Deployment Script ==="
echo ""

# Check if aptos CLI is installed
if ! command -v aptos &> /dev/null; then
    echo "❌ Aptos CLI not found. Please install it first:"
    echo "   curl -fsSL 'https://aptos.dev/scripts/install_cli.py' | python3"
    exit 1
fi

echo "✓ Aptos CLI found"
echo ""

# Step 1: Compile
echo "📦 Compiling contract..."
cd "$PROJECT_DIR"
aptos move compile --named-addresses my_addr=default
echo "✓ Compilation successful"
echo ""

# Step 2: Ask which network to deploy to
echo "🌐 Select deployment network:"
echo "1) Testnet (recommended for testing)"
echo "2) Mainnet"
echo "3) Devnet"
read -p "Enter your choice (1-3): " network_choice

case $network_choice in
    1)
        NETWORK="testnet"
        ;;
    2)
        NETWORK="mainnet"
        ;;
    3)
        NETWORK="devnet"
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "🚀 Deploying to $NETWORK..."
aptos move publish \
  --package-dir "$PROJECT_DIR" \
  --named-addresses my_addr=default \
  --network "$NETWORK"

echo ""
echo "✓ Deployment successful!"
echo ""
echo "Next steps:"
echo "1. View your contract on the Aptos Explorer:"
if [ "$NETWORK" = "testnet" ]; then
    echo "   https://explorer.aptoslabs.com/?network=testnet"
elif [ "$NETWORK" = "mainnet" ]; then
    echo "   https://explorer.aptoslabs.com/?network=mainnet"
else
    echo "   https://explorer.aptoslabs.com/?network=devnet"
fi
echo ""
echo "2. To interact with your contract, use:"
echo "   aptos move run --function-id <your_address>::basic_coin::function_name --network $NETWORK"
