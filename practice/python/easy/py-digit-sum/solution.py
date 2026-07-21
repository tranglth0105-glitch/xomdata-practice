# Xom Data · Sum of digits in the code
# Problem: https://xomdata.com/practice/py-digit-sum
# Solved: 2026-07-21

def digit_sum(number):
    s = 0
    for i in str(number):
        s += int(i)
    return s
    pass
