import numpy as np
import scipy.linalg as la
np. set_printoptions( suppress=True)

v_1 = np.array([[1], [4], [0], [-1]])
v_2 = np.array([[2], [-3], [2], [1]])
v_3 = np.array([[-1], [18], [-4], [-5]])

A = np.hstack([v_1, v_2, v_3])  # obtain a matrix from column vectors
print(A)

"""
[[ 1  2 -1]
 [ 4 -3 18]
 [ 0  2 -4]
 [-1  1 -5]]
"""

p, l, u = la.lu(A)
print()
print(u)
"""
[[ 4.   -3.   18.  ]
 [ 0.    2.75 -5.5 ]
 [ 0.    0.    0.  ]]
"""

# The three vectors are linearly dependent, because third row does not have a pivot element