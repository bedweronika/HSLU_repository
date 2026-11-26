import pandas as pd
from time import time

def my_deco_timer(fnc):
    def wrapper(*args, **kwargs):
        start_time = time()
        fnc_res = fnc(*args, **kwargs)
        return fnc_res, time()-start_time
    return wrapper

@my_deco_timer
def myltiply_df_foor_loop(x:list):
    print("start")
    x['prod'] = 0
    for i in range(len(x)):
        if i%100000==0:
            print(f"finished {i/1000000}/10")
        x['prod'][i] = x["a"][i] * x["b"][i] 
    return x

df = pd.DataFrame({"a": list(range(0, 1000000)), "b": list(range(0, 3000000,3))})

x, t = myltiply_df_foor_loop(df)
print(f'perfomance of for-loop df product is {t=}')
