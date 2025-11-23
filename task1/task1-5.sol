// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract BinarySearch {
    
    function binSearch(uint256[] memory arr, uint256 target) public pure  returns (uint256 ){
        uint256 left = 0;
        uint256 right = arr.length;

        while(left < right){
            uint256 mid = left + (right-left)/2;
            if (arr[mid] == target){
                return mid;
            }else if (arr[mid] < target) {
                left = mid +1;
            }else {
                right = mid;
            }
        }
        return type(uint256).max;
    }

}