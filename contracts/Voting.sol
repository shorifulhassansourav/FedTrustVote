// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Registration.sol";
import "./Verifier.sol";

contract Voting {

    Registration public registry;
    Groth16Verifier public verifier;

    struct Vote {
        bytes encryptedVote;
        bytes32 credentialHash;
    }

    Vote[] private votes;

    event VoteCast(uint256 indexed voteId, bytes32 indexed credentialHash);

    constructor(address registryAddress, address verifierAddress) {
        registry = Registration(registryAddress);
        verifier = Groth16Verifier(verifierAddress);
    }

    function submitVote(
        bytes calldata encryptedVote,
        bytes32 credentialHash,
        uint[2] calldata proofA,
        uint[2][2] calldata proofB,
        uint[2] calldata proofC
    ) external {

        require(
            registry.isValid(credentialHash),
            "Invalid or used credential"
        );

        require(
            verifier.verifyProof(
                proofA,
                proofB,
                proofC
            ),
            "Invalid ZKP"
        );

        votes.push(Vote(encryptedVote, credentialHash));
        registry.markUsed(credentialHash);

        emit VoteCast(votes.length - 1, credentialHash);
    }

    function getVotesCount() external view returns (uint256) {
        return votes.length;
    }
}
