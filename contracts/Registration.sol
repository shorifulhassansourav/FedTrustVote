// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Registration {

    address public admin;

    mapping(bytes32 => bool) public registered;
    mapping(bytes32 => bool) public used;

    event CredentialRegistered(bytes32 credentialHash);
    event CredentialUsed(bytes32 credentialHash);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not allowed");
        _;
    }

    constructor(){
        admin = msg.sender;
    }

    function registerCredential(bytes32 credentialHash)
        external
        onlyAdmin
    {
        require(!registered[credentialHash], "Already registered");
        registered[credentialHash] = true;
        emit CredentialRegistered(credentialHash);
    }

    function markUsed(bytes32 credentialHash)
        external
    {
        require(registered[credentialHash], "Not registered");
        require(!used[credentialHash], "Already used");

        used[credentialHash] = true;
        emit CredentialUsed(credentialHash);
    }

    function isValid(bytes32 credentialHash)
        external
        view
        returns (bool)
    {
        return registered[credentialHash] && !used[credentialHash];
    }
}
