#!/usr/bin/env python
# coding: utf-8

# Caution: You need to change the data_path variable to your own file path before running the code.
# Caution: data label format should be the same as the one used in this code. You can change the label format in the code if your data label format is different.

###Module import
import pandas as pd
import matplotlib as mpl
import numpy as np
from scipy import stats
import matplotlib.pyplot as plt
import seaborn as sns
import sys
import os
import math
from matplotlib.colors import LinearSegmentedColormap

data_path = 'PATH/TO/YOUR/FILE.xlsx'


def parse_data(filepath:str, header: int, index: int, sheet_name: int) -> pd.DataFrame: 
    df = pd.read_excel(filepath, header=header, index_col=index, sheet_name=0)
    display(df)
    return df

def select_degs(data:pd.DataFrame, p_col: str, p_thr:float, fc_col: str, fc_thr: float) -> pd.DataFrame:
    df_query = df.query(f'{p_col} <= @p_thr and ({fc_col} <= -@fc_thr or {fc_col} >= @fc_thr)')
    print('Number of DEGs >', len(df_query))
    return df_query

def generate_cmap(colors):
    values = range(len(colors))
    vmax = np.ceil(np.max(values))
    color_list = []
    for v, c in zip(values, colors):
        color_list.append( ( v/ vmax, c) )
    return LinearSegmentedColormap.from_list('custom_cmap', color_list)

def rc_params_setting() -> None:
    plt.rcParams["font.family"] = "Arial"
    plt.rcParams["font.size"] = 8.5
    plt.rcParams['font.weight'] = 'bold'
    plt.rcParams['font.style'] = 'italic'
    
def clustermap_save(data:pd.DataFrame, col_cluster_bool:bool, filename:str, ylabel_bool:bool) -> None:
    sns.clustermap(data, cmap='viridis', figsize=(6, 11), col_cluster=True, yticklabels=ylabel_bool, z_score=0, tree_kws=dict(linewidths=1.5))
    plt.tight_layout()
    plt.savefig(filename+'.png', dpi=200)



# Main
df = parse_data(data_path, header=0, index=1, sheet_name=0)


cpm_label = ["Male_WT_1_CPM_edgeR", "Male_WT_2_CPM_edgeR", "Male_WT_3_CPM_edgeR", \
                            "Female_WT_1_CPM_edgeR", "Female_WT_2_CPM_edgeR", "Female_WT_3_CPM_edgeR", \
                            "Male_Het_1_CPM_edgeR", "Male_Het_2_CPM_edgeR", "Male_Het_3_CPM_edgeR", \
                            "Female_Het_1_CPM_edgeR", "Female_Het_2_CPM_edgeR", "Female_Het_3_CPM_edgeR", \
                            "Male_Homo_1_CPM_edgeR", "Male_Homo_2_CPM_edgeR", "Male_Homo_3_CPM_edgeR", \
                            "Female_Homo_1_CPM_edgeR", "Female_Homo_2_CPM_edgeR", "Female_Homo_3_CPM_edgeR"]


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=0.1, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_query_formated = df_query[cpm_label]
rc_params_setting()
clustermap_save(df_query_formated, col_cluster_bool=True, filename='SeyDEGs_FDR01_FC0', ylabel_bool=True)


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=1, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_query_formated = df_query[cpm_label]
df_query_formated = df_query_formated[(df_query_formated > 0).all(axis=1)]
print(df_query_formated.shape)
clustermap_save(df_query_formated, col_cluster_bool=True, filename='All_MoreThan_Zero', ylabel_bool=False)


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=0.25, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_query_formated = df_query[cpm_label]
print(df_query_formated.shape)
clustermap_save(df_query_formated, col_cluster_bool=True, filename='SeyDEGs_FDR025_FC0', ylabel_bool=False)
