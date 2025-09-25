// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract jagoshell {
    uint256 myfavoriteNumber;
    //uint256[] listOfVaforiteNumbers;
    struct Person{
        uint256 favoriteNumber;
        string name;
    }
    //dynamic array
    Person[] public  listOfPeople;

    mapping (string => uint256) public nameToFavoriteNumber;
    // Person public pat = Person({favoriteNumber: 7, name : "pat"});
    // Person public anggi = Person({favoriteNumber: 16, name : "anggi"});
    // Person public prayitno = Person({favoriteNumber: 12, name : "prayitno"});
    // Person public hack = Person({favoriteNumber: 8, name : "hack"});

    function store(uint256 _favoriteNumber) public {
        myfavoriteNumber = _favoriteNumber;
    }
    //view, pure
    function retrieve() public view returns (uint256) {
        return myfavoriteNumber;
    }
    //calldata, memory, storage
    function addPerson(string memory _name, uint256 _favoriteNumber) public  {
        listOfPeople.push( Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}

