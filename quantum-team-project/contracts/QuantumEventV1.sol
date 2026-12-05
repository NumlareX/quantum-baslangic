// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract QuantumEventV1 {
    string public eventName = "Quantum Teknoloji Zirvesi";
    mapping(address => string) public nicknames;
    function register(string calldata nickname) external {
        nicknames[msg.sender] = nickname;
    }
}
