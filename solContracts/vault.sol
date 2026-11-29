// SPDX-License-Identifier: MIT

//This contract has a clear access-control check.
// The critical access control check your PR will remove/weaken

pragma solidity ^0.8.20;

contract Vault {
    address public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
    }

    
    function withdrawAll() external {
        require(msg.sender == owner, "Not owner");
        payable(msg.sender).transfer(address(this).balance);
    }

    function deposit() external payable {
        balances[msg.sender] += msg.value;
    }
}