// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract PointSystem {
    mapping(address => uint256) public userPoints;

    function addPoint() external {
        userPoints[msg.sender] += 1;
    }

    function getPoints(address user) external view returns (uint256) {
        return userPoints[user];
    }
}