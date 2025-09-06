//SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import './tokenContract.sol';



contract SavingsDapp {

    address private immutable _TARGET;

    mapping(address => uint) public ERC20Holdings;
    mapping(address => uint) public savedERC20;

    constructor(address _tokenAddress){
        _TARGET = _tokenAddress;
    }

    function checkBalance() external view returns(uint256){
        uint256 userBalance = IERC20(_TARGET).balanceOf(msg.sender);
        return userBalance;
    }


    function depositERC20(uint256 _amount) external {
        uint256 userBalance = IERC20(_TARGET).balanceOf(msg.sender);
        
        require(userBalance >= _amount, "You dont have enough ERC20 to save");
        require(IERC20(_TARGET).transferFrom(msg.sender, address(this), _amount));

        ERC20Holdings[msg.sender] += _amount;
    }

    function saveERC20(uint256 _amount) external {
        require(ERC20Holdings[msg.sender] >= _amount, "your holdings cant cover savings");

        savedERC20[msg.sender] += _amount;
    }

    function withdrawERC20(uint256 _amount) external {
        require(ERC20Holdings[msg.sender] >= _amount, "You dont have enough ERC20 to cover this withdrawal");

        IERC20(_TARGET).transfer(address(this),  _amount);
        ERC20Holdings[msg.sender] -= _amount;
    }
}