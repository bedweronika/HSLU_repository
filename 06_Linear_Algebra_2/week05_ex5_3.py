"""
Which of the following matrices are diagonalizable? If so, determine the related diagonal
matrix and the corresponding transformation matrix.

a) M =
1 2 2
−2 5 2
5 −5 −2

b) N =
−1 0 2
0 −2 0
−8 1 7


"""
import numpy as np
import scipy.linalg as la

M = [[1, 2, 2], [-2, 5, 2], [5, -5, -2]]
N = [[-1, 0, 2], [0, -2, 0], [-8, 1, 7]]

# a) matrix M - this matrix is diagonalizable
print('\n matrix M')
evM, SM = np.linalg.eig(M) 
print(evM)  # [ 3. -2.  3.] # eingenvalues
print(SM)   #   the matrix with eigenvectors 
"""
[[ 0.48666426 -0.34815531  0.27862513]
 [-0.32444284 -0.34815531  0.80397491]
 [ 0.81110711  0.87038828 -0.52534978]]
"""

print(la.inv(SM)@M@SM) # diagonal matrix
"""
[[ 3.00000000e+00 -6.66960880e-16 -3.03034696e-16]
 [-2.81641579e-16 -2.00000000e+00  7.50039376e-16]
 [ 8.39295336e-16 -1.94161552e-16  3.00000000e+00]]
""" 

# b) matrix N - this matrix is not diagonalizable, eigenvector v_1 = v_2 for eigenvalues 3
print('\n matrix N')
evN, SN = np.linalg.eig(N) 
print(evN)  # [ 3.+5.96046448e-08j  3.-5.96046448e-08j -2.+0.00000000e+00j] # eingenvalues
print(SN)   #   the matrix with eigenvectors 
"""
[[ 0.4472136 -6.66400187e-09j  0.4472136 +6.66400187e-09j    0.07968191+0.00000000e+00j]
 [ 0.        +0.00000000e+00j  0.        -0.00000000e+00j    0.99602384+0.00000000e+00j]
 [ 0.89442719+0.00000000e+00j  0.89442719-0.00000000e+00j   -0.03984095+0.00000000e+00j]]
"""

print(la.inv(SN)@N@SN) # diagonal matrix - IS WRONG!!!!!
"""
[[ 3.00000000e+00+4.08456109e-08j -4.44089210e-16-1.87590338e-08j  -2.37559260e-17+1.99884904e-09j]
 [-1.11022302e-15+1.87590338e-08j  3.00000000e+00-4.08456109e-08j  -8.49532672e-18-1.99884904e-09j]
 [ 0.00000000e+00+0.00000000e+00j  0.00000000e+00+0.00000000e+00j  -2.00000000e+00+0.00000000e+00j]]
""" 