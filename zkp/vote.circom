pragma circom 2.0.0;

include "circomlib/circuits/poseidon.circom";

template VoteCircuit() {

    signal input credential;
    signal input credentialHash;
    signal input candidate;

    component h = Poseidon(1);
    h.inputs[0] <== credential;
    h.out === credentialHash;

    // force candidate to be 0 or 1
    candidate * (candidate - 1) === 0;
}

component main = VoteCircuit();
