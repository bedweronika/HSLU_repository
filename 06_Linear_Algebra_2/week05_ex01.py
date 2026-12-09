import numpy as np
import scipy.linalg as la

A = np.array([[1,1], [1, 1]])

ev, S = np.linalg.eig(A) 
# To determine eigenvalues and eigenvectors of a matrix
print(ev, '\n', S)
# Returns two values:
    # one-dimensional array with eigenvalues
    # a matrix with eigenvectors


"""
[2. 0.] 
 [[ 0.70710678 -0.70710678]
 [ 0.70710678  0.70710678]]
"""

print(la.inv(S)@A@S)    
# Transformation matrix S
"""
[[ 2.00000000e+00 -2.02930727e-17]
 [ 0.00000000e+00  0.00000000e+00]]
"""