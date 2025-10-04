// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/// @title Employee Management Contract
/// @notice Stores employee name, position, and rate (e.g., hourly rate)
contract EmployeeManagement {
    address public owner;
    uint256 private nextEmployeeId = 1;

    struct Employee {
        uint256 id;
        string name;
        string position;
        uint256 rate; // salary or hourly rate in wei (you can treat as PHP or USD in app logic)
        bool active;
    }

    mapping(uint256 => Employee) private employees;

    event EmployeeAdded(uint256 employeeId, string name, string position, uint256 rate);
    event EmployeeUpdated(uint256 employeeId, string name, string position, uint256 rate);
    event EmployeeStatusChanged(uint256 employeeId, bool active);

    modifier onlyOwner() {
        require(msg.sender == owner, "only owner can call");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    /// @notice Add a new employee
    function addEmployee(string calldata name, string calldata position, uint256 rate)
        external
        onlyOwner
        returns (uint256)
    {
        uint256 id = nextEmployeeId++;
        employees[id] = Employee({
            id: id,
            name: name,
            position: position,
            rate: rate,
            active: true
        });
        emit EmployeeAdded(id, name, position, rate);
        return id;
    }

    /// @notice Update employee details
    function updateEmployee(uint256 employeeId, string calldata name, string calldata position, uint256 rate)
        external
        onlyOwner
    {
        require(employees[employeeId].id != 0, "employee not found");

        employees[employeeId].name = name;
        employees[employeeId].position = position;
        employees[employeeId].rate = rate;

        emit EmployeeUpdated(employeeId, name, position, rate);
    }

    /// @notice Enable or disable employee
    function changeEmployeeStatus(uint256 employeeId, bool active) external onlyOwner {
        require(employees[employeeId].id != 0, "employee not found");

        employees[employeeId].active = active;
        emit EmployeeStatusChanged(employeeId, active);
    }

    /// @notice Get employee details
    function getEmployee(uint256 employeeId)
        external
        view
        returns (uint256 id, string memory name, string memory position, uint256 rate, bool active)
    {
        require(employees[employeeId].id != 0, "employee not found");
        Employee storage e = employees[employeeId];
        return (e.id, e.name, e.position, e.rate, e.active);
    }

    /// @notice Total employees added
    function totalEmployees() external view returns (uint256) {
        return nextEmployeeId - 1;
    }
}