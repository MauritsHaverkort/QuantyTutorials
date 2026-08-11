import os 
import glob

ymin=1e-8

dirname='+WFstat'
dirname='' if not os.path.isdir(dirname) else dirname+'/'

files=glob.glob(dirname+'+WFstat*')

killall()

g=G[1]
for file in files:
    g.read('xny',file)
    
g.xaxislabel.text='WF-orbital-distance'
g.yaxislabel.text='coefficient amplitude'
g.title.text='WF localization statistics'
g.yaxis.scaling='log'
g.world.ymin=ymin
