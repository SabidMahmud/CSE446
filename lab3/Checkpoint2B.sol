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

    // Custom error (error handling method #1)
    error InvalidStatusTransition(uint issueId, Status current, Status requested);

    function addIssue(uint _issueId, string memory _description) public {
        issueList[_issueId] = Issue(_issueId, _description, Status.ACTIVE);
    }

    function updateIssueStatus(uint _issueId, Status _newStatus) public {
        
        require(issueList[_issueId].issueId != 0, "Issue does not exist");

        Status current = issueList[_issueId].status;

        // ACTIVE -> IN_PROGRESS -> COMPLETE -> CLOSED
        if (uint(_newStatus) != uint(current) + 1) {
            revert InvalidStatusTransition(_issueId, current, _newStatus);
        }

        issueList[_issueId].status = _newStatus;
    }
}
