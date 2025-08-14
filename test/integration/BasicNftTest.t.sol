//SPDX - License - Identifier: MIT

pragma solidity ^0.8.25;

import {Test} from "../../lib/forge-std/src/Test.sol";
import {DeployBasicNft} from "../../script/DeployBasicNFT.s.sol";
import {BasicNFT} from "../../src/BasicNFT.sol";

contract BasicNftTest is Test {
    DeployBasicNft public deployer;
    BasicNFT public basicNft;

    address private immutable USER = makeAddr("Jadeja");
    string private constant TEST_NFT = "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";


    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() external {
        string memory expectedName = "Ghost";
        string memory realName = basicNft.name();

        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(realName)));
    }

    function testCanMintNftAndHaveBalance() external {
        vm.prank(USER);
        basicNft.mintNFT(TEST_NFT);

        assert(keccak256(abi.encodePacked(TEST_NFT)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}