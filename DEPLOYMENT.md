# MOVE Contract Deployment Guide

This guide will help you deploy your `basic_coin` contract to the Aptos network.

## Prerequisites

1. **Aptos CLI** - Install the Aptos command-line tool
   ```bash
   curl -fsSL "https://aptos.dev/scripts/install_cli.py" | python3
   ```

2. **Create an Aptos Account**
   ```bash
   aptos init
   ```
   This will create a local account and save your credentials in `~/.aptos/config.yaml`

## Step 1: Compile the Contract

```bash
cd /home/olive_thinkpad/Downloads/MOVE_CONTRACT
aptos move compile --named-addresses "std=0x1,my_addr=default"
```

## Step 2: Deploy to Aptos Testnet

Replace `your_account_address` with your actual address from the Aptos account you created:

```bash
aptos move publish \
  --package-dir /home/olive_thinkpad/Downloads/MOVE_CONTRACT \
  --named-addresses my_addr=default \
  --network testnet
```

## Step 3: Verify Deployment

Once deployed, you can verify your contract on the Aptos Explorer:
- Testnet: https://explorer.aptoslabs.com/?network=testnet

Search for your account address to see your published modules.

## Example: Using the Contract

After deployment, you can call your contract functions:

```bash
# Publish balance for an account
aptos move run \
  --function-id default::basic_coin::publish_balance \
  --network testnet

# Mint tokens (only module owner can do this)
aptos move run \
  --function-id default::basic_coin::mint \
  --args address:0x2 u64:100 \
  --network testnet

# Transfer tokens
aptos move run \
  --function-id default::basic_coin::transfer \
  --args address:0x3 u64:50 \
  --network testnet
```

## Contract Functions

1. **publish_balance** - Create a balance resource for an account
2. **mint** - Mint new coins (only module owner)
3. **transfer** - Transfer coins between accounts
4. **balance_of** - Check balance of an account
