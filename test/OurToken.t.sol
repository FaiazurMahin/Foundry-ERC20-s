// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken private ourToken;
    DeployOurToken private deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");
    uint256 private constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();
        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    }

    function testAllowance() public {
        //Bob approves Alice to spend tokens on her behalf
        uint256 INITIAL_ALLOWANCE = 1000;

        vm.prank(bob);
        ourToken.approve(alice, INITIAL_ALLOWANCE);

        uint256 TRANSFER_AMOUNT = 700;
        vm.prank(alice);
        ourToken.transferFrom(bob, alice, TRANSFER_AMOUNT);

        assertEq(ourToken.balanceOf(alice), TRANSFER_AMOUNT);

        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - TRANSFER_AMOUNT);
    }

    function testTransferFromWithoutApprovalReverts() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transferFrom(alice, bob, 1 ether);
    }

    function testTransferInsufficientBalanceReverts() public {
        uint256 bigAmount = 1_000_000 ether;
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transfer(alice, bigAmount);
    }

    function testApproveZeroAddressReverts() public {
        vm.prank(alice);
        vm.expectRevert();
        ourToken.approve(address(0), 100 ether);
    }
}
