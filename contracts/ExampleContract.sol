// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title 示例合约
 * @author Solidity 学习者
 * @notice 这是一个用于学习的示例合约，展示了基本的 Solidity 语法
 */
contract ExampleContract {
    // ============ 状态变量 ============
    
    address public owner;
    uint256 public count;
    string public name;
    
    mapping(address => uint256) public balances;
    address[] public users;
    
    // ============ 事件 ============
    
    event CountUpdated(uint256 oldCount, uint256 newCount);
    event UserAdded(address indexed user, uint256 balance);
    
    // ============ 修饰符 ============
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    modifier validAddress(address _addr) {
        require(_addr != address(0), "Invalid address");
        _;
    }
    
    // ============ 构造函数 ============
    
    constructor(string memory _name) {
        owner = msg.sender;
        name = _name;
        count = 0;
    }
    
    // ============ 函数 ============
    
    /**
     * @notice 增加计数
     * @dev 任何人都可以调用此函数
     */
    function increment() public {
        uint256 oldCount = count;
        count++;
        emit CountUpdated(oldCount, count);
    }
    
    /**
     * @notice 设置名称（仅所有者）
     * @param _name 新名称
     */
    function setName(string memory _name) public onlyOwner {
        name = _name;
    }
    
    /**
     * @notice 添加用户
     * @param _user 用户地址
     * @param _balance 初始余额
     */
    function addUser(address _user, uint256 _balance) 
        public 
        onlyOwner 
        validAddress(_user) 
    {
        require(balances[_user] == 0, "User already exists");
        balances[_user] = _balance;
        users.push(_user);
        emit UserAdded(_user, _balance);
    }
    
    /**
     * @notice 获取用户数量
     * @return 用户总数
     */
    function getUserCount() public view returns (uint256) {
        return users.length;
    }
    
    /**
     * @notice 获取合约余额
     * @return 合约的以太币余额
     */
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    /**
     * @notice 接收以太币
     */
    receive() external payable {
        // 接收纯以太币转账
    }
    
    /**
     * @notice 回退函数
     */
    fallback() external payable {
        // 处理未知函数调用
    }
}

