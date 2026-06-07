// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


import "forge-std/Test.sol";
import "../src/GameTracker.sol";


contract GameTrackerTest is Test {
    GameTracker tracker;


    address player = address(1);


    function setUp() public {
        tracker = new GameTracker(address(this));
    }


    function testSeasonStartsActive() public {
        assertTrue(tracker.seasonActive());
    }


    function testSubmitGameUpdatesPlayerStats() public {
        vm.prank(player);


        tracker.submitGame(
            100,
            2000,
            128
        );


        (
            uint256 seasonMoves,
            uint256 gamesPlayed,
            uint256 bestScore,
            uint256 highestTile
        ) = tracker.players(player);


        assertEq(seasonMoves, 100);
        assertEq(gamesPlayed, 1);
        assertEq(bestScore, 2000);
        assertEq(highestTile, 128);
    }


    function testBestScoreOnlyIncreases() public {
        vm.startPrank(player);


        tracker.submitGame(
            50,
            1000,
            64
        );


        tracker.submitGame(
            50,
            500,
            32
        );


        vm.stopPrank();


        (
            ,
            ,
            uint256 bestScore,
            
        ) = tracker.players(player);


        assertEq(bestScore, 1000);
    }


    function testHighestTileOnlyIncreases() public {
        vm.startPrank(player);


        tracker.submitGame(
            50,
            1000,
            128
        );


        tracker.submitGame(
            50,
            2000,
            64
        );


        vm.stopPrank();


        (
            ,
            ,
            ,
            uint256 highestTile
        ) = tracker.players(player);


        assertEq(highestTile, 128);
    }


    function testOwnerCanEndSeason() public {
        tracker.endSeason();


        assertFalse(tracker.seasonActive());
    }


    function testOwnerCanStartNewSeason() public {
        tracker.endSeason();
        tracker.startNewSeason();


        assertTrue(tracker.seasonActive());
    }


    function testCannotSubmitWhenSeasonEnded() public {
        tracker.endSeason();


        vm.prank(player);


        vm.expectRevert(
            bytes("Season has ended")
        );


        tracker.submitGame(
            100,
            1000,
            64
        );
    }


    function testRejectZeroMoves() public {
        vm.prank(player);


        vm.expectRevert(
            bytes("Moves must be greater than zero")
        );


        tracker.submitGame(
            0,
            1000,
            64
        );
    }


    function testRejectZeroScore() public {
        vm.prank(player);


        vm.expectRevert(
            bytes("Score must be greater than zero")
        );


        tracker.submitGame(
            100,
            0,
            64
        );
    }


    function testRejectInvalidTile() public {
        vm.prank(player);


        vm.expectRevert(
            bytes("Invalid tile")
        );


        tracker.submitGame(
            100,
            1000,
            1
        );
    }
}
