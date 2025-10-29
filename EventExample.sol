// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
        emit LogMessage("Contract deployed", block.timestamp);
    }
    
    // 函数用于更改值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit LogMessage("Value updated", block.timestamp);
    }
    
    // 函数用于模拟转账并触发Transfer事件
    function makeTransfer(address to, uint256 amount) public {
        // 这里只是模拟转账，不实际转移资金
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer executed", block.timestamp);
    }
    
    // 辅助函数：获取当前时间戳
    function getCurrentTime() public view returns (uint256) {
        return block.timestamp;
    }
}