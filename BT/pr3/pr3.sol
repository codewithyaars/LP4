// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Bank {
    // Mapping of each user's address to their account balance
    mapping(address => uint256) public balances;

    // Deposit Ether into your account
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than zero");
        balances[msg.sender] += msg.value;
    }

    // Withdraw specified Ether amount from your account
    function withdraw(uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        balances[msg.sender] -= _amount;

        // Transfer the Ether back to the sender
        (bool sent, ) = payable(msg.sender).call{value: _amount}("");
        require(sent, "Transaction failed");
    }

    // Get the total Ether balance stored in the contract
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Get your personal account balance
    function getMyBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}
