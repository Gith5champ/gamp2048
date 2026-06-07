// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Test.sol";
import "../src/GAMPToken.sol";

contract GAMPTokenTest is Test {
    GAMPToken token;

    address user = address(1);

    function setUp() public {
        token = new GAMPToken(address(this));
    }

    function testTokenName() public {
        assertEq(token.name(), "GAMP Token");
    }

    function testTokenSymbol() public {
        assertEq(token.symbol(), "GAMP");
    }

    function testOwnerCanMint() public {
        token.mint(user, 1000 ether);

        assertEq(
            token.balanceOf(user),
            1000 ether
        );
    }

    function testOwnerIsSetCorrectly() public {
        assertEq(
            token.owner(),
            address(this)
        );
    }
}
