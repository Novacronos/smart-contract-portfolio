// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Counter {
    uint256 public count;
    address public owner;

    event Incremented(address by, uint256 newCount);

    constructor() {
        owner = msg.sender;
    }

    function increment() public {
        count += 1;
        emit Incremented(msg.sender, count);
    }
}
