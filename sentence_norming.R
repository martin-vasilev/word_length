
rm(list= ls())

library(tidyverse)

corpus<- read_csv("corpus/norming/corpus_with_norms.csv")

remove_items= c(43, 50) 
# 43: short words have 6 letters

corpus<- corpus[-which(is.element(corpus$item, remove_items)), ]


library(readxl)
final_corpus <- read_excel("C:/Users/Martin/OneDrive - University College London/Research/UCL/word_length/final_corpus.xlsx")


final_corpus$w1_predictability<- NA
final_corpus$w2_predictability<- NA


for(i in 1:nrow(final_corpus)){
  coln<- which(corpus$`1WRD`== final_corpus$`1WRD`[i] & corpus$`2WRD`== final_corpus$`2WRD`[i])
 
  if(length(coln)==1){
    final_corpus$w1_predictability[i]<- corpus$w1_predictability[coln]
    final_corpus$w2_predictability[i]<- corpus$w2_predictability[coln]
  }
   
}

corpus= final_corpus
rm(final_corpus)


corpus$w1_predictability[93]<- 0
corpus$w2_predictability[93]<- 0
corpus$w1_predictability[95]<- 0
corpus$w2_predictability[95]<- 0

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

freq$freq<- as.numeric(freq$freq)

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



### sort items:

corpus$hasQuest<- ifelse(!is.na(corpus$Question), 1, 0)

with_quest<- subset(corpus, hasQuest==1)
without_quest<- subset(corpus, hasQuest==0)

corpus<- rbind(with_quest, without_quest)
corpus$item<- rep(1:92, each= 4)

corpus$...21<- NULL
corpus$...22<- NULL
corpus$...23<- NULL
corpus$...24<- NULL
corpus$...25<- NULL
corpus$...26<- NULL
corpus$...27<- NULL
corpus$...28<- NULL
corpus$Comments<- NULL
corpus$`e 3`<-NULL
corpus$freq_diff<- NULL

write_excel_csv(corpus, "corpus/final_corpus_used_in_study.csv")
