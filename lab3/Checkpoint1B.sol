// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract IssueTracker {

    enum Status { ACTIVE, IN_PROGRESS, COMPLETE, CLOSED }

    struct Issue {
        uint issueId;
        string description;
        Status status;
    }

    mapping(uint => Issue) public issueList;

    function addIssue(uint _issueId, string memory _description) public {
        issueList[_issueId] = Issue(_issueId, _description, Status.ACTIVE);
    }
}
