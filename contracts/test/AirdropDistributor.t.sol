
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Test.sol";
import "../src/AirdropDistributor.sol";

contract MockGameTracker {
    function players(address)
        external
        pure
        returns (
            uint256 seasonMoves,
            uint256 gamesPlayed,
            uint256 bestScore,
            uint256 highestTile
        )
    {
        return (100, 1, 500, 128);
    }
}

contract MockGAMPToken {
    function transfer(address, uint256)
        external
        pure
        returns (bool)
    {
        return true;
    }
}

contract AirdropDistributorTest is Test {
    AirdropDistributor distributor;
    MockGameTracker tracker;
    MockGAMPToken token;

    function setUp() public {
        distributor = new AirdropDistributor(address(this));

        tracker = new MockGameTracker();
        token = new MockGAMPToken();

        distributor.setContracts(
            address(tracker),
            address(token)
        );
    }

    function testClaimAirdrop() public {
        distributor.claimAirdrop();

        assertTrue(
            distributor.claimed(address(this))
        );
    }
}