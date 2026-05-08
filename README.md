# TokenizeArt — Moha42 NFT

**Token:** Moha42 (MH42)  
**Standard:** ERC-721  
**Network:** Ethereum Sepolia Testnet  
**Project:** TokenizeArt — 42 School

---

## Overview

Moha42 is a non-fungible token built as part of the 42 School TokenizeArt project. It is deployed on the Sepolia testnet using Remix IDE, OpenZeppelin's ERC-721 implementation, and Pinata for IPFS metadata storage. The project covers the full NFT lifecycle: image creation, metadata hosting, smart contract deployment, and on-chain ownership verification.

---

## Repository Structure

```
TokenizeArt/
├── code/
│   └── Moha42NFT.sol
├── deployment/
│   └── DEPLOYMENT.md
├── mint/
│   └── metadata.json
├── documentation/
│   └── DOCUMENTATION.md
└── README.md
```

---

## Token Details

| Field | Value |
|---|---|
| Name | Moha42 |
| Symbol | MH42 |
| Standard | ERC-721 |
| Token ID | 42 |
| Network | Ethereum Sepolia Testnet |
| Contract Address | `0x4e1d8144c1e9f9b573ae2243f81bb195dcd63a21` |
| Metadata Storage | IPFS via Pinata |

---

## Implementation Choices

**Why Ethereum and ERC-721**  
Ethereum is the most established platform for smart contracts. ERC-721 is the canonical standard for non-fungible tokens, ensuring compatibility with wallets, explorers, and marketplaces like OpenSea.

**Why Solidity**  
Solidity is the native language for Ethereum smart contracts. It is well-documented, widely used, and has strong tooling support.

**Why Remix IDE**  
Remix is browser-based and requires no local setup. It integrates directly with MetaMask for testnet deployments, making it well-suited for this type of project.

**Why OpenZeppelin**  
OpenZeppelin provides security-audited contract libraries. Using `ERC721URIStorage` avoids reimplementing standard logic from scratch and reduces the risk of introducing vulnerabilities.

**Why MetaMask**  
MetaMask acts as the wallet and network interface, handling transaction signing and testnet connectivity directly from the browser.

**Why IPFS and Pinata**  
NFT metadata must remain accessible and unchanged over time. IPFS uses content-addressed storage, meaning files are identified by their content rather than a server location. Pinata handles pinning to ensure the files stay available.

---

## Smart Contract

The contract is minimal and constructor-based. On deployment, it mints a single token to the deployer's wallet and permanently links it to the IPFS metadata URI. No mint function is exposed after deployment, and the metadata URI cannot be changed.

```solidity
contract Moha42NFT is ERC721URIStorage {
    constructor(string memory tokenURI, uint tokenId)
        ERC721("Moha42", "MH42")
    {
        _mint(msg.sender, tokenId);
        _setTokenURI(tokenId, tokenURI);
    }
}
```

---

## Metadata

```json
{
  "name": "Moha42 Mountain NFT",
  "description": "A stylized mountain inspired by animated elemental worlds, featuring the number 42 carved into its face. Created for the TokenizeArt Web3 project.",
  "image": "https://jade-payable-tahr-857.mypinata.cloud/ipfs/bafybeigkgvvfzr2tm62lbhioq2kcvzea3yg5u56pznbq7xail46jsbsm2u",
  "attributes": [
    { "trait_type": "Theme", "value": "Elemental Mountain" },
    { "trait_type": "Style", "value": "Animated Fantasy" },
    { "trait_type": "Symbol", "value": "42" }
  ]
}
```

---

## Technologies

| Tool | Purpose |
|---|---|
| Solidity | Smart contract language |
| Remix IDE | Compilation and deployment |
| MetaMask | Wallet and network interface |
| OpenZeppelin | Audited ERC-721 contract library |
| IPFS | Decentralized metadata and image storage |
| Pinata | IPFS pinning service |
| Etherscan | On-chain contract and ownership verification |

---

## Verification

The deployed contract can be inspected on [Sepolia Etherscan](https://sepolia.etherscan.io/address/0x4e1d8144c1e9f9b573ae2243f81bb195dcd63a21). To verify ownership and metadata, call the following functions directly on Etherscan or in Remix:

- `ownerOf(42)` — returns the wallet address of the current token owner
- `tokenURI(42)` — returns the IPFS URI pointing to the metadata file

---

## Notes

- All tooling used is free and open-source
- No real ETH was used — the project runs entirely on Sepolia testnet
- The NFT can be viewed on testnet-compatible tools and explorers

---

## License

MIT