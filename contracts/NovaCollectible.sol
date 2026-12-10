// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Novacronos Collectible (NOVAC)
/// @notice ERC-721 sederhana, self-contained (tanpa dependensi eksternal).
/// @dev Siapa pun boleh mint (maks 10.000 token); tokenURI = baseURI + tokenId.
///      Dibuat untuk portofolio freelance bos (novacronos) — Sepolia testnet.
contract NovaCollectible {
    string public name = "Novacronos Collectible";
    string public symbol = "NOVAC";
    uint256 public constant MAX_SUPPLY = 10_000;
    uint256 public totalSupply;
    string public baseURI = "https://novacronos.github.io/metadata/";

    address public owner;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;
    mapping(uint256 => address) private _tokenApprovals;
    mapping(address => mapping(address => bool)) private _operatorApprovals;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Approval(address indexed owner, address indexed approved, uint256 indexed tokenId);
    event ApprovalForAll(address indexed owner, address indexed operator, bool approved);

    modifier onlyOwner() {
        require(msg.sender == owner, "NOVAC: bukan owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function setBaseURI(string calldata newBaseURI) public onlyOwner {
        baseURI = newBaseURI;
    }

    function mint(address to) public returns (uint256) {
        require(to != address(0), "NOVAC: mint ke alamat nol");
        require(totalSupply < MAX_SUPPLY, "NOVAC: sudah max supply");
        uint256 tokenId = totalSupply;
        unchecked {
            totalSupply += 1;
        }
        _balances[to] += 1;
        _owners[tokenId] = to;
        emit Transfer(address(0), to, tokenId);
        return tokenId;
    }

    function balanceOf(address account) public view returns (uint256) {
        require(account != address(0), "NOVAC: alamat nol");
        return _balances[account];
    }

    function ownerOf(uint256 tokenId) public view returns (address) {
        address tokenOwner = _owners[tokenId];
        require(tokenOwner != address(0), "NOVAC: token tidak ada");
        return tokenOwner;
    }

    function tokenURI(uint256 tokenId) public view returns (string memory) {
        require(_owners[tokenId] != address(0), "NOVAC: token tidak ada");
        return string(abi.encodePacked(baseURI, _toString(tokenId)));
    }

    function approve(address to, uint256 tokenId) public {
        address tokenOwner = ownerOf(tokenId);
        require(
            msg.sender == tokenOwner || _operatorApprovals[tokenOwner][msg.sender],
            "NOVAC: tidak berhak approve"
        );
        _tokenApprovals[tokenId] = to;
        emit Approval(tokenOwner, to, tokenId);
    }

    function getApproved(uint256 tokenId) public view returns (address) {
        require(_owners[tokenId] != address(0), "NOVAC: token tidak ada");
        return _tokenApprovals[tokenId];
    }

    function setApprovalForAll(address operator, bool approved) public {
        require(operator != msg.sender, "NOVAC: operator = sender");
        _operatorApprovals[msg.sender][operator] = approved;
        emit ApprovalForAll(msg.sender, operator, approved);
    }

    function isApprovedForAll(address account, address operator) public view returns (bool) {
        return _operatorApprovals[account][operator];
    }

    function transferFrom(address from, address to, uint256 tokenId) public {
        require(to != address(0), "NOVAC: transfer ke alamat nol");
        address tokenOwner = ownerOf(tokenId);
        require(from == tokenOwner, "NOVAC: from bukan owner");
        require(
            msg.sender == tokenOwner ||
                _tokenApprovals[tokenId] == msg.sender ||
                _operatorApprovals[tokenOwner][msg.sender],
            "NOVAC: tidak berhak transfer"
        );
        unchecked {
            _balances[from] -= 1;
            _balances[to] += 1;
        }
        _owners[tokenId] = to;
        delete _tokenApprovals[tokenId];
        emit Transfer(from, to, tokenId);
    }

    function safeTransferFrom(address from, address to, uint256 tokenId) public {
        transferFrom(from, to, tokenId);
    }

    function safeTransferFrom(address from, address to, uint256 tokenId, bytes calldata) public {
        transferFrom(from, to, tokenId);
    }

    function supportsInterface(bytes4 interfaceId) public pure returns (bool) {
        return
            interfaceId == 0x01ffc9a7 || // ERC165
            interfaceId == 0x80ac58cd || // ERC721
            interfaceId == 0x5b5e139f; // ERC721Metadata
    }

    function _toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) return "0";
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }
}
