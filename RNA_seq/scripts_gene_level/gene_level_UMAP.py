#!/usr/bin/env python
# coding: utf-8

# Caution: You need to change the data_path variable to your own file path before running the code.
# Caution: You need to extract the CPM values of all genes and save it as an Excel file before running the code. The file should have the same format as the one used in this code.

###Module import
import numpy as np
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
import matplotlib.pyplot as plt
import seaborn as sns
import pandas as pd
import umap
from mpl_toolkits.mplot3d import Axes3D

data_path = 'PATH/TO/YOUR/FILE.xlsx'

rsdata = pd.read_excel(data_path, header=0, index_col=0)
rsdata.head()


red1 = [1.0, 0.57, 0.57]; red2 = [1.0, 0.86, 0.86]
blue1 = [0.57, 0.57, 1.0]; blue2 = [0.86, 0.86, 1.0]
markers = ["^","^","^","o","o","o","^","^","^","o","o","o","^","^","^","o","o","o"]


#data transposition
rsdata = rsdata.T
display(rsdata)
#standardization
rsdata_val = rsdata.values
scaled_rsval = StandardScaler().fit_transform(rsdata_val)
#sample names
sample_names = rsdata.index


colors = ['blue', 'blue', 'blue','red','red','red',\
          blue1,blue1,blue1,red1,red1,red1,\
          blue2,blue2,blue2,red2,red2,red2]

def draw_umap(n_neighbors=15, min_dist=0.1, n_components=2, metric='euclidean', title=''):
    fit = umap.UMAP(
        n_neighbors=n_neighbors,
        min_dist=min_dist,
        n_components=n_components,
        metric=metric
    )
    u = fit.fit_transform(scaled_rsval);
    plt.rcParams['font.family'] = 'Helvetica'
    plt.rcParams['lines.linewidth'] = 0.5
    #plt.rcParams['scatter.edgecolors'] = 'black'
    fig = plt.figure(dpi=200, figsize=(3,3))
    if n_components == 1:
        ax = fig.add_subplot(111)
        for i in range(len(u)):
            ax.scatter(u[:, 0][i], c=colors[i], marker=markers[i])
            
    if n_components == 2:
        ax = fig.add_subplot(111)
        for i in range(len(u)):
            ax.scatter(u[:, 0][i], u[:, 1][i], color=colors[i], marker=markers[i], s=100, edgecolors='black')
            ax.annotate(sample_names[i],(u[:,0][i], u[:,1][i]),fontsize=8)
            
            
    if n_components == 3:
        ax = fig.add_subplot(111, projection='3d')
        for i in range(len(u)):
            ax.scatter(u[:, 0][i], u[:, 1][i], u[:, 2][i], c=colors[i], marker=markers[i], s=20)
    plt.title(title, fontsize=18)


m = 'euclidean'
#m = 'manhattan'
#m = 'chebyshev'
#m = 'minkowski'
#m = 'canberra'
#m = 'braycurtis'
n_n = 3
m_d = 0.4

draw_umap(n_neighbors=n_n, min_dist=m_d, metric=m, title=str(n_n)+'_'+str(m_d)+'_'+str(m))
plt.savefig('UMAP_AllGenes_'+str(n_n)+'_'+str(m_d)+'_'+m+'.tif')
