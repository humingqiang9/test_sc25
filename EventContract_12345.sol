// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(
        address indexed sender,
        uint256 oldValue,
        uint256 newValue,
        string message
    );
    
    event UserRegistered(
        address indexed user,
        string name,
        uint256 timestamp
    );
    
    uint256 public value;
    mapping(address => string) public userNames;
    
    constructor() {
        value = 0;
    }
    
    // 修改值并触发事件
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue, "Value updated");
    }
    
    // 注册用户并触发事件
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        
        // 触发UserRegistered事件
        emit UserRegistered(msg.sender, _name, block.timestamp);
    }
}