// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract GameTracker is Ownable {
    constructor(address initialOwner) Ownable(initialOwner) {}

    struct Player {
        uint256 seasonMoves;
        uint256 gamesPlayed;
        uint256 bestScore;
        uint256 highestTile;
    }

    mapping(address => Player) public players;

    bool public seasonActive = true;

    event GameSubmitted(
        address indexed player,
        uint256 moves,
        uint256 score,
        uint256 highestTile
    );

    function submitGame(
        uint256 moves,
        uint256 score,
        uint256 highestTile
    ) external {

        require(seasonActive, "Season has ended");

        require(moves > 0, "Moves must be greater than zero");
        require(score > 0, "Score must be greater than zero");
        require(highestTile >= 2, "Invalid tile");

        require(moves <= 10000, "Too many moves");
        require(score <= 1000000, "Score too high");
        require(highestTile <= 4096, "Tile too high");

        Player storage player = players[msg.sender];

        player.seasonMoves += moves;
        player.gamesPlayed += 1;

        if (score > player.bestScore) {
            player.bestScore = score;
        }

        if (highestTile > player.highestTile) {
            player.highestTile = highestTile;
        }

        emit GameSubmitted(
            msg.sender,
            moves,
            score,
            highestTile
        );
    }
    function endSeason() external onlyOwner {
        require(seasonActive, "Season already ended");
        seasonActive = false;
    }

    function startNewSeason() external onlyOwner {
        require(!seasonActive, "Season is still active");
        seasonActive = true;
    }


}

