# -*- coding: utf-8 -*-
"""
Created on Mon Feb  4 20:43:06 2019

@author: marti
"""

import os
os.chdir('C:/Users/Martin/Documents/R/word_length/corpus/images')
import pandas as pd

def ImageGenerator(sent, ScreenX= 1920, ScreenY= 1080, posX= 200, posY= 200, Font_size= 26, filename= 'test.bmp'):

    from PIL import Image, ImageDraw, ImageFont#, ImageFilter

    #posY= ScreenY/2
    # Font_size: # 22pt: 12 ppl; 26: 14ppl; 29pt: 16ppl; 
    
    font = ImageFont.truetype('consola.ttf', Font_size)
    
    # create white canvas:
    img = Image.new("RGB", [ScreenX, ScreenY], (255, 255, 255))
    
    d = ImageDraw.Draw(img) # draw canvas
    d.multiline_text((posX,posY), sent, font= font, spacing= 2*Font_size, align= "left", fill= (0, 0, 0),   )
    img.save(filename, "BMP")


# for i in range(len(df)):
#     if int(df.Cond[i]) in [1,3,9]:
#         font_pt= 22
#     else:
#         font_pt= 29
    
#     sent= df.Line1[i] + "\n" + df.Line2[i]      
        
#     ImageGenerator(sent= sent, Font_size= font_pt, filename= 'Item' + str(int(df.item[i])) + "_Cond" + str(int(df.Cond[i]))+ '.bmp')
#     print(i)

df= pd.read_csv('final_corpus_used_in_study.csv')

for i in range(df.shape[0]):
    img_name= 'Item'+ str(df.item[i]) + "_w1" + df.word1[i]+ "_w2" + df.word2[i] +".bmp"
    
    string= str(df.Line1[i]) + '\n'+ str(df.Line2[i])
    
    ImageGenerator(string, ScreenX= 1920, ScreenY= 1080,
          posX= 300, posY= 500, Font_size= 32, filename= img_name)

# pt. 32= 16ppl

# img_name= "P1"

# f = open(img_name + ".txt", "rt")
# text = f.read()
# text= text.replace('\\n', '\n')
# ImageGenerator(text, ScreenX= 1920, ScreenY= 1080, posX= 350, posY= 100, Font_size= 29, filename= img_name)
