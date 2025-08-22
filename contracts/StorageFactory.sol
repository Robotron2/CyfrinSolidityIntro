// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory{

    SimpleStorage[] public simpleStorageArray; //This creates a list of simple storages
    
    function createSimpleStorageContract () public {
        // create a variable whose value is of type simpleStorage;
        // then push that variable into the simpleStorageArray.
        SimpleStorage newSimpleStorageItem = new SimpleStorage(); 
        simpleStorageArray.push(newSimpleStorageItem);
    }
    //Using the functions in the imported contract as methods
    //the sfStore & sfGet are used to call store() and retrieve() functions. 
    //sfStore extracts the contract from the SimpleStorageArray via the given index and calls the store() function passing in the favorite number to be stored as an argument
    function sfStore(uint256 _simpleStorageIndex, uint256 _simpleStorageNumberToStore) public{
        SimpleStorage extractedContract = simpleStorageArray[_simpleStorageIndex];
        extractedContract.store(_simpleStorageNumberToStore);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256) {
        SimpleStorage extractedContract = simpleStorageArray[_simpleStorageIndex];
        return extractedContract.retrieve();
    }
}