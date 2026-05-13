//SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {BasicNFT} from "../../src/BasicNFT.sol";
import {DeployBasicNFT} from "../../script/DeployBasicNFT.s.sol";
import {console} from "forge-std/console.sol";

contract BasicNFTTest is Test {
    BasicNFT public basicnft;
    DeployBasicNFT public deployer;
    address public USER = makeAddr("USER");
    string public constant PUG = "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function setUp() public {
        deployer = new DeployBasicNFT();
        basicnft = deployer.run();
    }


    function testNameIsCorrect() public view {
        string memory expectedName = "Punkie";
        string memory actualName = basicnft.name();
        //assert expectedname = actualname
        assert(keccak256(abi.encodePacked(expectedName)) == (keccak256(abi.encodePacked(actualName))));
    }

    function testUserCanMintAndHaveBalance() public {
        hoax(USER, 1 ether); 
        basicnft.mintNFT(PUG);

        uint256 tokenId = basicnft.getTokenCounter() -1;

        //assert
        assert(basicnft.balanceOf(USER) == 1);
        console.log("balance:", basicnft.balanceOf(USER));

        assert(keccak256(abi.encodePacked(PUG)) ==  keccak256(abi.encodePacked(basicnft.tokenURI(tokenId)))); 

    }
}
