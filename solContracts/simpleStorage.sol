// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStorage {
    uint256 public value;

    // This function just stores a number. 
//No error here
    function setValue(uint256 _value) external {
        value = _value;
    }
}
