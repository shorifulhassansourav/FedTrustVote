// SPDX-License-Identifier: GPL-3.0

/*
    Copyright 2021 0KIMS association.

    This file is generated with [snarkJS](https://github.com/iden3/snarkjs).

    ZKP Verifier adapted for Solidity >=0.8 compatibility:
    - Changed zero-length public input array uint[0] to dynamic uint[].
*/

pragma solidity >=0.7.0 <0.9.0;

contract Groth16Verifier {

    // Scalar field size
    uint256 constant r =
        21888242871839275222246405745257275088548364400416034343698204186575808495617;

    // Base field size
    uint256 constant q =
        21888242871839275222246405745257275088696311157297823662689037894645226208583;

    // Verifying Key

    uint256 constant alphax  = 15675416068940881546455959641427695144457919133355652016617887175681960928268;
    uint256 constant alphay  = 6080654047737191107982171248649498926296948007620922704167593598358030452194;

    uint256 constant betax1  = 18523870282171174945248658653150133762338673161183957838051912288979448621493;
    uint256 constant betax2  = 19348435857697921910200780458201616871897048139094123205115042893411699520374;
    uint256 constant betay1  = 2686971933490076542258512708956840358807711667759164332917761248185595599945;
    uint256 constant betay2  = 17953801353584924858934157395299228350103952906385202437104794822944251976242;

    uint256 constant gammax1 = 11559732032986387107991004021392285783925812861821192530917403151452391805634;
    uint256 constant gammax2 = 10857046999023057135944570762232829481370756359578518086990519993285655852781;
    uint256 constant gammay1 = 4082367875863433681332203403145435568316851327593401208105741076214120093531;
    uint256 constant gammay2 = 8495653923123431417604973247489272438418190587263600148770280649306958101930;

    uint256 constant deltax1 = 15389393536498623213595879616474698333446797051338414067186313888866337359360;
    uint256 constant deltax2 = 17867493533522185699867324670640164604295015264545153308331134999105025999365;
    uint256 constant deltay1 = 3296581196759050595058741894512170429249921023488726241263587938998433153735;
    uint256 constant deltay2 = 11384239008707342234628344929593682490312481338715661587777126249371332909808;

    uint256 constant IC0x = 18726609059730544027235731430852884168672554464514187182599235182275437422579;
    uint256 constant IC0y = 5756366937636833638611716983523490254267900231658093107107376561548459778281;

    uint16 constant pVk = 0;
    uint16 constant pPairing = 128;
    uint16 constant pLastMem = 896;

    /**
     * Groth16 verification function
     * NOTE: publicSignals is a dynamic array to support circuits with zero inputs.
     */
    function verifyProof(
    uint[2] calldata _pA,
    uint[2][2] calldata _pB,
    uint[2] calldata _pC
) public view returns (bool)
 {

        assembly {

            function checkField(v) {
                if iszero(lt(v, r)) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }

            function g1_mulAccC(pR, x, y, s) {
                let success
                let mIn := mload(0x40)

                mstore(mIn, x)
                mstore(add(mIn, 32), y)
                mstore(add(mIn, 64), s)

                success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }

                mstore(add(mIn, 64), mload(pR))
                mstore(add(mIn, 96), mload(add(pR, 32)))

                success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)

                if iszero(success) {
                    mstore(0, 0)
                    return(0, 0x20)
                }
            }

            function checkPairing(pA, pB, pC, pubSignals, pMem) -> isOk {

                let _pPairing := add(pMem, pPairing)
                let _pVk := add(pMem, pVk)

                mstore(_pVk, IC0x)
                mstore(add(_pVk, 32), IC0y)

                // -A
                mstore(_pPairing, calldataload(pA))
                mstore(add(_pPairing, 32), mod(sub(q, calldataload(add(pA, 32))), q))

                // B
                mstore(add(_pPairing, 64), calldataload(pB))
                mstore(add(_pPairing, 96), calldataload(add(pB, 32)))
                mstore(add(_pPairing, 128), calldataload(add(pB, 64)))
                mstore(add(_pPairing, 160), calldataload(add(pB, 96)))

                // alpha1
                mstore(add(_pPairing, 192), alphax)
                mstore(add(_pPairing, 224), alphay)

                // beta2
                mstore(add(_pPairing, 256), betax1)
                mstore(add(_pPairing, 288), betax2)
                mstore(add(_pPairing, 320), betay1)
                mstore(add(_pPairing, 352), betay2)

                // vk_x
                mstore(add(_pPairing, 384), mload(add(pMem, pVk)))
                mstore(add(_pPairing, 416), mload(add(pMem, add(pVk, 32))))

                // gamma2
                mstore(add(_pPairing, 448), gammax1)
                mstore(add(_pPairing, 480), gammax2)
                mstore(add(_pPairing, 512), gammay1)
                mstore(add(_pPairing, 544), gammay2)

                // C
                mstore(add(_pPairing, 576), calldataload(pC))
                mstore(add(_pPairing, 608), calldataload(add(pC, 32)))

                // delta2
                mstore(add(_pPairing, 640), deltax1)
                mstore(add(_pPairing, 672), deltax2)
                mstore(add(_pPairing, 704), deltay1)
                mstore(add(_pPairing, 736), deltay2)

                let success := staticcall(
                    sub(gas(), 2000),
                    8,
                    _pPairing,
                    768,
                    _pPairing,
                    0x20
                )

                isOk := and(success, mload(_pPairing))
            }

            let pMem := mload(0x40)
            mstore(0x40, add(pMem, pLastMem))

            let isValid := checkPairing(
                _pA,
                _pB,
                _pC,
                0,
                pMem
            )

            mstore(0, isValid)
            return(0, 0x20)
        }
    }
}
