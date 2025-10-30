// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event UserAction(address indexed user, string action, uint256 amount);

    // 存储一些状态变量
    mapping(address => uint256) public balances;
    uint256 public totalSupply;

    constructor(uint256 initialSupply) {
        totalSupply = initialSupply;
        balances[msg.sender] = initialSupply;
        
        // 在构造函数中触发事件
        emit Transfer(address(0), msg.sender, initialSupply);
        emit LogMessage("Contract deployed", block.timestamp);
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint256 _value) public returns (bool) {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
        emit LogMessage("Transfer executed", block.timestamp);
        
        return true;
    }

    // 触发UserAction事件的函数
    function performAction(string memory action, uint256 amount) public {
        emit UserAction(msg.sender, action, amount);
        emit LogMessage("User action performed", block.timestamp);
    }

    // 一个函数来增加供应量并触发事件
    function mint(uint256 amount) public {
        totalSupply += amount;
        balances[msg.sender] += amount;
        
        emit Transfer(address(0), msg.sender, amount);
        emit LogMessage("Tokens minted", block.timestamp);
    }
}