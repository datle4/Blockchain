# Blockchain – SpeedRunEthereum Challenges

Individual coursework for the Blockchain course: completing challenges 0–5 on [SpeedRunEthereum](https://speedrunethereum.com/).

Each challenge lives in its own folder, scaffolded with [Scaffold-ETH 2](https://scaffoldeth.io) (`npx create-eth@2.1.0 -e challenge-<name>`) using Hardhat. Contracts are deployed to the **Sepolia** testnet and verified on Etherscan; frontends are deployed to Vercel.

## Progress

All six challenges (0–5) are completed, submitted and accepted on SpeedRunEthereum.

| # | Challenge | Folder | Live app (Vercel) | Contract (Sepolia Etherscan) | Status |
|---|-----------|--------|-------------------|------------------------------|--------|
| 0 | Tokenization (NFT) | [`challenge-tokenization`](./challenge-tokenization) | [sre-tokenization-xi.vercel.app](https://sre-tokenization-xi.vercel.app) | [YourCollectible](https://sepolia.etherscan.io/address/0x79c4f8d5dc5bec3c6009ffbbb9a7f7079bf83a30) | ✅ Submitted |
| 1 | Crowdfunding | [`challenge-crowdfunding`](./challenge-crowdfunding) | [sre-crowdfunding-chi.vercel.app](https://sre-crowdfunding-chi.vercel.app) | [CrowdFund](https://sepolia.etherscan.io/address/0x4803466f82ae06667878a425f5f938e9fc01db91) | ✅ Submitted |
| 2 | Token Vendor | [`challenge-token-vendor`](./challenge-token-vendor) | [sre-token-vendor-six.vercel.app](https://sre-token-vendor-six.vercel.app) | [Vendor](https://sepolia.etherscan.io/address/0x27c6688cadb5d5d4c5a6c0fbf0c7c554931fd2d2) | ✅ Submitted |
| 3 | Dice Game | [`challenge-dice-game`](./challenge-dice-game) | [sre-dice-game-henna.vercel.app](https://sre-dice-game-henna.vercel.app) | [RiggedRoll](https://sepolia.etherscan.io/address/0xfe750b860d561ed378d2cbb1ec965c4aeda74889) | ✅ Submitted |
| 4 | Build a DEX | [`challenge-dex`](./challenge-dex) | [sre-dex-one.vercel.app](https://sre-dex-one.vercel.app) | [DEX](https://sepolia.etherscan.io/address/0x897c7d12a4252c8019d2192c5895d0d795b9991a) | ✅ Submitted |
| 5 | Oracles | [`challenge-oracles`](./challenge-oracles) | [sre-oracles-nu.vercel.app](https://sre-oracles-nu.vercel.app) | [OptimisticOracle](https://sepolia.etherscan.io/address/0xd42eb0b842867a0246a996aa3df72838a913ab8a) | ✅ Submitted |

## Running a challenge locally

Requirements: Node.js ≥ 22.13, Yarn, Git.

```sh
cd challenge-<name>
yarn install
yarn chain     # terminal 1: local Hardhat network
yarn deploy    # terminal 2: deploy the contracts
yarn start     # terminal 3: frontend at http://localhost:3000
yarn test      # run the challenge tests
```
