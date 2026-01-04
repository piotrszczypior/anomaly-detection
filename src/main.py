import pandas as pd
import numpy as np
import os
from pathlib import Path

def main():
    work_dir = Path(__file__).resolve().parents[1]

    path = 'data'
    file = 'shuttle.tst'

    df = pd.read_csv(os.path.join(path, file), delimiter=' ', header=None)
    print(df.head(5))



if __name__ == '__main__':
    main()