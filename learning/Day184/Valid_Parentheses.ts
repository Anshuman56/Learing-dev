/* 20. Valid Parentheses
Solved
Easy
Topics
premium lock icon
Companies
Hint
Given a string s containing just the characters '(', ')', '{', '}', '[' and ']', determine if the input string is valid.

An input string is valid if:

Open brackets must be closed by the same type of brackets.
Open brackets must be closed in the correct order.
Every close bracket has a corresponding open bracket of the same type.
 

Example 1:

Input: s = "()"

Output: true

Example 2:

Input: s = "()[]{}"

Output: true

Example 3:

Input: s = "(]"

Output: false

Example 4:

Input: s = "([])"

Output: true

Example 5:

Input: s = "([)]"

Output: false

 */

function isValid(s: string): boolean {
  const arr = [];
  for (let char of s) {
    if (char === "[" || char === "{" || char === "(") arr.push(char);
    else {
      if (arr.length === 0) return false;
      let last = arr[arr.length - 1];
      if (
        (char === "}" && last !== "{") ||
        (char === "]" && last !== "[") ||
        (char === ")" && last !== "(")
      )
        return false;
      arr.pop();
    }
  }
  return arr.length === 0;
}
