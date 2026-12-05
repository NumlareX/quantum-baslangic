// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract QuantumEventV2 {
    string public eventName = "Quantum Teknoloji Zirvesi";
    uint256 public constant capacity = 3;
    uint256 public totalRegistrations;
    mapping(address => string) public nicknames;
    mapping(address => bool) public registered;
    function register(string calldata nickname) external {
        require(bytes(nickname).length > 0, "EmptyNickname");
        require(!registered[msg.sender], "AlreadyRegistered");
        require(totalRegistrations < capacity, "EventFull");
        nicknames[msg.sender] = nickname;
        registered[msg.sender] = true;
        totalRegistrations++;
    }
}
