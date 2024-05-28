
rm(list= ls())

library(tidyverse)

corpus<- read_csv("corpus/norming/corpus_with_norms.csv")

remove_items= c(43, 50) 
# 43: short words have 6 letters

corpus<- corpus[-which(is.element(corpus$item, remove_items)), ]

###### FREQUENCY:

freq1<- corpus[,c('item', 'word1', '1WRD', 'w1_freq')]
freq1<- freq1 %>% group_by(item) %>% distinct()
freq1$target_word= 'First'
colnames(freq1)<- c('item', 'length', 'word', 'freq', 'target_word')

freq2<- corpus[,c('item', 'word2', '2WRD', 'w2_freq')]
freq2<- freq2 %>% group_by(item) %>% distinct()
freq2$target_word= 'Second'
colnames(freq2)<- c('item', 'length', 'word', 'freq', 'target_word')

freq<- rbind(freq1, freq2); rm(freq1, freq2)


freq_data<- freq %>% group_by(length)%>% count(word) 


freq = freq[!duplicated(freq$word),]

freq%>% group_by(target_word, length) %>% 
  summarise(mean= mean(freq), sd= sd(freq),
            min= min(freq), max= max(freq))

# Word 1 comparison:
t1<- freq[which(freq$target_word=="First" & freq$length== 'short'),]
t2<- freq[which(freq$target_word=="First" & freq$length== 'long'),]

t.test(t1$freq, t2$freq)


# Word 2 comparison:
t1<- freq[which(freq$target_word=="Second" & freq$length== 'short'),]
t2<- freq[which(freq$target_word=="Second" & freq$length== 'long'),]

t.test(t1$freq, t2$freq)


#### PREDICTABILITY:

pred1<- corpus[, c('item', 'word1', '1WRD', 'w1_predictability')]
pred1<- pred1 %>% group_by(item) %>% distinct()
pred1$target_word= 'First'
colnames(pred1)<- c('item', 'length', 'word', 'predict', 'target_word')

pred2<- corpus[, c('item', 'word2', '2WRD', 'w2_predictability')]
pred2<- pred2 %>% group_by(item) %>% distinct()
pred2$target_word= 'Second'
colnames(pred2)<- c('item', 'length', 'word', 'predict', 'target_word')

pred<- rbind(pred1, pred2); rm(pred1, pred2)

pred%>% group_by(target_word, length) %>% 
  summarise(mean= mean(predict), sd= sd(predict),
            min= min(predict), max= max(predict))


# Word 1 comparison:
t1<- pred[which(pred$target_word=="First" & pred$length== 'short'),]
t2<- pred[which(pred$target_word=="First" & pred$length== 'long'),]

t.test(t1$predict, t2$predict)


# Word 2 comparison:
t1<- pred[which(pred$target_word=="Second" & pred$length== 'short'),]
t2<- pred[which(pred$target_word=="Second" & pred$length== 'long'),]

t.test(t1$predict, t2$predict)


####### WORD LENGTH:
freq$word_length= nchar(freq$word)

freq%>% group_by(target_word, length) %>% 
  summarise(mean= mean(word_length), sd= sd(word_length),
            min= min(word_length), max= max(word_length))


