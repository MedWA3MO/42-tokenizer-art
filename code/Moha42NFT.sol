// SPDX-License-Identifier: MIT
// MIT is a permissive open-source license. 

pragma solidity ^0.8.20;
// Compiler version: 0.8.20 or above, no breaking changes.

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
// OpenZeppelin ERC-721 with per-token metadata URI support.

contract Moha42NFT is ERC721URIStorage {
    // Inherits full ERC-721 functionality + URI storage from OpenZeppelin.

    constructor(string memory tokenURI, uint tokenId)
        ERC721("Moha42", "MH42")
        // Collection name: Moha42 — Symbol: MH42
    {
        _mint(msg.sender, tokenId);
        // Mint token to the deployer's wallet.

        _setTokenURI(tokenId, tokenURI);
        // Link the token ID to its IPFS metadata URI.
    }
}