
rm(list= ls())

load("data/Return_sweep.Rda")

library(tidyverse)
library(lme4)
library(brms)

RS %>% group_by(W1len, W2len) %>%
  summarise(M_rs= mean(landStart),
            M_cs= mean(corr_landStart, na.rm= T))

RS$W1len<- as.factor(RS$W1len)
RS$W2len<- as.factor(RS$W2len)

contrasts(RS$W1len)
contrasts(RS$W2len)

summary(m1<-lmer(landStart ~ W1len*W2len +(W2len|sub)+(1|item)+launchSite,
                 data= RS))

library(ggeffects)

plot(ggeffect(m1, terms = c('W1len')))
plot(ggeffect(m1, terms = c('W2len')))
plot(ggeffect(m1, terms = c('launchSite')))

library(brms)

# Return-sweep landing positions:

if(!file.exists('Models/bm1.Rda')){
  
  bm1<- brm(formula = landStart ~ W1len*W2len + launchSite+ (W1len+W2len|sub) + (W1len+W2len|item), data = RS,
            warmup = 1000, iter = 6000, chains = 10,  
            sample_prior = TRUE, seed= 1234, 
            prior =  c(set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'W2lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort:W2lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'launchSite'),
                       set_prior('normal(5, 5)', class = 'Intercept')))
  
  save(bm1, file = 'Models/bm1.Rda')
  
}else{
  
  load('Models/bm1.Rds')
  
}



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
BF4 = hypothesis(bm1, hypothesis = 'launchSite = 0', seed= 1234)
1/BF4$hypothesis$Evid.Ratio


## corrective saccade landing positions

if(!file.exists('Models/bm2.Rmd')){
  
  bm2<- brm(formula = corr_landStart ~ W1len*W2len + launchSite+ (W1len+W2len|sub) + (W1len+W2len|item), data = RS,
            warmup = 1000, iter = 6000, chains = 10,  
            sample_prior = TRUE, seed= 1234, 
            prior =  c(set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'W2lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'W1lenshort:W2lenshort'),
                       set_prior('normal(0, 2)', class = 'b', coef= 'launchSite'),
                       set_prior('normal(5, 5)', class = 'Intercept')))  
  
  save(bm2, file = 'Models/bm2.Rda')
}else{
  load('Models/bm1.Rda')
}



summary(bm2)

## Bayes factors:

# Note: the Bayes Factor is BH_10, so values >1 indicate evidence for the alternative, and values <1 indicate 
# evidence in support of the null. Brms reports them the other way around, but I reverse them here because I 
# Think BF_10 reporting is somewhat more common

# W1 length:
BFc1 = hypothesis(bm2, hypothesis = 'W1lenshort = 0', seed= 1234)
1/BFc1$hypothesis$Evid.Ratio

# W2 length:
BFc2 = hypothesis(bm2, hypothesis = 'W2lenshort = 0', seed= 1234)
1/BFc2$hypothesis$Evid.Ratio

# Interaction:
BFc3 = hypothesis(bm2, hypothesis = 'W1lenshort:W2lenshort = 0', seed= 1234)
1/BFc3$hypothesis$Evid.Ratio


# Launch site:
BFc4 = hypothesis(bm2, hypothesis = 'launchSite = 0', seed= 1234)
1/BFc4$hypothesis$Evid.Ratio



