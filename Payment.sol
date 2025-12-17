// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Payment {
    address public owner;

    event PaymentReceived(address indexed from, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // Receive ETH
    receive() external payable {
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Withdraw all ETH
    function withdraw() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No balance");

        (bool success, ) = owner.call{value: balance}("");
        require(success, "Transfer failed");

        emit Withdrawal(owner, balance);
    }

    // Get contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
