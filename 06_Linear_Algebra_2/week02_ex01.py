"""
Find matrix form B w.r.t. basis of R^3 :

        | -3    2   2   |
L(x) =  | -3    1   3   |x
        | -1    2   0   |

Basis:

        |2|
v1 =    |1|
        |2|

        |0|
v2 =    |1|
        |-1|

        |1|
v3 =    |-2|
        |1|
"""

# First: Define matrix and basis vectors:
import numpy as np
import scipy.linalg as la

A = np.array ([[ -3 , 2, 2], [-3, 1, 3], [-1, 2, 0]])
v_1 = np.array ([[2] ,[1] ,[2]])
v_2 = np.array ([[0] ,[1] ,[ -1]])
v_3 = np.array ([[1] ,[ -2] ,[1]])

# Calculate images of v1, v2 and v3 by matrix multiplication:
r_1 = A@v_1
print("r_1:\n", r_1)

r_2 = A@v_2
print("r_2:\n", r_2)

r_3 = A@v_3
print("r_3:\n", r_3)

# Expand vectors r1,r2,r3 in terms of basis. Define this as matrix S:
S = np.hstack ([v_1 ,v_2 ,v_3])
print("\nS")
print(S)

# Solve systems:
"""
Termin la.solve najczęściej odnosi się do rozwiązywania liniowych równań macierzowych (Ax = b) w bibliotekach algebry liniowej w Pythonie
"""
a_1 = la.solve(S , r_1 )
print("\na1")
print(a_1)

a_2 = la.solve(S , r_2 )
print("\na2")
print(a_2)

a_3 = la.solve(S , r_3 )
print("\na3")
print(a_3)

# Solutions: Written as column vectors, form columns of desired matrix B
B = np.hstack ([a_1 , a_2 , a_3])
print("\nB")
print(B)


