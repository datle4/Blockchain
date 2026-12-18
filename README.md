# Blockchain – SpeedRunEthereum Challenges

Bài tập cá nhân môn Blockchain: hoàn thành các challenge 0–5 trên [SpeedRunEthereum](https://speedrunethereum.com/).

Mỗi challenge nằm trong một thư mục riêng, được tạo bằng [Scaffold-ETH 2](https://scaffoldeth.io) (`npx create-eth@2.1.0 -e challenge-<tên>`), dùng Hardhat. Contract được deploy lên mạng thử nghiệm **Sepolia** và đã verify trên Etherscan; frontend được deploy lên Vercel.

## Tiến độ

| # | Challenge | Thư mục | Ứng dụng (Vercel) | Contract (Sepolia Etherscan) | Trạng thái |
|---|-----------|---------|-------------------|------------------------------|------------|
| 0 | Tokenization (NFT) | [`challenge-tokenization`](./challenge-tokenization) | [sre-tokenization-xi.vercel.app](https://sre-tokenization-xi.vercel.app) | [YourCollectible](https://sepolia.etherscan.io/address/0x79c4f8d5dc5bec3c6009ffbbb9a7f7079bf83a30) | ✅ Đã nộp |
| 1 | Crowdfunding | — | — | — | ⏳ |
| 2 | Token Vendor | — | — | — | ⏳ |
| 3 | Dice Game | — | — | — | ⏳ |
| 4 | Build a DEX | — | — | — | ⏳ |
| 5 | Oracles | — | — | — | ⏳ |

## Chạy một challenge ở máy local

Yêu cầu: Node.js ≥ 22.13, Yarn, Git.

```sh
cd challenge-<tên>
yarn install
yarn chain     # terminal 1: mạng Hardhat local
yarn deploy    # terminal 2: deploy contract
yarn start     # terminal 3: frontend tại http://localhost:3000
yarn test      # chạy test của challenge
```
