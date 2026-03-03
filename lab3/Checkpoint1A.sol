// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/utils/Strings.sol";

contract Checkpoint1A {

    using Strings for uint256;

    uint256 private myStudentID = 24241119;
    string private myName = "Sabid Mahmud";

    function getName(uint256 studentID) public view returns (string memory) {
        if (keccak256(abi.encodePacked(studentID.toString())) ==
            keccak256(abi.encodePacked(myStudentID.toString()))) {
            return myName;
        }
        return "This is not your ID";
    }
}
