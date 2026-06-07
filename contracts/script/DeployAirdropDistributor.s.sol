// SPDX-License-Identifier: MIT
 pragma solidity ^0.8.30;

 import "forge-std/Script.sol";
 import "../src/AirdropDistributor.sol";

 contract DeployAirdropDistributor is Script {

     function run() external returns (address) {
         vm.startBroadcast();

         AirdropDistributor distributor = new AirdropDistributor(msg.sender);

         vm.stopBroadcast();

         return address(distributor);
     }
 }