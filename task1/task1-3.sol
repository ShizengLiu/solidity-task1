// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// 用 solidity 实现整数转罗马数字 
// 题目描述在 https://leetcode.cn/problems/roman-to-integer/description/

contract RomanInteger {


    function getValue(bytes1 key) public pure returns (uint256) {
        if (key == 'I'){
            return 1;
        }else if(key =='V'){
            return 5;
        }else if(key =='X'){
            return 10;
        }else if(key =='L'){
            return 50;
        }else if(key =='C'){
            return 100;
        }else if(key =='D'){
            return 500;
        }else if(key =='M'){
            return 1000;
        }else {
            revert("Invalid Roman numeral");
        }
    }
    

    function changeRomanInteger(string memory str) public pure returns (uint) {
        bytes memory romanBytes = bytes(str);
        uint256 sum = 0;
        for (uint i =0; i<romanBytes.length; i++){
            bytes1 roman = romanBytes[i];
            
            if ( i < romanBytes.length-1) {
                uint256 current = getValue(roman);
                bytes1 romanNext = romanBytes[i+1];
                uint256 next = getValue(romanNext);
                if (current < next) {
                    sum -= current;
                }else{
                    sum += current;
                }
            }else{
                sum += getValue(roman);
            }
            
        }
        return sum;
    }

}

