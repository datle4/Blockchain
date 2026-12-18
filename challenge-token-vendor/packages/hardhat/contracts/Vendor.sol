pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";
import "./YourToken.sol";

contract Vendor is Ownable {
    /////////////////
    /// Errors //////
    /////////////////

    error InvalidEthAmount();
    error InsufficientVendorTokenBalance(uint256 available, uint256 required);
    error EthTransferFailed(address to, uint256 amount);
    error InvalidTokenAmount();
    error InsufficientVendorEthBalance(uint256 available, uint256 required);

    //////////////////////
    /// State Variables //
    //////////////////////

    YourToken public immutable yourToken;
    uint256 public constant tokensPerEth = 100;

    ////////////////
    /// Events /////
    ////////////////

    event BuyTokens(address indexed buyer, uint256 amountOfETH, uint256 amountOfTokens);
    event SellTokens(address indexed seller, uint256 amountOfTokens, uint256 amountOfETH);

    ///////////////////
    /// Constructor ///
    ///////////////////

    constructor(address tokenAddress) Ownable(msg.sender) {
        yourToken = YourToken(tokenAddress);
    }

    ///////////////////
    /// Functions /////
    ///////////////////

    /// @notice Buy GLD with ETH at a fixed rate of `tokensPerEth` tokens per 1 ETH.
    function buyTokens() external payable {
        if (msg.value == 0) revert InvalidEthAmount();

        // Both ETH and GLD use 18 decimals, so the rate applies directly to wei.
        uint256 amountOfTokens = msg.value * tokensPerEth;

        uint256 vendorBalance = yourToken.balanceOf(address(this));
        if (vendorBalance < amountOfTokens) revert InsufficientVendorTokenBalance(vendorBalance, amountOfTokens);

        yourToken.transfer(msg.sender, amountOfTokens);
        emit BuyTokens(msg.sender, msg.value, amountOfTokens);
    }

    /// @notice Owner withdraws all ETH collected from token sales.
    function withdraw() public onlyOwner {
        uint256 amount = address(this).balance;
        (bool success, ) = payable(owner()).call{ value: amount }("");
        if (!success) revert EthTransferFailed(owner(), amount);
    }

    /// @notice Sell GLD back to the Vendor for ETH.
    /// @dev The caller must first call `yourToken.approve(vendor, amount)`.
    function sellTokens(uint256 amount) public {
        if (amount == 0) revert InvalidTokenAmount();

        uint256 amountOfETH = amount / tokensPerEth;
        uint256 vendorEth = address(this).balance;
        if (vendorEth < amountOfETH) revert InsufficientVendorEthBalance(vendorEth, amountOfETH);

        // Pull the tokens from the seller (requires a prior approve).
        yourToken.transferFrom(msg.sender, address(this), amount);

        (bool success, ) = payable(msg.sender).call{ value: amountOfETH }("");
        if (!success) revert EthTransferFailed(msg.sender, amountOfETH);

        emit SellTokens(msg.sender, amount, amountOfETH);
    }
}
