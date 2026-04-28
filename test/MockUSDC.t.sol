// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/mocks/MockUSDC.sol";

contract MockUSDCTest is Test {
    MockUSDC public usdc;
    address public alice = makeAddr("alice");
    address public bob = makeAddr("bob");

    function setUp() public {
        usdc = new MockUSDC();
        usdc.mint(alice, 1000 * 10**6); // mint 1000 USDC to alice
    }

    function test_AliceHasBalance() public view {
        assertEq(usdc.balanceOf(alice), 1000 * 10**6);
    }

    function test_AliceCanTransferToBob() public {
        vm.prank(alice); // next call is FROM alice
        usdc.transfer(bob, 100 * 10**6);
        assertEq(usdc.balanceOf(bob), 100 * 10**6);
    }
}