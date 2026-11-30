import numpy as np
import scipy.linalg as la
np. set_printoptions( suppress=True)

v_1 = np.array ([[1] , [4] , [0] , [ -1]])
v_2 = np.array ([[2] , [-3], [2] , [1]])
v_3 = np.array ([[ -2] , [5] , [-6], [10]])

A = np.hstack([v_1, v_2, v_3])
p, l, u = la.lu(A)

print(u)

"""
[[ 4.         -3.          5.        ]
 [ 0.          2.75       -3.25      ]
 [ 0.          0.         11.54545455]]
"""
#  The three vectors are linearly independent -> Third row does have a pivot element