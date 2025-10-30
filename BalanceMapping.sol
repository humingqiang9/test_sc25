// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceMapping {
    // Mapping para almacenar el balance de cada dirección
    mapping(address => uint256) private balances;

    // Función para obtener el balance de una dirección
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }

    // Función para establecer el balance de una dirección (solo para propósitos de ejemplo)
    function setBalance(address _account, uint256 _amount) public {
        balances[_account] = _amount;
    }

    // Función para incrementar el balance
    function addBalance(address _account, uint256 _amount) public {
        balances[_account] += _amount;
    }
}