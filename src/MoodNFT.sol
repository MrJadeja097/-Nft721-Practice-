//SPDX - License - Identifier: MIT
pragma solidity ^0.8.25;

import {ERC721} from "../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {Base64} from "../lib/openzeppelin-contracts/contracts/utils/Base64.sol";

contract MoodNFT is ERC721 {

    error MoodNFT__CanNotFlipIfNotOwner();

    uint256 private s_tokenCounter;
    string private s_happySvgImageUri;
    string private s_sadSvgImageUri;

    enum NFTState{
        HAPPY,
        SAD
    }

    mapping(uint256 => NFTState) private s_tokenIdToMood;

    constructor(string memory _happySvgImageUri, string memory _sadSvgImageUri) ERC721("Mood NFT", "MN") {
        s_tokenCounter = 0;
        s_happySvgImageUri = _happySvgImageUri;
        s_sadSvgImageUri = _sadSvgImageUri;
    }

    function mintNft() external {
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToMood[s_tokenCounter] == NFTState.HAPPY;
        s_tokenCounter++;
    }

    function _baseURI() internal pure override returns (string memory) {
        return "data:application/json;base64,";
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        string memory imageUri;
        if (s_tokenIdToMood[tokenId] == NFTState.HAPPY) {
            imageUri = s_happySvgImageUri;
        } else {
            imageUri = s_sadSvgImageUri;
        }

        return string(abi.encodePacked(
            _baseURI(),
            Base64.encode(
                bytes(abi.encodePacked(
                    '{"name": "', name(), '", "description" : "An NFT reflects to owners mood." , "attributes": [{"train_type": "moodiness", "value": 100}], "image": "', imageUri, '"}'
                ))
            )
        ));
    }

    function flipMood(uint256 tokenId) external {
        if (ownerOf(tokenId) != msg.sender) {
            revert MoodNFT__CanNotFlipIfNotOwner();
        } else {
            if (s_tokenIdToMood[tokenId] == NFTState.HAPPY) {
                s_tokenIdToMood[tokenId] = NFTState.SAD;
            } else {
                s_tokenIdToMood[tokenId] = NFTState.HAPPY;
            }
        }
    }
}