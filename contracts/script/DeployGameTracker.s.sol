// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../src/GameTracker.sol";

contract DeployGameTracker is Script {

    function run() external returns (address) {
        vm.startBroadcast();

        GameTracker tracker = new GameTracker(msg.sender);

        vm.stopBroadcast();

        return address(tracker);
    }
}

