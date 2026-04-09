// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {DSCEngine} from "../../src/DSCEngine.sol";
import {HelperConfig} from "../../script/HelperConfig.s.sol";
import {DecentralisedStableCoin} from "../../src/DecentralisedStableCoin.sol";
import {deployDSC} from "../../script/DeployDSC.s.sol";
import {StdInvariant} from "forge-std/StdInvariant.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {HandlerTest} from "./Handler.t.sol";

contract InvariantsTest is StdInvariant, Test {
    DecentralisedStableCoin dsc;
    DSCEngine dsce;
    HelperConfig config;
    deployDSC deployer;
    address weth;
    address wbtc;
    HandlerTest handler;

    function setUp() external {
        deployer = new deployDSC();
        (dsc, dsce, config) = deployer.run();
        (,, weth, wbtc,) = config.activeNetworkConfig();
        // targetContract(address(dsce));

        handler = new HandlerTest(dsce, dsc);

        targetContract(address(handler));
    }

    function invariant_ProtocolMustHaveMoreValueThanTotalSupply() public view {
        uint256 totalSupply = dsc.totalSupply();
        uint256 wethBalance = IERC20(weth).balanceOf(address(dsce));
        uint256 wbtcBalance = IERC20(wbtc).balanceOf(address(dsce));

        uint256 wethValue = dsce.getUSDValue(weth, wethBalance);
        uint256 wbtcValue = dsce.getUSDValue(wbtc, wbtcBalance);

        console.log("Total Supply of DSC:", totalSupply);
        console.log("Total Value of wethValue in Protocol:", wethValue);
        console.log("Total Value of wbtcValue in Protocol:", wbtcValue);
        console.log("Total times mint is called:", handler.timesMintIsCalled());

        assert(wethValue + wbtcValue >= totalSupply);
    }

    function invariant_getterShouldNotRevert() public view {
        dsce.getAdditionalFeedPrecision();
        dsce.getLiquidationBonus();
        dsce.getLiquidationThreshold();
        dsce.getCollateralTokens();
        dsce.getDsc();
    }
}
