// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// 创建一个名为Voting的合约，包含以下功能：
// 一个mapping来存储候选人的得票数
// 一个vote函数，允许用户投票给某个候选人
// 一个getVotes函数，返回某个候选人的得票数
// 一个resetVotes函数，重置所有候选人的得票数

contract Voting{

    mapping(string => uint) public candidateVotes;
    string[] private candidateList;

    function vote(string memory candidate) public  {
        candidateVotes[candidate]++;

    }

    function getVotes(string memory candidate) public view returns (uint) {
        return candidateVotes[candidate];
    }

    function resetVotes() public {
        // 遍历所有候选人并将他们的得票数重置为0
        for (uint i = 0; i < candidateList.length; i++) {
            candidateVotes[candidateList[i]] = 0;
        }
    }

    
}