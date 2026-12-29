# Definition for a binary tree node.
# class TreeNode:
#     def __init__(self, val=0, left=None, right=None):
#         self.val = val
#         self.left = left
#         self.right = right
class Solution:
    def isSymmetric(self, root: TreeNode | None) -> bool:

        def Symm(p, q):

            if p is None and q is None:
                return True
            
            if p is None or q is None:
                return False
            
            res = p.val==q.val and Symm(p.left,q.right) and Symm(p.right,q.left)
            return res

        return Symm(root.left, root.right)

