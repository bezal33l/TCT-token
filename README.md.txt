# Test Coin Token (TCT)

ERC20 token with the following features:
- Capped supply
- Burnable
- Gasless approvals (ERC20Permit)
- Ownable

## Deployment

**Network**: Monad Testnet
**Contract Address**: 0xD15556889352c8c6490fbAd2af8E1970e655Cca2
**Block Explorer**: https://testnet.monadexplorer.com/

## Contract Details

- Token Name: Test Coin Token
- Symbol: TCT
- Initial Supply: 1000000
- Max Cap: 1000000

## Features

- **ERC20Capped**: Fixed maximum supply
- **ERC20Burnable**: Users can burn their tokens
- **ERC20Permit**: Gasless approvals via signatures (EIP-2612)
- **Ownable**: Contract has an owner for potential future governance

## Technology Stack

- Solidity ^0.8.20
- OpenZeppelin Contracts
- Deployed on Monad Testnet
```

Create a `.gitignore`:
```
node_modules/
.env
*.swp
*.swo
.DS_Store