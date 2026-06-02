#!/usr/bin/env python
# coding: utf-8

# Caution: You need to change the data_path variable to your own file path before running the code.
# Caution: data label format should be the same as the one used in this code. You can change the label format in the code if your data label format is different.

###Module import
import numpy as np
import matplotlib.pyplot as plt
import pandas as pd
from sklearn.datasets import load_iris
from sklearn.decomposition import PCA
import seaborn as sns
from sklearn.preprocessing import StandardScaler

data_path = 'PATH/TO/YOUR/FILE.xlsx'


def parse_data(filepath:str, header: int, index: int, sheet_name: int) -> pd.DataFrame: 
    df = pd.read_excel(filepath, header=header, index_col=index, sheet_name=0)
    display(df)
    return df

def select_degs(data:pd.DataFrame, p_col: str, p_thr:float, fc_col: str, fc_thr: float) -> pd.DataFrame:
    df_query = df.query(f'{p_col} <= @p_thr and ({fc_col} <= -@fc_thr or {fc_col} >= @fc_thr)')
    print('Number of DEGs >', len(df_query))
    return df_query

cpm_label = ["Male_WT_1_CPM_edgeR", "Male_WT_2_CPM_edgeR", "Male_WT_3_CPM_edgeR", \
                            "Female_WT_1_CPM_edgeR", "Female_WT_2_CPM_edgeR", "Female_WT_3_CPM_edgeR", \
                            "Male_Het_1_CPM_edgeR", "Male_Het_2_CPM_edgeR", "Male_Het_3_CPM_edgeR", \
                            "Female_Het_1_CPM_edgeR", "Female_Het_2_CPM_edgeR", "Female_Het_3_CPM_edgeR", \
                            "Male_Homo_1_CPM_edgeR", "Male_Homo_2_CPM_edgeR", "Male_Homo_3_CPM_edgeR", \
                            "Female_Homo_1_CPM_edgeR", "Female_Homo_2_CPM_edgeR", "Female_Homo_3_CPM_edgeR"]

def select_cpmcol_T(data:pd.DataFrame, label: list) -> pd.DataFrame:
    data_local =  data[label].T
    scaler = StandardScaler()
    return scaler.fit_transform(data_local)

def do_pca(data:pd.DataFrame) -> pd.DataFrame:
    pca = PCA(n_components=3)
    tran = pca.fit_transform(data)
    df_tran = pd.DataFrame(tran, columns = ['com1','com2', 'com3'])
    df_tran['sample'] = ["Male_WT", "Male_WT", "Male_WT", \
                            "Female_WT", "Female_WT", "Female_WT", \
                            "Male_Het", "Male_Het", "Male_Het", \
                            "Female_Het", "Female_Het", "Female_Het", \
                            "Male_Homo", "Male_Homo", "Male_Homo", \
                            "Female_Homo", "Female_Homo", "Female_Homo"]
    print(df_tran)
    return df_tran, pca
    
def prep_for_plot(data:pd.DataFrame) -> pd.DataFrame:
    df_tr_0 = data.query('sample =="Male_WT"')
    df_tr_1 = data.query('sample =="Female_WT"')
    df_tr_2 = data.query('sample =="Male_Het"')
    df_tr_3 = data.query('sample =="Female_Het"')
    df_tr_4 = data.query('sample =="Male_Homo"')
    df_tr_5 = data.query('sample =="Female_Homo"')
    return df_tr_0, df_tr_1, df_tr_2, df_tr_3, df_tr_4, df_tr_5

def PCA_plot_save(df_tr_0, df_tr_1, df_tr_2, df_tr_3, df_tr_4, df_tr_5, fname:str):
    plt.rcParams["font.family"] = "Arial"
    fig, ax = plt.subplots(1,1,dpi = 300)
    fig.set_size_inches(3, 3)
    red1 = [1.0, 0.57, 0.57]; red2 = [1.0, 0.86, 0.86]
    blue1 = [0.57, 0.57, 1.0]; blue2 = [0.86, 0.86, 1.0]

    ax = sns.scatterplot(data = df_tr_0, x=df_tr_0['com1'], y=df_tr_0['com2'], color='blue', s=100, marker='^', edgecolors='black')
    ax = sns.scatterplot(data = df_tr_1, x=df_tr_1['com1'], y=df_tr_1['com2'], color='red', s=100, marker='o', edgecolors='black')
    ax = sns.scatterplot(data = df_tr_2, x=df_tr_2['com1'], y=df_tr_2['com2'], color=blue1, s=100, marker='^', edgecolors='black')
    ax = sns.scatterplot(data = df_tr_3, x=df_tr_3['com1'], y=df_tr_3['com2'], color=red1, s=100, marker='o', edgecolors='black')
    ax = sns.scatterplot(data = df_tr_4, x=df_tr_4['com1'], y=df_tr_4['com2'], color=blue2, s=100, marker='^', edgecolors='black')
    ax = sns.scatterplot(data = df_tr_5, x=df_tr_5['com1'], y=df_tr_5['com2'], color=red2, s=100, marker='o', edgecolors='black')
    plt.savefig(fname+'.png')
    
def contribution(pca) -> None:
    contribution_ratios = pd.DataFrame(pca.explained_variance_ratio_)
    return contribution_ratios


df = parse_data(data_path, \
          header=0, index=1, sheet_name=0)


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=0.1, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_select_T = select_cpmcol_T(df_query, cpm_label)
df_PcaPrep, pca = do_pca(df_select_T)
df1, df2, df3, df4, df5, df6 = prep_for_plot(df_PcaPrep)
PCA_plot_save(df1, df2, df3, df4, df5, df6, 'PCA_FDR01')
df_PcaPrep.to_csv('PCA_FDR01.csv')
contri = contribution(pca); print(contri)


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=1, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_select_T = select_cpmcol_T(df_query, cpm_label)
df_PcaPrep, pca = do_pca(df_select_T)
df1, df2, df3, df4, df5, df6 = prep_for_plot(df_PcaPrep)
PCA_plot_save(df1, df2, df3, df4, df5, df6, 'PCA_All')
df_PcaPrep.to_csv('PCA_All.csv')
contri = contribution(pca); print(contri)


df_query = select_degs(df, p_col='HetM_HetF_FDR', p_thr=0.25, fc_col='HetM_HetF_LogFC', fc_thr=0)
df_select_T = select_cpmcol_T(df_query, cpm_label)
df_PcaPrep, pca = do_pca(df_select_T)
df1, df2, df3, df4, df5, df6 = prep_for_plot(df_PcaPrep)
PCA_plot_save(df1, df2, df3, df4, df5, df6, 'PCA_FDR025')
df_PcaPrep.to_csv('PCA_FDR025.csv')
contri = contribution(pca); print(contri)

