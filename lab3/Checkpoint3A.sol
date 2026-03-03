// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Checkpoint3A {
    struct SemesterRecord {
        string gpa;
        uint studentID;
        string semesterName;
        uint courseTaken;
    }

    SemesterRecord[] private semesterData;

    function storeSemesterData(
        string memory _gpa,
        uint _studentID,
        string memory _semesterName,
        uint _courseTaken
    ) public {
        semesterData.push(SemesterRecord(_gpa, _studentID, _semesterName, _courseTaken));
    }

    function getAllSemesterData() public view returns (SemesterRecord[] memory) {
        return semesterData;
    }
}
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
