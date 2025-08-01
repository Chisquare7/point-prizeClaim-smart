// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

import "./Interfaces/IPointSystem.sol";

contract PrizeClaim {
    IPointSystem public pointSystem;

    address public owner;

    constructor(address _pointSystemAddress) {
        pointSystem = IPointSystem(_pointSystemAddress);
        owner = msg.sender;
    }

    function claimPrize() external {
        uint256 userPoints = pointSystem.getPoints(msg.sender);
        require(userPoints >= 50, "Not enough points to claim prize.");

        (bool success,) = msg.sender.call{value: 0.00001 ether}("");
        require(success, "Failed to send Ether"); 
    }

    receive() external payable {}

    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}