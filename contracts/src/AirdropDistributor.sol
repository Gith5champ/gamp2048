// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

interface IGameTracker {

    function players(address player)
        external
        view
        returns (
            uint256 seasonMoves,
            uint256 gamesPlayed,
            uint256 bestScore,
            uint256 highestTile
        );
}

interface IGAMPToken {

    function transfer(
        address to,
        uint256 amount
    ) external returns (bool);
}


contract AirdropDistributor is Ownable {

    constructor(address initialOwner)
        Ownable(initialOwner)
    {}
    IGameTracker public gameTracker;
    IGAMPToken public gampToken;

    function setContracts(address _gameTracker, address _gampToken) external onlyOwner {
    gameTracker = IGameTracker(_gameTracker);
    gampToken = IGAMPToken(_gampToken);
    }

mapping(address => bool) public claimed;

    function claimAirdrop() external {
    require(!claimed[msg.sender], "Already claimed");

    (
        uint256 seasonMoves,
        ,
        ,
        
    ) = gameTracker.players(msg.sender);

    require(seasonMoves >= 10, "Not eligible");
    claimed[msg.sender] = true;

    uint256 reward;
    if (seasonMoves >= 1000) {
        reward = 5000 ether;
    } else if (seasonMoves >= 200) {
        reward = 3500 ether;
    } else if (seasonMoves >= 50) {
        reward = 2500 ether;
    } else {
        reward = 1000 ether;
    }
    require(gampToken.transfer(msg.sender, reward), "Transfer failed");
    claimed[msg.sender] = true;


    }

}