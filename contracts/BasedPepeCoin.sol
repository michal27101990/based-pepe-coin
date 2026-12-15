
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract BasedPepeCoin is ERC20 {

    uint256 public constant TOTAL_SUPPLY =
        1_000_000_000 * 10**18;

    uint256 public constant LIQUIDITY_ALLOCATION =
        800_000_000 * 10**18;

    uint256 public constant COMMUNITY_ALLOCATION =
        100_000_000 * 10**18;

    uint256 public constant MARKETING_ALLOCATION =
        50_000_000 * 10**18;

    uint256 public constant RESERVE_ALLOCATION =
        50_000_000 * 10**18;

    constructor(
        address liquidityWallet,
        address communityWallet,
        address marketingWallet,
        address reserveWallet
    )
        ERC20("Based Pepe Coin", "BASEDPEPE")
    {
        require(liquidityWallet != address(0), "Invalid liquidity wallet");
        require(communityWallet != address(0), "Invalid community wallet");
        require(marketingWallet != address(0), "Invalid marketing wallet");
        require(reserveWallet != address(0), "Invalid reserve wallet");

        _mint(liquidityWallet, LIQUIDITY_ALLOCATION);
        _mint(communityWallet, COMMUNITY_ALLOCATION);
        _mint(marketingWallet, MARKETING_ALLOCATION);
        _mint(reserveWallet, RESERVE_ALLOCATION);

        require(
            totalSupply() == TOTAL_SUPPLY,
            "Incorrect total supply"
        );
    }
}
