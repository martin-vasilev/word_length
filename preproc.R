
rm(list= ls())

library(EMreading)

q<- Question(data_list = 'C:/Data/word_length', maxtrial= 92)

#t<- trialTime(data_list = 'C:/Data/word_length', maxtrial= 92)

table(t$sub)

dat <- read.csv("WDLEN1-21_comb_fixations.csv")

dat2<- data.frame("sub"= dat$subject, "item"= dat$item,
                  "cond"= dat$condition, 
                  "fix_num"= dat$fixation_number+1,
                  "fix_dur"= dat$duration,
                  "xPos"= dat$x, "yPos"= dat$y, "yPos_corr"= dat$y_DIST.Ensemble, 
                  "blink_before"= dat$blink_before, 
                  "blink_after"= dat$blink_after, "blink"= dat$blink,
                  "line"= dat$line_num_DIST.Ensemble+1,
                  "word"= dat$line_word_DIST.Ensemble+1,
                  "char_trial"= dat$letternum_DIST.Ensemble+1,
                  "char_line"= dat$line_let_DIST.Ensemble+1,
                  "wordID"= dat$on_word_DIST.Ensemble,
                  "sent"= dat$on_sentence_num_DIST.Ensemble+1,
                  "max_words"= dat$num_words_in_sentence
                  )

corpus <- read.csv("corpus/images/final_corpus_used_in_study.csv")
dat2$maxCharL1<- NA

dat3<- NULL

for (i in 1:nrow(dat2)){
  
  # map max characters:
  a<- which(corpus$item== dat2$item[i])
  dat2$maxCharL1[i]<- nchar(corpus$Line1[a[1]])
}

nsubs<- unique(dat2$sub)

for(i in 1:length(nsubs)){ # for each subject..
  sub_dat<- subset(dat2, sub== nsubs[i])
  
  nitems<- unique(sub_dat$item)
  
  for(j in 1:length(nitems)){ # for each item
    raw_fix_new<- subset(sub_dat, item== nitems[j])
    
    # reset prev values of variables:
    raw_fix_new$prevChar<- NA
    raw_fix_new$nextChar<- NA
    raw_fix_new$sacc_len<- NA
    #raw_fix_new$regress<- NA
    #raw_fix_new$regress2nd<- NA
    
    raw_fix_new$Rtn_sweep<- NA
    raw_fix_new$Rtn_sweep_type<- NA
    
    
    currentSent= 1
    currentLine= 1
    maxLine= 1
    newSent= FALSE
    inReg= FALSE
    
    same_line= NA
    
    
    for(m in 1:nrow(raw_fix_new)){ # for each fixation in item...
      
      # saccade length stuff:
      if(m>1){ # there is no sacc len on first fix, so we start at m>1
        if(!is.na(raw_fix_new$char_line[m-1]) & !is.na(raw_fix_new$char_line[m])){
          raw_fix_new$sacc_len[m]<- abs(raw_fix_new$char_line[m]- raw_fix_new$char_line[m-1])
        }
        
      }
      
      ## previous and next character:
      
      if(m>1){
        # previous:
        raw_fix_new$prevChar[m]<- raw_fix_new$char_trial[m-1] 
         
      }
      
      if(m< nrow(raw_fix_new)){
        # next:
        raw_fix_new$nextChar[m]<- raw_fix_new$char_trial[m+1] 
      }
      
      
      ######################################
      
      # Add return sweep stuff..
      if(!is.na(raw_fix_new$line[m])){
        currentLine<- raw_fix_new$line[m]
      }
      
      
      if(currentLine> maxLine){
        maxLine<- currentLine # update max line
        raw_fix_new$Rtn_sweep[m]<- 1 # return sweep
        
        # what type of return sweep is it?
        if(m<nrow(raw_fix_new)){
          
          # check if fixations are on the same line:
          if(!is.na(raw_fix_new$line[m+1])){
            if(!is.na(raw_fix_new$line[m])){
              if(raw_fix_new$line[m+1]== raw_fix_new$line[m]){
                same_line= TRUE
              }else{
                same_line= FALSE
              }
            }else{
              same_line= TRUE
            }
          }else{
            same_line= TRUE
          }
          
          if(raw_fix_new$xPos[m+1]< raw_fix_new$xPos[m]){ # leftward saccade on next fix
            #if(same_line){
            raw_fix_new$Rtn_sweep_type[m]<- "undersweep"
            #}else{
            #  raw_fix_new$Rtn_sweep_type[m]<- "accurate/line-final"
            #}
            
          }else{
            #if(same_line){
            raw_fix_new$Rtn_sweep_type[m]<- "accurate"
            #}else{
            #  raw_fix_new$Rtn_sweep_type[m]<- "accurate/line-final"
            #}
            
          }
          
        }else{
          raw_fix_new$Rtn_sweep_type[m]<- NA
        }
        
      }else{
        raw_fix_new$Rtn_sweep[m]<- 0
      }
      
      
    } # end of m
    
    # save result:
    dat3<- rbind(dat3, raw_fix_new)
    
    
  } # end of j
  
} # end of i

dat4<- subset(dat3, Rtn_sweep==1)

dat4$launch_site<- dat4$maxCharL1- dat4$prevChar
dat4$W1len<- ifelse(is.element(dat4$cond, c(3,4)), "long", "short")
dat4$W2len<- ifelse(is.element(dat4$cond, c(2,4)), "long", "short")

library(tidyverse)
dat4 %>% group_by(W1len, W2len) %>% summarise(M= mean(char_line))

library(lme4)
dat4$W1len<- as.factor(dat4$W1len)
dat4$W2len<- as.factor(dat4$W2len)

contrasts(dat4$W1len)
contrasts(dat4$W2len)

summary(m1<-lmer(char_line ~ W1len*W2len +(W2len|sub)+(1|item)+launch_site,
                 data= dat4))

library(ggeffects)

plot(ggeffect(m1, terms = c('W1len')))
plot(ggeffect(m1, terms = c('W2len')))
plot(ggeffect(m1, terms = c('launch_site')))

library(brms)

bm1<- brm(formula = char_line ~ W1len*W2len + launch_site+ (W1len+W2len|sub) + (W1len+W2len|item), data = dat4,
    warmup = 1000, iter = 6000, chains = 10,  
    sample_prior = TRUE, seed= 1234, 
    prior =  c(set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort'),
               set_prior('normal(0, 2)', class = 'b', coef= 'W2lenshort'),
               set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort:W2lenshort'),
               set_prior('normal(0, 2)', class = 'b', coef= 'launch_site'),
               set_prior('normal(5, 5)', class = 'Intercept')))

summary(bm1)

## Bayes factors:

# Note: the Bayes Factor is BH_10, so values >1 indicate evidence for the alternative, and values <1 indicate 
# evidence in support of the null. Brms reports them the other way around, but I reverse them here because I 
# Think BF_10 reporting is somewhat more common

# W1 length:
BF1 = hypothesis(bm1, hypothesis = 'W1lenshort = 0', seed= 1234)
1/BF1$hypothesis$Evid.Ratio

# W2 length:
BF2 = hypothesis(bm1, hypothesis = 'W2lenshort = 0', seed= 1234)
1/BF2$hypothesis$Evid.Ratio

# Interaction:
BF3 = hypothesis(bm1, hypothesis = 'W1lenshort:W2lenshort = 0', seed= 1234)
1/BF3$hypothesis$Evid.Ratio


# Launch site:
BF4 = hypothesis(bm1, hypothesis = 'launch_site = 0', seed= 1234)
1/BF4$hypothesis$Evid.Ratio
