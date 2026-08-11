import os 
import glob

ymin=1e-8

dirname='+T'
dirname='' if not os.path.isdir(dirname) else dirname+'/'

files=glob.glob(dirname+'+T*')

killall()

g=G[1]
for file in files:
    g.read('xny',file)
g.xaxislabel.text='WF-WF-distance'
g.yaxislabel.text='Hamiltonain amplitude'
g.title.text='Hamiltonain localization statistics'
