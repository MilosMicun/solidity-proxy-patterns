// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Implementation} from "../../src/proxy/Implementation.sol";
import {Proxy} from "../../src/proxy/Proxy.sol";

contract ProxyTest is Test {
    Implementation implementation;
    Proxy proxy;

    function setUp() public {
        implementation = new Implementation();
        proxy = new Proxy(address(implementation));
    }

    function testProxyDelegatecallUpdatesProxyStorage() public {
        Implementation proxyAsImplementation = Implementation(address(proxy));
        proxyAsImplementation.setValue(42);

        uint256 storedValue = proxy.value();
        assertEq(storedValue, 42);
    }

    function testDirectCallVsProxyCall() public {
        implementation.setValue(10);
        assertEq(implementation.value(), 10);
        assertEq(proxy.value(), 0);

        Implementation proxyAsImplementation = Implementation(address(proxy));
        proxyAsImplementation.setValue(42);

        assertEq(implementation.value(), 10);
        assertEq(proxy.value(), 42);
    }
}
