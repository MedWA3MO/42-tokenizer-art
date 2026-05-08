# Moha42 NFT — Deployment Guide

**Contract:** Moha42NFT (ERC-721)  
**Network:** Ethereum Sepolia Testnet  
**Tools:** Remix IDE · MetaMask · Pinata (IPFS)

---

## Requirements

Before starting, make sure you have the following ready:

- A MetaMask wallet configured on the Sepolia Testnet
- Sepolia ETH for gas fees — available for free at [sepoliafaucet.com](https://sepoliafaucet.com/) or via [Google Cloud Web3 Faucet](https://cloud.google.com/application/web3/faucet/ethereum)
- Access to [Remix IDE](https://remix.ethereum.org/) (browser-based, no installation required)

---

## Step 1 — Upload Your NFT Assets to IPFS via Pinata

### 1.1 Upload the image

1. Log in to [Pinata](https://app.pinata.cloud/)
2. Navigate to **Upload** and select **File**
3. Upload your NFT image file (e.g. `Moha42NFT.png`)
4. Once uploaded, open the file and copy the generated gateway URL — you will use it in the metadata

### 1.2 Create and upload the metadata file

Create a file named `metadata.json` with the following structure, replacing the placeholders with your actual values:

```json
{
  "name": "Moha42 Mountain NFT",
  "description": "A stylized mountain inspired by animated elemental worlds, featuring the number 42 carved into its face. Created for the TokenizeArt Web3 project.",
  "image": "https://jade-payable-tahr-857.mypinata.cloud/ipfs/bafybeigkgvvfzr2tm62lbhioq2kcvzea3yg5u56pznbq7xail46jsbsm2u",
  "attributes": [
    {
      "trait_type": "Theme",
      "value": "Elemental Mountain"
    },
    {
      "trait_type": "Style",
      "value": "Animated Fantasy"
    },
    {
      "trait_type": "Symbol",
      "value": "42"
    }
  ]
}
```

Upload `metadata.json` to Pinata the same way as the image. After the upload completes, copy the **CID** of the metadata file. Your token URI will be:

```
ipfs://<metadata-CID>
```

---

## Step 2 — Compile and Deploy the Smart Contract

1. Open [Remix IDE](https://remix.ethereum.org/)
2. Create a new file named `Moha42NFT.sol` and paste in the contract code
3. Go to the **Solidity Compiler** tab and compile the contract (use version 0.8.20 or above)
4. Switch to the **Deploy & Run Transactions** tab and configure the following:
   - **Environment:** Injected Provider - MetaMask
   - **Network:** confirm MetaMask is set to Sepolia Testnet
   - **Constructor arguments:** enter your token URI and token ID
5. Click **Deploy**
6. A MetaMask popup will appear — review and confirm the transaction

Wait for the transaction to be confirmed on the network before proceeding.

---

## Step 3 — Verify the Deployment

Once the contract is deployed, expand the contract instance panel in Remix and run the following checks:

- Call `ownerOf(42)` — this should return your MetaMask wallet address
- Call `tokenURI(42)` — this should return the IPFS URI pointing to your metadata file

Both calls confirm that the NFT was minted correctly and that ownership is properly assigned.

---

## Deployment Details

| Field | Value |
|---|---|
| Contract Address | `0x4e1d8144c1e9f9b573ae2243f81bb195dcd63a21` |
| Network | Sepolia Testnet |
| Metadata URI | `https://jade-payable-tahr-857.mypinata.cloud/ipfs/bafkreiht6fv4r7y6gu5px5dfobhukvoa747j6gn7niagf5nzrszagb57ee` |
| Image (IPFS) | `bafybeigkgvvfzr2tm62lbhioq2kcvzea3yg5u56pznbq7xail46jsbsm2u` |

The contract can be viewed and verified on [Sepolia Etherscan](https://sepolia.etherscan.io/tx/0x929cb2d215b4c506aa32ad7d4f7c2b69c96eb6cb11480b0c0db03dab9661b75a).