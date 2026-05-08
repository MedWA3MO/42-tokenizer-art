# Moha42 NFT — Whitepaper

**Token:** Moha42 (MH42)  
**Standard:** ERC-721  
**Network:** Ethereum Sepolia Testnet  
**Project:** TokenizeArt — 42 School

---

## Abstract

Moha42 is a non-fungible token built on Ethereum using the ERC-721 standard. Deployed on the Sepolia testnet, it represents a unique digital artwork combining the symbolism of the number 42 with the principles of decentralized ownership. The project demonstrates how smart contracts, IPFS storage, and NFT standards work together to establish verifiable digital provenance.

---

## 1. Token Overview

| Field | Value |
|---|---|
| Token Name | Moha42 |
| Symbol | MH42 |
| Standard | ERC-721 |
| Token ID | 42 |
| Blockchain | Ethereum (Sepolia Testnet) |
| Image Storage | IPFS via Pinata |
| Minting Method | Constructor-based, single token |

---

## 2. Purpose

Moha42 was built as part of the TokenizeArt project to explore NFT creation end to end. It serves as a hands-on demonstration of smart contract deployment, decentralized metadata storage, and on-chain ownership verification — using only free and open-source tooling on a public testnet.

---

## 3. Technical Stack

| Component | Tool |
|---|---|
| Smart contract language | Solidity 0.8.20 |
| Contract framework | OpenZeppelin ERC721URIStorage |
| Development environment | Remix IDE |
| Wallet | MetaMask |
| Storage | Pinata (IPFS) |
| Testnet | Sepolia |

---

## 4. Smart Contract — Line by Line

```solidity
// SPDX-License-Identifier: MIT
```
Declares the MIT open-source license. Required by the Solidity compiler.

```solidity
pragma solidity ^0.8.20;
```
Restricts compilation to Solidity 0.8.20 or above. This version includes built-in integer overflow protection.

```solidity
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
```
Imports OpenZeppelin's ERC721URIStorage extension, which adds per-token metadata URI storage on top of the base ERC-721 implementation.

```solidity
contract Moha42NFT is ERC721URIStorage {
```
Declares the contract and inherits all ERC-721 functionality from OpenZeppelin, including `ownerOf`, `transferFrom`, and `tokenURI`.

```solidity
constructor(string memory tokenURI, uint tokenId)
    ERC721("Moha42", "MH42")
```
The constructor runs once at deployment. It takes the metadata URI and token ID as arguments, and initializes the collection with the name `Moha42` and symbol `MH42`.

```solidity
_mint(msg.sender, tokenId);
```
Creates the token and assigns it to the deployer's wallet. `msg.sender` is the address that initiated the deployment transaction.

```solidity
_setTokenURI(tokenId, tokenURI);
```
Permanently links the token ID to its IPFS metadata URI. This is what marketplaces and tools use to retrieve the image, name, and attributes.

---

## 5. Security

- Minting is restricted to the constructor — no mint function is exposed after deployment
- No write functions exist post-deployment other than the standard ERC-721 transfer functions
- Metadata cannot be altered once set
- The contract relies on OpenZeppelin libraries, which are extensively audited and widely used in production

---

## 6. Deployment Roadmap

**Phase 1 — Asset preparation**  
Design the NFT image, upload it to Pinata, and create the metadata JSON file with the image CID.

**Phase 2 — Contract deployment**  
Write and compile the Solidity contract in Remix, then deploy to Sepolia via MetaMask using the metadata URI and token ID as constructor arguments.

**Phase 3 — Verification**  
Confirm ownership with `ownerOf(42)` and verify the metadata link with `tokenURI(42)`. Both are callable directly on Etherscan or within Remix.

---

## 7. Conclusion

Moha42 demonstrates that building and deploying a fully functional NFT requires no infrastructure beyond a browser and a testnet wallet. By combining Solidity, OpenZeppelin, IPFS, and Remix, the project covers the complete lifecycle of an NFT — from artwork to on-chain ownership — without touching real funds.