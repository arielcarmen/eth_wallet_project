// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract Owner {
    
    address owner;

    constructor() {
        owner = msg.sender;
    }

    modifier isOwner {
        require(msg.sender == owner, "You are not the owner");
        _;
    }
}