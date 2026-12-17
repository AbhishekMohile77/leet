class Solution:
    def reverse(self, x: int) -> int:
        is_negv=False
        if x<0:
            is_negv=True
            x=x*-1

        rev=0
        while x>0:
            temp=x%10
            rev = (rev*10) + (temp%10)
            if rev>2**31-1:
                    return 0
            x = x//10
        
        return rev*-1 if is_negv else rev