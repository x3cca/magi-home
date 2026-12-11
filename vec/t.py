import sys; sys.path.insert(0,'vec'); from vec import *; from tr import *
m=np.zeros((40,40),bool); m[8:24,8:16]=1; print(paths(m))
print(cov(paths(m),5,5,2).round(1))
