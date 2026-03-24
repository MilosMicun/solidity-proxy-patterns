// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {
    LogicContract,
    CallContract,
    DelegatecallContract,
    StorageCollisionLogic,
    StorageCollisionContract
} from "../../src/delegatecall/DelegatecallBasics.sol";

contract DelegatecallBasicsTest is Test {
    LogicContract logic;
    CallContract callContract;
    DelegatecallContract delegatecallContract;
    StorageCollisionLogic collisionLogic;
    StorageCollisionContract collisionContract;

    function setUp() public {
        logic = new LogicContract();
        callContract = new CallContract();
        delegatecallContract = new DelegatecallContract();
        collisionLogic = new StorageCollisionLogic();
        collisionContract = new StorageCollisionContract();
    }

    function test_SetNumberViaCall_UpdatesLogicContractOnly() public {
        (bool success,) = callContract.setNumberViaCall(address(logic), 10);
        assertTrue(success);
        assertEq(logic.number(), 10);
        assertEq(callContract.number(), 0);
    }

    function test_SetNumberViaDelegatecall_UpdatesDelegatecallContractOnly() public {
        (bool success,) = delegatecallContract.setNumberViaDelegatecall(address(logic), 10);
        assertTrue(success);
        assertEq(logic.number(), 0);
        assertEq(delegatecallContract.number(), 10);
    }

    function test_Delegatecall_StorageCollision_OverwritesOwner() public {
        collisionContract.setNumberViaDelegatecall(address(collisionLogic), 10);

        assertEq(collisionContract.owner(), address(uint160(10)));
    }
}
