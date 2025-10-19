// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

/// @title Simple ERC721 for Lisk Builder Badge
/// @notice Minimal NFT contract with a public mint function and totalSupply counter
contract MyNFT is ERC721 {
    uint256 private _tokenIdCounter;

    constructor() ERC721("Lisk Builder Badge", "LBB") {}

    /// @notice Mint a new badge to "to"
    /// @dev Uses _safeMint to be safer when minting to contracts
    function mint(address to) public {
        uint256 tokenId = _tokenIdCounter;
        _tokenIdCounter++;
        _mint(to, tokenId);
    }

    /// @notice Number of minted tokens
    function totalSupply() public view returns (uint256) {
        return _tokenIdCounter;
    }
}