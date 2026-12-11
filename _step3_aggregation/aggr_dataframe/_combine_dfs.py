#!/usr/bin/env python3

import os
import re
import sys
import collections
import argparse
import tables
import itertools
import matplotlib
import numba

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import scipy.stats as stats
import scipy.sparse as sp_sparse

from multiprocessing import Pool
from collections import defaultdict
from scipy import sparse, io
from scipy.sparse import csr_matrix
from multiprocessing import Pool

np.random.seed(0)
print(str(sys.getrecursionlimit()), file=sys.stderr, flush=True)
sys.setrecursionlimit(100000)
print(str(sys.getrecursionlimit()), file=sys.stderr, flush=True)


# change this to the directory containing your per-library LWxxx folders
DIR = '/path/to/repo/'

# list of library names (matching each LWxxx/_step1_process_transcriptome folder) to aggregate, in the
# same order used in aggr_libraries.csv for Step 3's aggr_transcriptome run
df_all = ['LW001', 'LW002', 'LW003']


print('concatenating libraries', file=sys.stderr, flush=True)

idf = pd.DataFrame()
counter = 1
for i in df_all:
    df = pd.read_pickle(DIR + str(i) + '/_step2_demux/' + 'final_combined_sgRNA_multiplets_HTO_singlets.pkl').T
    df.columns = [i.split('-')[0] + ('-' + str(counter)) for i in df.columns]

    print(i + ': ' + str(df.shape))
    _, x = idf.shape
    if x == 0:
        idf = df
    else:
        idf = pd.concat([idf, df], axis=1)
    counter = counter + 1
    print(counter)
idf.dropna(axis=0, inplace=True)
idf.to_pickle('aggr_combined_df_full.pkl')
