// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import "Owner.sol";

contract Wallet is Owner {
    
    struct Transaction{
        uint amount;
        uint timestamp;
    }

    struct Balance {
        uint balance;
        uint transactionCount;
        mappin(address => Transaction) payments;
    }

    mapping(address => Balance) Wallets;

    function getTotalBalance() public view isOwner returns (uint) {
        return address(this).balance;
    }

    receive() external payable { 
        Transaction memory t = Transaction(msg.value, block.timestamp);
        Wallets[msg.sender].transactions[Wallets[msg.sender].transactionCount] = t;
        Wallets[msg.sender].balance += msg.value;
        Wallets[msg.sender].transactionCount += 1;
    }

    function withdraw(address payable _to, uint _amount) public {
        require(Wallets[msg.sender].balance > _amount, "Insufficient balance !");
        _to.transfer(_amount);
        Wallets[msg.sender].balance -= _amount;
    }

    function withdrawAll(address payable _to) public {
        uint _amount = Wallets[msg.sender].balance;
        _to.transfer(_amount);
        Wallets[msg.sender].balance = 0;
    }

    function myBalance(address _owner) public view returns (uint){
        require(_owner == msg.sender, "You are not the owner of the Wallet !");
        return Wallets[_owner].balance;
    }
}