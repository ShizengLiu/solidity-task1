// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// 合并两个有序数组 (Merge Sorted Array)
// 题目描述：将两个有序数组合并为一个有序数组。

contract MergeSortedArray {

    function sortArray(uint256[] memory arr1,uint256[] memory arr2) public pure returns (uint[] memory){
        uint256 length1 = arr1.length;
        uint256 length2 = arr2.length;

        uint256[] memory merged = new uint256[](length1 + length2);

        uint256 i =0;
        uint256 j =0;
        uint256 k =0;

        while (i < length1 && j<length2){
            merged[k++] = arr1[i] <= arr2[j]? arr1[i++]:arr2[j++];
        }
        while (i <length1){
            merged[k++] = arr1[i++];
        }

        while(j<length2){
            merged[k++] = arr2[j++];
        }
        return merged;

    }

}