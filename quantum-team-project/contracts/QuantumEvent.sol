// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title QuantumEvent
/// @notice Eğitim amaçlı, tek etkinlik için kapasite sınırlı kayıt ve giriş kontrolü.
contract QuantumEvent {
    string public eventName;
    uint256 public immutable capacity;
    address public immutable officer;
    uint256 public totalRegistrations;

    struct Participant {
        string nickname;
        bool registered;
        bool checkedIn;
    }

    mapping(address => Participant) private participants;

    event ParticipantRegistered(address indexed participant, string nickname);
    event ParticipantCheckedIn(address indexed participant, address indexed officer);

    error EmptyNickname();
    error AlreadyRegistered();
    error EventFull();
    error NotOfficer();
    error NotRegistered();
    error AlreadyCheckedIn();

    constructor(string memory _eventName, uint256 _capacity) {
        require(bytes(_eventName).length > 0, "Event name required");
        require(_capacity > 0, "Capacity must be positive");
        eventName = _eventName;
        capacity = _capacity;
        officer = msg.sender;
    }

    function register(string calldata nickname) external {
        if (bytes(nickname).length == 0) revert EmptyNickname();
        if (participants[msg.sender].registered) revert AlreadyRegistered();
        if (totalRegistrations >= capacity) revert EventFull();

        participants[msg.sender] = Participant({
            nickname: nickname,
            registered: true,
            checkedIn: false
        });
        totalRegistrations += 1;
        emit ParticipantRegistered(msg.sender, nickname);
    }

    function checkIn(address participant) external {
        if (msg.sender != officer) revert NotOfficer();
        if (!participants[participant].registered) revert NotRegistered();
        if (participants[participant].checkedIn) revert AlreadyCheckedIn();

        participants[participant].checkedIn = true;
        emit ParticipantCheckedIn(participant, msg.sender);
    }

    function getParticipant(address participant)
        external
        view
        returns (string memory nickname, bool registered, bool checkedIn)
    {
        Participant memory p = participants[participant];
        return (p.nickname, p.registered, p.checkedIn);
    }
}
