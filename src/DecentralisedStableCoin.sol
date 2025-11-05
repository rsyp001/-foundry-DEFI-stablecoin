//SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

/*@title:DecentralisedStableCoin
 *@author:RSYP
 *Collateral:Exogenous(ETH&BTC)
 *Minting:Algorithmic(PEER-TO-PEER)
 *Relative Stability:Pegged to USD
 *
 * This is the Contract meant to be governed by DSCEngine. This contract is just the implementation of ERC20 of our Stablecoin
 */

import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract DecentralisedStableCoin is Ownable, ERC20Burnable {
    error DecentralisedStableCoin_MustBeMoreThanZero();
    error DecentralisedStableCoin_BurnAmountExceedsBalance();

    constructor() ERC20Burnable("Decentralised Stable Coin", "DSC") {}

    function burn(uint256 amount)public override onlyOwner{
        uint balance = balanceOf(msg.sender);
        if(amount <=0){
            revert
        }
    }
}
