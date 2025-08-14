//SPDX - License - Identifier: MIT

pragma solidity ^0.8.25;

import {Script} from "../lib/forge-std/src/Script.sol";
import {Base64} from "../lib/openzeppelin-contracts/contracts/utils/Base64.sol";
import {MoodNFT} from "../src/MoodNFT.sol";


contract DeployMoodNft is Script {

    function run() public returns (MoodNFT) {
        string memory happySvg = vm.readFile('../img/Dynamic NFT/happy.svg');
        string memory sadSvg = vm.readFile('../img/Dynamic NFT/sad.svg');

        vm.startBroadcast();
        MoodNFT moodNft = new MoodNFT(svgToImageURI(happySvg), svgToImageURI(sadSvg));
        vm.stopBroadcast();

        return moodNft;
    }

    function svgToImageURI(string memory svg) private returns (string memory){
        string memory baseURI = 'data:image/svg+xml;base64,';
        string memory encodedSvg = Base64.encode(bytes(string(abi.encodePacked(svg))));
        return string(abi.encodePacked(baseURI, encodedSvg));
    }
}