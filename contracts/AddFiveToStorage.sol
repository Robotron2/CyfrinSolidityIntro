// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {SimpleStorage} from "./SimpleStorage.sol";

contract AddFiveToStorage is SimpleStorage {
    function store(uint256 _numberToBeModified) public override {
        myFavoriteNumber = _numberToBeModified + 5;
    }
}