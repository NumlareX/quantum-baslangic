// Bu dosyayı config.js adıyla kopyalayıp kendi Sepolia sözleşme bilgilerinizi girin.
// Gizli anahtar, mnemonic veya seed BURAYA YAZILMAZ.
window.QUANTUM_CONFIG = {
  CHAIN_ID_HEX: "0xaa36a7", // Ethereum Sepolia
  CONTRACT_ADDRESS: "0x0000000000000000000000000000000000000000",
  ABI: [
    "function eventName() view returns (string)",
    "function capacity() view returns (uint256)",
    "function totalRegistrations() view returns (uint256)",
    "function officer() view returns (address)",
    "function register(string nickname)",
    "function checkIn(address participant)",
    "function getParticipant(address participant) view returns (string nickname, bool registered, bool checkedIn)",
    "event ParticipantRegistered(address indexed participant, string nickname)",
    "event ParticipantCheckedIn(address indexed participant, address indexed officer)"
  ]
};
