// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Voting {
    mapping(address => uint) public votes;
    address[] public voteArr;

    function vote(address user) external returns (bool) {
        if (votes[user] == 0) {
            voteArr.push(user);
            votes[user] = 1;
        } else {
            votes[user] += 1;
        }
        return true;
    }

    function getVotes(address user) external view returns (uint) {
        return votes[user];
    }

    function resetVotes() external {
        uint len = voteArr.length;
        for (uint i = 0; i < len; i++) {
            votes[voteArr[i]] = 0;
        }
        delete voteArr;
    }

    function reverseString(
        string memory n
    ) public pure returns (string memory) {
        bytes memory bn = bytes(n);
        if (bn.length == 0) {
            return n;
        }
        uint left = 0;
        uint right = bn.length - 1;
        while (left < right) {
            bytes1 temp = bn[left];
            bn[left] = bn[right];
            bn[right] = temp;

            left++;
            right--;
        }
        return string(bn);
    }

    function romanToInt(string memory n) public pure returns (uint256) {
        bytes memory bn = bytes(n);
        uint256 len = bn.length;
        if (len == 0) {
            return 0;
        }
        uint256 total = 0;
        for (uint256 i = 0; i < len; i++) {
            uint256 v = romaToVal(bn[i]);
            if (i < len - 1 && v < romaToVal(bn[i + 1])) {
                total -= v;
            } else {
                total += v;
            }
        }
        return total;
    }
    function romaToVal(bytes1 n) internal pure returns (uint256) {
        if (n == "I") return 1;
        if (n == "V") return 5;
        if (n == "X") return 10;
        if (n == "L") return 50;
        if (n == "C") return 100;
        if (n == "D") return 500;
        if (n == "M") return 1000;
        revert("Invalid Roman Character");
    }
    function intToRoman(uint256 num) public pure returns (string memory) {
        require(num >= 1 && num <= 3999, "Input must be in [1, 3999]");
        bytes memory result = "";
        // 数值数组（降序）
        uint16[13] memory values = [
            1000,
            900,
            500,
            400,
            100,
            90,
            50,
            40,
            10,
            9,
            5,
            4,
            1
        ];
        bytes[13] memory symbols = [
            bytes("M"),
            bytes("CM"),
            bytes("D"),
            bytes("CD"),
            bytes("C"),
            bytes("XC"),
            bytes("L"),
            bytes("XL"),
            bytes("X"),
            bytes("IX"),
            bytes("V"),
            bytes("IV"),
            bytes("I")
        ];
        for (uint256 i = 0; i < 13; i++) {
            while (num >= values[i]) {
                result = abi.encodePacked(result, symbols[i]);
                num -= values[i];
            }
            if (num == 0) break;
        }

        return string(result);
    }
    function mergeSortedArray(
        int256[] calldata arr1,
        int256[] calldata arr2
    ) public pure returns (int256[] memory) {
        uint256 len1 = arr1.length;
        uint256 len2 = arr2.length;
        if (len1 == 0) {
            return arr2;
        }
        if (len2 == 0) {
            return arr1;
        }
        uint256 index1 = 0;
        uint256 index2 = 0;
        uint256 index3 = 0;
        int256[] memory result = new int256[](len1 + len2);
        while (index1 < len1 && index2 < len2) {
            if (arr1[index1] < arr2[index2]) {
                result[index3] = arr1[index1];
                index1++;
            } else {
                result[index3] = arr2[index2];
                index2++;
            }
            index3++;
        }
        if (index1 < len1) {
            while (index1 < len1) {
                result[index3] = arr1[index1];
                index1++;
                index3++;
            }
        }
        if (index2 < len2) {
            while (index2 < len2) {
                result[index3] = arr2[index2];
                index2++;
                index3++;
            }
        }

        return result;
    }

    function binarySearch(
        uint256[] calldata arr,
        uint value
    ) public pure returns (uint256, bool) {
        uint256 len = arr.length;
        if (len == 0) {
            return (0, false);
        }
        uint256 left = 0;
        uint256 right = len - 1;
        while (left <= right) {
            uint256 mid = left + (right - left) / 2;
            if (arr[mid] == value) {
                return (mid, true);
            } else if (arr[mid] > value) {
                right = mid - 1;
            } else {
                left = mid + 1;
            }
        }
        return (0, false);
    }
}
