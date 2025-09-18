// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// @tittle sample contract basic
// @author Damian Olmedo
// @notice this contract save and update a number
// @dev sample intro solidity
contract BasicContract {
    // --- state variables ---
    uint256 private number; // store a number in the blockchain
    address public owner; // save the address by the creator of the contract

    // --- EVENTS ---
    event NumberUpdate (uint256 previousNumber, uint256 newNumber, address updatedBy);

    // --- CONSTRUCTOR ---
    constructor(uint256 _initialNumber) {
        number = _initialNumber;
        owner = msg.sender; // address displayed on the contract  
    }

    // -- FUNCTION
    // @notice returns the stored number
    // @return the current number
    function getNumber() external view returns (uint256) {
        return number;
    }

    // @notice allows you to update number
    // @param _newNumber the number to saved
    function updateNumber(uint256 _newNumber) external {
        uint256 previousNumber = number;
        number = _newNumber;

        emit NumberUpdate(previousNumber, _newNumber, msg.sender);
    }
}
