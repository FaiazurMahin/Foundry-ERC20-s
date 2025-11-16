// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

//https://eips.ethereum.org/EIPS/eip-20

contract ManualToken {
    mapping(address => uint256) private sBalances; //my_Address -> 10 tokens

    function name() public pure returns (string memory) {
        return "Manual Token";
    }

    function decimals() public pure returns (uint8) {
        return 18;
    }

    function totalSupply() public pure returns (uint256) {
        return 100 ether; //100000000000000000000
    }

    function balanceOf(address _owner) public view returns (uint256 balance) {
        return sBalances[_owner];
    }

    function transfer(address _to, uint256 _value) public {
        uint256 previousBalances = balanceOf(msg.sender) + balanceOf(_to);
        sBalances[msg.sender] -= _value;
        sBalances[_to] += _value;
        require(balanceOf(msg.sender) + balanceOf(_to) == previousBalances);
    }
}
