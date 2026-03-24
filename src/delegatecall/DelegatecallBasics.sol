// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract LogicContract {
    uint256 public number;

    function setNumber(uint256 _number) external {
        number = _number;
    }
}

contract CallContract {
    uint256 public number;

    function setNumberViaCall(address _logic, uint256 _number) external returns (bool success, bytes memory data) {
        (success, data) = _logic.call(abi.encodeWithSignature("setNumber(uint256)", _number));
    }
}

contract DelegatecallContract {
    uint256 public number;

    function setNumberViaDelegatecall(address _logic, uint256 _number)
        external
        returns (bool success, bytes memory data)
    {
        (success, data) = _logic.delegatecall(abi.encodeWithSignature("setNumber(uint256)", _number));
    }
}

contract StorageCollisionLogic {
    uint256 public number;

    function setNumber(uint256 _number) external {
        number = _number;
    }
}

contract StorageCollisionContract {
    address public owner;

    function setNumberViaDelegatecall(address _logic, uint256 _number) external {
        (bool success,) = _logic.delegatecall(abi.encodeWithSignature("setNumber(uint256)", _number));
        require(success, "delegatecall failed");
    }
}
