// SPDX-License-Identifier: MIT
pragma solidity >=0.8.18 <0.9.0;

contract SimpleStorage {
    // uint256 favoriteNumber = 5;
    uint256 myFavoriteNumber; //Favorite number initialized to 0

    //list of favorite numbers
    // uint256[] public favoriteNumbers;

    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    // Person public theo = Person(1,"theo");
    //or
    // Person public theo = Person({favoriteNumber: 1, name: "theo"}). However hardcoding each person isn't what we need so we create an array of people with the type Person and make a function that adds people to that array
    Person[] public people; // Person[] declares the data type of the variable - people. In short, people is now an array of persons

    //Mapping
    mapping(string => uint256) public nameToFavoriteNumber; 

    //functions
    function store (uint256 _favoriteNumber) public virtual {
        myFavoriteNumber= _favoriteNumber;
    }

    function retrieve () public view returns (uint256){//A public view function sends the state of the chain and it is gasless
        return myFavoriteNumber;
    }

    function addPeople (string memory _name, uint256 _favoriteNumber)public{
        people.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}