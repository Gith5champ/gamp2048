// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../src/GAMPToken.sol";

contract DeployGAMPToken is Script {
    function run() external returns (address) {
        vm.startBroadcast();

        GAMPToken token = new GAMPToken(msg.sender);

        vm.stopBroadcast();

        return address(token);
    }
}