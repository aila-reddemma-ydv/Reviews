'''
Aila Reddemma ->validation for mobile number a) Write a regex pattern to validate Indian mobile numbers:
9876543210
+91-9876543210
b) Implement:
def is_valid_mobile(number: str) -> bool
c) Write 2 pytest unit testing 
One valid case
One invalid case
d) Extend regex to allow spaces:
+91 9876543210
 Update tests accordingly
e) Explain one edge case not handled:
Example: leading zeros, landline numbers
'''

import re

def is_valid_mobile(number: str) -> bool:

    pattern=r"^(?:\+91[- ]?)?[6-9]\d{9}$"
    return re.fullmatch(pattern,number)
