// SPDX-License-Identifier: MIT
// WTF Solidity by 0xAA
pragma solidity ^0.8.30;

import "./IERC20.sol";

// 任务：参考 openzeppelin-contracts/contracts/token/ERC20/IERC20.sol实现一个简单的 ERC20 代币合约。要求：
// 合约包含以下标准 ERC20 功能：
// balanceOf：查询账户余额。done
// transfer：转账。 done
// approve 和 transferFrom：授权和代扣转账。 done
// 使用 event 记录转账和授权操作。 done
// 提供 mint 函数，允许合约所有者增发代币。done
// 提示：
// 使用 mapping 存储账户余额和授权信息。 done
// 使用 event 定义 Transfer 和 Approval 事件。 done
// 部署到sepolia 测试网，导入到自己的钱包

contract SampleERC20 is IERC20 {

    //代币信息
    string public name;
    string public symbol;
    uint8 decimals;
    uint256 public totalSupply;

    //合约所有者
    address public owner;

    //余额映射
    mapping(address => uint256) private _balances;

    //授权映射
    mapping(address => mapping (address => uint256)) private _allowances;

    //事件定义
    // event Transfer(address indexed from, address indexed to , uint256 value);

    // event Approval(address indexed owner, address indexed spender, uint256 value);

    event Mint(address indexed to, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner , "SimpleERC20: only owner can call this function");
        _;
    }

    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ){
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        owner = msg.sender;

        if (_initialSupply >0){
            _mint(msg.sender, _initialSupply);
        }

    }

    //获取地址中的余额
    function balanceOf(address account) external view override returns (uint256){
        return _balances[account];
    }

    //增发代币
    function mint(address account, uint256 value) external onlyOwner {
        _mint(account,value);
    }

    function transfer(address to, uint256 value) external override returns (bool){
        address from = msg.sender;
        require(from != address(0), "SimpleERC20: transfer from the zero address");
        require(to != address(0), "SimpleERC20: transfer to the zero address");

        uint256 fromBalance = _balances[from];
        require(fromBalance >= value, "SimpleERC20: transfer amount exceeds balance");

        unchecked {
            _balances[from] = fromBalance -value;
            _balances[to] += value;
        }

        emit Transfer(from, to, value);
    }

    function allowance(address _owner, address spender) external view override returns (uint256){
        return _allowances[_owner][spender];
    }

    function approve(address spender, uint256 value) external override returns(bool){
        address _owner = msg.sender;
        require(_owner != address(0),"SimpleERC20: approve from the zero address");
        require(spender != address(0),"SimpleERC20: approve to the zero address");

        _allowances[_owner][spender] = value;

        emit Approval(_owner, spender, value);
    }

    function transferFrom(address from, address to ,uint256 value)external override returns(bool){
        address _owner = from;
        address spender = to;
        uint256 currentAllowance = _allowances[_owner][spender];
        if (currentAllowance != type(uint256).max) {
            require(currentAllowance >= value, "SimpleERC20: insufficient allowance");
            unchecked {
                _allowances[_owner][spender] = currentAllowance - value;
            }
        }

        require(from != address(0), "SimpleERC20: transfer from the zero address");
        require(to != address(0), "SimpleERC20: transfer to the zero address");
        
        uint256 fromBalance = _balances[from];
        require(fromBalance >= value, "SimpleERC20: transfer amount exceeds balance");
        
        unchecked {
            _balances[from] = fromBalance - value;
            _balances[to] += value;
        }
        
        emit Transfer(from, to, value);


    }

    function _mint(address account, uint256 value ) internal {
        require (account != address(0), "SimpleERC20: mint to the zero address");
        totalSupply += value;
        unchecked {
            _balances[account] += value;
        }

        emit Transfer(address(0), account, value);

        emit Mint(account, value);

    }

    function _burn(address account, uint256 value) internal {
        require(account != address(0), "SimpleERC20: burn from the zero address");

        uint256 accountBalance = _balances[account];

        require(accountBalance >= value, "SimpleERC20: burn amount exceeds balance");
        unchecked {
            _balances[account] = accountBalance - value;
            totalSupply -= value;
        }

        emit Transfer(account, address(0), value);
    }

    function _approve(address _owner, address spender, uint256 value) internal {
        
    }


    function getTokenInfo() external view returns (
        string memory tokenName,
        string memory tokenSymbol,
        uint8 tokenDecimals,
        uint256 tokenTotalSupply,
        address tokenOwner
    ){
        return (name,symbol,decimals,totalSupply,owner);
    }


    
}