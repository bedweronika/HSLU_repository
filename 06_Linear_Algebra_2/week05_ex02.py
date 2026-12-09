"""
Accidentially expand characteristic polynomial:
pA(λ) = (3 − λ)(λ^2 − 8λ + 16) = − λ^3 + 11λ^2 − 40λ + 48
"""

import numpy

p = numpy.poly1d([-1, 11, -40, 48]) 
# defines a polynomial by giving list of its coefficients, where terms are ordered decreasingly w.r.t. degree
print(p)
"""
    3      2
-1 x + 11 x - 40 x + 48
"""

rootsp = p.r
print(" roots f this polynomials are ", rootsp)
# Returns an array containing all roots of p
"""
 roots f this polynomials are  [4.00000013 3.99999987 3.        ]
"""