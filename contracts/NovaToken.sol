// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title Novacronos Token (NOVA)
/// @notice ERC-20 sederhana, self-contained (tanpa dependensi eksternal).
/// @dev 1.000.000 NOVA dicetak ke deployer saat deploy. Dibuat untuk portofolio
///      freelance bos (novacronos) — Sepolia testnet, bukan mainnet.
contract NovaToken {
    string public name = "Novacronos Token";
    string public symbol = "NOVA";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        totalSupply = 1_000_000 * 10 ** uint256(decimals);
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function transfer(address to, uint256 value) public returns (bool) {
        require(to != address(0), "NOVA: transfer ke alamat nol");
        require(balanceOf[msg.sender] >= value, "NOVA: saldo kurang");
        unchecked {
            balanceOf[msg.sender] -= value;
            balanceOf[to] += value;
        }
        emit Transfer(msg.sender, to, value);
        return true;
    }

    function approve(address spender, uint256 value) public returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        require(to != address(0), "NOVA: transfer ke alamat nol");
        require(balanceOf[from] >= value, "NOVA: saldo kurang");
        require(allowance[from][msg.sender] >= value, "NOVA: allowance kurang");
        unchecked {
            allowance[from][msg.sender] -= value;
            balanceOf[from] -= value;
            balanceOf[to] += value;
        }
        emit Transfer(from, to, value);
        return true;
    }
}
