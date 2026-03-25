// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract MinimalProxyFactory {
    address public implementation;

    constructor(address _implementation) {
        implementation = _implementation;
    }

    function clone() external returns (address instance) {
        address impl = implementation;
        assembly {
            mstore(0x00, 0x3d602d80600a3d3981f3)
            mstore(0x14, shl(0x60, impl))
            mstore(0x28, 0x5af43d82803e903d91602b57fd5bf3)
            instance := create(0, 0x09, 0x37)
        }
    }
}
