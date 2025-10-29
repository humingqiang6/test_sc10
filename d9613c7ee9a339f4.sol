// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义事件
    event ValueUpdated(address indexed user, uint256 oldValue, uint256 newValue, uint256 timestamp);
    event UserAction(address indexed user, string action, uint256 value);
    event ContractInitialized(address indexed deployer, uint256 initialSupply);
    
    uint256 public storedValue;
    string public contractName;
    
    constructor(uint256 initialSupply, string memory name) {
        storedValue = initialSupply;
        contractName = name;
        
        // 在构造函数中触发事件
        emit ContractInitialized(msg.sender, initialSupply);
        emit ValueUpdated(msg.sender, 0, initialSupply, block.timestamp);
        emit UserAction(msg.sender, "CONTRACT_DEPLOY", initialSupply);
    }
    
    // 更新值的函数，会触发事件
    function updateValue(uint256 newValue) public {
        uint256 previousValue = storedValue;
        storedValue = newValue;
        
        // 触发事件
        emit ValueUpdated(msg.sender, previousValue, newValue, block.timestamp);
        emit UserAction(msg.sender, "VALUE_UPDATE", newValue);
    }
    
    // 执行操作的函数，会触发事件
    function performAction(string memory action) public {
        emit UserAction(msg.sender, action, storedValue);
        emit ValueUpdated(msg.sender, storedValue, storedValue, block.timestamp);
    }
    
    // 获取当前值的函数
    function getValue() public view returns (uint256) {
        return storedValue;
    }
    
    // 获取合约名称的函数
    function getName() public view returns (string memory) {
        return contractName;
    }
}