// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {MoodNft} from "../src/MoodNft.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract MintMoodNft is Script {

    function mintMoodNft(address mostRecentlyDeployed) public {
        vm.startBroadcast();
        MoodNft(mostRecentlyDeployed).mintNft();
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment(
            "MoodNft",
            block.chainid
        );
        mintMoodNft(mostRecentlyDeployed);
    }
}

contract FlipMoodNft is Script {
    uint256 public constant TOKEN_ID_TO_FLIP = 0;

    function flipMoodNft(address mostRecentlyDeployed) public {
        vm.startBroadcast();
        MoodNft(mostRecentlyDeployed).flipMood(TOKEN_ID_TO_FLIP);
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment(
            "MoodNft",
            block.chainid
        );
        flipMoodNft(mostRecentlyDeployed);
    }
}