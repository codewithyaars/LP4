// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title StudentRegistry
 * @notice A simple smart contract to register students and accept Ether payments.
 * @dev @custom:dev-run-script ./scripts/deploy_student_registry.js
 */
contract StudentRegistry {
    // Structure to store student data
    struct Student {
        string name;
        uint256 age;
    }

    // Array to store multiple students
    Student[] private students;

    // Event to log Ether received
    event ReceivedEther(address indexed sender, uint256 value);

    // Receive function to accept Ether directly
    receive() external payable {
        emit ReceivedEther(msg.sender, msg.value);
    }

    // Fallback function to handle unexpected calls
    fallback() external payable {
        emit ReceivedEther(msg.sender, msg.value);
    }

    // Function to add a new student
    function addStudent(string memory name, uint256 age) public {
        require(bytes(name).length > 0, "Name cannot be empty");
        require(age > 0, "Age must be greater than zero");
        students.push(Student(name, age));
    }

    // Function to get student details by index
    function getStudent(uint256 index) public view returns (string memory, uint256) {
        require(index < students.length, "Student not found");
        Student memory student = students[index];
        return (student.name, student.age);
    }

    // Function to get total number of students
    function getStudentCount() public view returns (uint256) {
        return students.length;
    }
}
