// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20; // Use a recent Solidity version

import "@openzeppelin/contracts/token/ERC20/ERC20.sol"; // Import the standard
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Capped.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract MyToken is ERC20, Ownable, ERC20Capped, ERC20Permit, ERC20Burnable {
    
    constructor(uint256 initialSupply, uint256 cap) 
    ERC20("Test Coin Token", "TCT") 
    ERC20Capped(cap * (10 ** decimals()))
    ERC20Permit("Test Coin Token")
    Ownable(msg.sender){
        _mint(msg.sender, initialSupply * (10 ** decimals()));
    }
    
    // Override the ERC20 _update function
    function _update(address from, address to, uint256 value) internal override(ERC20, ERC20Capped) {
        super._update(from, to, value);
    }
}