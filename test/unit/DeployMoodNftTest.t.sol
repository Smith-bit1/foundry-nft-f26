//SPDX-License-Identifier: MIT


pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";

contract DeployMoodNftTest is Test {
    DeployMoodNft public deployer;
    function setUp() public {
        deployer = new DeployMoodNft();
    }

    function testConvertsvgToUri() public view {
        string memory expectedUri ="data:image/svg+xml;base64,PHN2ZyBoZWlnaHQ9IjMwIiB3aWR0aD0iMjAwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPiA8dGV4dCB4PSI1IiB5PSIxNSIgZmlsbD0iYmxhY2siPkhpLCB5b3VyIGJyb3dzZXIgZGVjb2RlIHRoaXMgPC90ZXh0Pjwvc3ZnPg==";
        string memory svg ='<svg height="30" width="200" xmlns="http://www.w3.org/2000/svg"> <text x="5" y="15" fill="black">Hi, your browser decode this </text></svg>';
        string memory actualUri = deployer.svgToImageUri(svg);
        assert(keccak256(abi.encodePacked(actualUri)) == keccak256(abi.encodePacked(expectedUri)));
    }
}