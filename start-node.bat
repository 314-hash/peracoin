@echo off
echo Starting PeraCoin Node...
geth --datadir "%~dp0pera" --networkid 2025 ^
  --http --http.addr "127.0.0.1" --http.port 8545 ^
  --http.api "eth,net,web3,personal,miner,txpool,admin" ^
  console
pause
