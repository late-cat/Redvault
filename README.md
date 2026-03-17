# 🛡️ RedVault – Decentralized Book Ownership & History Tracker

<p align="center">
  <img src="assets/logo.png" alt="RedVault Logo" width="400">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Solidity-%5E0.8.20-red" alt="Solidity Version">
  <img src="https://img.shields.io/badge/Ethereum-Mainnet%20%7C%20Sepolia-blue" alt="Network Support">
  <img src="https://img.shields.io/badge/License-MIT-green" alt="License">
</p>

---

## 📖 Overview

**RedVault** is a professional, decentralized smart contract platform designed to track the lifecycle of books—whether digital or physical. Built on the Ethereum blockchain, it ensures a transparent, immutable record of ownership and borrowing history.

RedVault provides a robust solution for libraries, private collections, and book clubs to manage their catalogs with zero reliance on centralized servers.

---

## ✨ Key Features

- **Decentralized Registry**: Register books on-chain with unique IDs, titles, and authors.
- **ownership Tracking**: Crystal clear record of who owns which book at any given time.
- **Secure Borrowing**: Logic-gate protected borrowing system preventing double-borrowing.
- **Immutable History**: Track every hand the book has passed through since registration.
- **Availability Status**: Real-time on-chain status for every item in the vault.
- **NatSpec Documented**: Fully commented source code following Ethereum's best practices.

---

## 🛠️ Tech Stack

- **Smart Contract Language**: Solidity ^0.8.20
- **Development Environment**: Hardhat / Remix IDE
- **Blockchain**: Ethereum (EVM Compatible)
- **Documentation**: NatSpec Standard

---

## 🧠 Smart Contract Architecture

The `RedVault.sol` contract is designed for gas efficiency and security.

### Core Functions

| Function | Access | Description |
| :------- | :----- | :---------- |
| `registerBook` | Public | Registers a new book into the decentralized vault. |
| `borrowBook` | Public | Borrows an available book, assigning it to the caller. |
| `returnBook` | Borrower | Returns a borrowed book, making it available for others. |
| `getBookCount` | View | Returns the total number of books ever registered. |
| `bookExists` | View | Efficiently checks if a specific book ID is already in use. |

---

## 🚀 Getting Started

### Prerequisites

- [Node.js](https://nodejs.org/) (for local development)
- [MetaMask](https://metamask.io/) extension
- [Remix IDE](https://remix.ethereum.org/) (recommended for quick deployment)

### Deployment (Remix IDE)

1. Navigate to [Remix IDE](https://remix.ethereum.org/).
2. Create a new file: `contracts/RedVault.sol`.
3. Paste the contract code from this repository.
4. Select the compiler version `0.8.20` or higher.
5. In the **Deploy & Run Transactions** tab:
   - Select **Injected Provider - MetaMask** for testnet deployment.
   - Click **Deploy**.
6. Interact with your vault using the provided interface.

---

## 📂 Project Structure

```text
Redvault/
├── assets/           # UI Components & Branding
├── contracts/        # Core Smart Contracts (Solidity)
├── scripts/          # Deployment & Interaction Scripts
├── test/             # Comprehensive Test Suites
├── LICENSE           # Open-source MIT License
└── README.md         # Professional Documentation
```

---

## ⚖️ License

Distributed under the **MIT License**. See `LICENSE` for more information.

---

<p align="center">
  Built with ❤️ by the <b>RedVault Team</b>
</p>
