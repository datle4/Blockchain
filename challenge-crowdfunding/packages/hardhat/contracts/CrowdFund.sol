// SPDX-License-Identifier: MIT
pragma solidity 0.8.20; // Do not change the solidity version as it negatively impacts submission grading

import "hardhat/console.sol";
import "./FundingRecipient.sol";

contract CrowdFund {
    /////////////////
    /// Errors //////
    /////////////////

    error NotOpenToWithdraw();
    error WithdrawTransferFailed(address to, uint256 amount);
    error TooEarly(uint256 deadline, uint256 currentTimestamp);
    error AlreadyCompleted();

    //////////////////////
    /// State Variables //
    //////////////////////

    FundingRecipient public fundingRecipient;
    mapping(address => uint256) public balances;
    bool public openToWithdraw;
    uint256 public deadline = block.timestamp + 2 hours;
    uint256 public constant threshold = 1 ether;

    ////////////////
    /// Events /////
    ////////////////

    event Contribution(address, uint256);

    ///////////////////
    /// Modifiers /////
    ///////////////////

    /// @dev Blocks any action once the funds have been sent to the FundingRecipient.
    modifier notCompleted() {
        if (fundingRecipient.completed()) revert AlreadyCompleted();
        _;
    }

    ///////////////////
    /// Constructor ///
    ///////////////////

    constructor(address fundingRecipientAddress) {
        fundingRecipient = FundingRecipient(fundingRecipientAddress);
    }

    ///////////////////
    /// Functions /////
    ///////////////////

    /// @notice Record an ETH contribution from the caller.
    function contribute() public payable notCompleted {
        balances[msg.sender] += msg.value;
        emit Contribution(msg.sender, msg.value);
    }

    /// @notice If the goal was not reached, contributors can take their ETH back.
    function withdraw() public notCompleted {
        if (!openToWithdraw) revert NotOpenToWithdraw();

        uint256 amount = balances[msg.sender];
        // Zero the balance BEFORE sending ETH (checks-effects-interactions, prevents reentrancy).
        balances[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{ value: amount }("");
        if (!success) revert WithdrawTransferFailed(msg.sender, amount);
    }

    /// @notice After the deadline: send everything to the recipient if the threshold was met,
    ///         otherwise open withdrawals. Anyone can call it.
    function execute() public notCompleted {
        if (block.timestamp <= deadline) revert TooEarly(deadline, block.timestamp);

        if (address(this).balance >= threshold) {
            fundingRecipient.complete{ value: address(this).balance }();
        } else {
            openToWithdraw = true;
        }
    }

    /// @notice Plain ETH transfers to the contract count as contributions.
    receive() external payable {
        contribute();
    }

    ////////////////////////
    /// View Functions /////
    ////////////////////////

    function timeLeft() public view returns (uint256) {
        if (block.timestamp >= deadline) return 0;
        return deadline - block.timestamp;
    }
}
