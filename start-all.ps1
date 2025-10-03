# start-all.ps1
# Launch deployer, validator1, and validator2 nodes in separate PowerShell windows

# Change these paths if needed
$GENESIS = ".\genesis.json"
$DEPLOYER_DIR = ".\pera-deployer"
$VALIDATOR1_DIR = ".\pera-validator1"
$VALIDATOR2_DIR = ".\pera-validator2"

$DEPLOYER_ADDR = "0x42aacb3255d6962a81d93f6b8a50d6bdaf80afa8"
$VALIDATOR1_ADDR = "0xf6735e868ce8eabda2e2c5c1409b278822f91644"
$VALIDATOR2_ADDR = "0xfbc67be453f6dd3c25d47cf3ee2c95720928d3c3"

# Ports for each node (must be unique)
$DEPLOYER_PORT = 30303
$VALIDATOR1_PORT = 30304
$VALIDATOR2_PORT = 30305

$DEPLOYER_RPC = 8547
$VALIDATOR1_RPC = 8548
$VALIDATOR2_RPC = 8549

# Start deployer
Start-Process powershell -ArgumentList @"
geth --datadir $DEPLOYER_DIR `
  --networkid 202509 `
  --port $DEPLOYER_PORT `
  --http --http.addr 127.0.0.1 --http.port $DEPLOYER_RPC `
  --http.api "eth,net,web3,personal,clique,miner" `
  --unlock $DEPLOYER_ADDR --password .\password-deployer.txt `
  --mine --allow-insecure-unlock console
"@

# Start validator1
Start-Process powershell -ArgumentList @"
geth --datadir $VALIDATOR1_DIR `
  --networkid 202509 `
  --port $VALIDATOR1_PORT `
  --http --http.addr 127.0.0.1 --http.port $VALIDATOR1_RPC `
  --http.api "eth,net,web3,personal,clique,miner" `
  --unlock $VALIDATOR1_ADDR --password .\password-validator1.txt `
  --mine --allow-insecure-unlock console
"@

# Start validator2
Start-Process powershell -ArgumentList @"
geth --datadir $VALIDATOR2_DIR `
  --networkid 202509 `
  --port $VALIDATOR2_PORT `
  --http --http.addr 127.0.0.1 --http.port $VALIDATOR2_RPC `
  --http.api "eth,net,web3,personal,clique,miner" `
  --unlock $VALIDATOR2_ADDR --password .\password-validator2.txt `
  --mine --allow-insecure-unlock console
"@
