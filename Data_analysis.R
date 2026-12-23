
rm(list= ls())

load("data/Return_sweep.Rda")

library(tidyverse)
library(lme4)
library(brms)

RS %>% group_by(W1len, W2len) %>%
  summarise(M_rs= mean(landStart),
            SD_rs= sd(landStart),
            M_cs= mean(corr_landStart, na.rm= T))

RS$W1len<- as.factor(RS$W1len)
RS$W2len<- as.factor(RS$W2len)

contrasts(RS$W1len)<- contr.sum(2)
contrasts(RS$W2len)<-  contr.sum(2)
RS<- RS %>% mutate(launchSite_c= scale(launchSite, center = T,
                                     scale = F )%>% as.numeric())
  


# summary(m1<-lmer(landStart ~ W1len*W2len +(W1len+W2len||sub)+(0+W1len+W2len||item)+launchSite,
#                  data= RS))

library(ggeffects)

#plot(ggeffect(m1, terms = c('W1len')))
#plot(ggeffect(m1, terms = c('W2len')))
#plot(ggeffect(m1, terms = c('launchSite')))

library(brms)

# Return-sweep landing positions:
options(brms.backend = "cmdstanr")

if(!file.exists('Models/bm1.Rda')){
  
  bm1<- brm(formula = landStart ~ W1len*W2len + launchSite_c+(W1len+W2len|sub) + (W1len+W2len|item), data = RS,
            warmup = 1000, iter = 6000, chains = 10,  
            sample_prior = TRUE, seed= 1234,
            prior =  c(set_prior('normal(0, 2)', class = 'b'),
                       set_prior('normal(5, 5)', class = 'Intercept')))
  
  save(bm1, file = 'Models/bm1.Rda')
  
}else{
  
  load('Models/bm1.Rda')
  
}



summary(bm1)

## Bayes factors:

# Note: the Bayes Factor is BH_10, so values >1 indicate evidence for the alternative, and values <1 indicate 
# evidence in support of the null. Brms reports them the other way around, but I reverse them here because I 
# Think BF_10 reporting is somewhat more common

# W1 length:
BF1 = hypothesis(bm1, hypothesis = 'W1len1 = 0', seed= 1234)
1/BF1$hypothesis$Evid.Ratio

# W2 length:
BF2 = hypothesis(bm1, hypothesis = 'W2len1 = 0', seed= 1234)
1/BF2$hypothesis$Evid.Ratio

# Interaction:
BF3 = hypothesis(bm1, hypothesis = 'W1len1:W2len1 = 0', seed= 1234)
1/BF3$hypothesis$Evid.Ratio


# Launch site:
BF4 = hypothesis(bm1, hypothesis = 'launchSite_c = 0', seed= 1234)
1/BF4$hypothesis$Evid.Ratio


library(ggeffects)

model_results<- ggpredict(bm1, terms = c('W1len', 'W2len'))

plot(model_results)

model_results %>% ggplot(aes(x= x, y= predicted))+
  geom_bar(stat= "identity")



library(tidybayes)
library(ggdist)

get_variables(bm1)

Posterior1<-bm1 %>%
  spread_draws(b_Intercept, b_W1lenshort,b_W2lenshort, `b_W1lenshort:W2lenshort`) %>%
  pivot_longer(cols = 5:7, names_to = 'condition', values_to = 'value')%>%
 # mutate(condition_mean = b_Intercept + value) %>%
  mutate(condition= as.factor(condition),
         condition= fct_relevel(condition,"b_W1lenshort:W2lenshort",
                                "b_W2lenshort", "b_W1lenshort"))%>%
  ggplot(aes(y = condition, x = value)) +
  geom_vline(xintercept = 0, linetype=2)+
  stat_halfeye(color= 'darkred', alpha=0.75)+
  theme_bw(26)+
  scale_y_discrete(label = c('Word 1 length x\nWord 2 length',
                             'Word 2 length\n(short vs long)',
                             'Word 1 length\n(short vs long)'))+
  labs(x= "Regression slope estimate [b]", y= "Condition", 
       title = 'Return-sweep landing positions')+
  theme(plot.title = element_text(hjust = 0.5))#,
        #axis.title.y=element_blank(),
        #axis.text.y=element_blank(),
        #axis.ticks.y=element_blank())
 
## corrective saccade landing positions

if(!file.exists('Models/bm2.Rda')){
  
  bm2<- brm(formula = corr_landStart ~ W1len*W2len + launchSite_c+ (W1len+W2len|sub) + (W1len+W2len|item), data = RS,
            warmup = 1000, iter = 6000, chains = 10,  
            sample_prior = TRUE, seed= 1234, 
            prior =  c(set_prior('normal(0, 2)', class = 'b'),
                       set_prior('normal(5, 5)', class = 'Intercept')))  
  
  save(bm2, file = 'Models/bm2.Rda')
}else{
  load('Models/bm2.Rda')
}



summary(bm2)

## Bayes factors:

# Note: the Bayes Factor is BH_10, so values >1 indicate evidence for the alternative, and values <1 indicate 
# evidence in support of the null. Brms reports them the other way around, but I reverse them here because I 
# Think BF_10 reporting is somewhat more common

# W1 length:
BFc1 = hypothesis(bm2, hypothesis = 'W1len1 = 0', seed= 1234)
1/BFc1$hypothesis$Evid.Ratio

# W2 length:
BFc2 = hypothesis(bm2, hypothesis = 'W2len1 = 0', seed= 1234)
1/BFc2$hypothesis$Evid.Ratio

# Interaction:
BFc3 = hypothesis(bm2, hypothesis = 'W1len1:W2len1 = 0', seed= 1234)
1/BFc3$hypothesis$Evid.Ratio


# Launch site:
BFc4 = hypothesis(bm2, hypothesis = 'launchSite_c = 0', seed= 1234)
1/BFc4$hypothesis$Evid.Ratio


Posterior2<-bm2 %>%
  spread_draws(b_Intercept, b_W1lenshort,b_W2lenshort, `b_W1lenshort:W2lenshort`) %>%
  pivot_longer(cols = 5:7, names_to = 'condition', values_to = 'value')%>%
  # mutate(condition_mean = b_Intercept + value) %>%
  mutate(condition= as.factor(condition),
         condition= fct_relevel(condition,"b_W1lenshort:W2lenshort",
                                "b_W2lenshort", "b_W1lenshort"))%>%
  ggplot(aes(y = condition, x = value)) +
  stat_halfeye(color= 'darkred', alpha=0.75)+
  theme_bw(26)+
  scale_y_discrete(label = c('Word 1 length x\nWord 2 length',
                             'Word 2 length\n(short vs long)',
                             'Word 1 length\n(short vs long)'))+
  labs(x= "Regression slope estimate [b]", y= "Condition", 
       title = 'Corrective saccade landing positions')+
  theme(plot.title = element_text(hjust = 0.5))#,
        #axis.title.y=element_blank(),
        #axis.text.y=element_blank(),
        #axis.ticks.y=element_blank())

library(ggpubr)

figure <- ggarrange(Posterior1, Posterior2, ncol = 1, nrow = 2)

# figure<- figure +
#   scale_y_discrete(label = c('Word 1 length x Word 2 length',
#                              'Word 2 length (short vs long)',
#                              'Word 1 length (short vs long)'))
  

ggsave(filename = 'Plots/posterior_plots.pdf', plot = figure, width = 10, height = 10)



### Corrective saccade probability:

RS<- RS%>%
  mutate(landStart_c= scale(landStart, scale = F)%>%
           as.numeric())
# m3<- glmer(undersweep_prob ~ W1len*W2len + landStart_c+ (1|sub) + (1|item),
#            data = RS, family= binomial)
# summary(m3)

if(!file.exists('Models/bm3.Rda')){
  
  bm3<- brm(formula = undersweep_prob ~ W1len*W2len + landStart_c+(W1len+W2len|sub) + (W1len+W2len|item), data = RS,
            warmup = 1000, iter = 6000, chains = 10,  
            family = bernoulli,
            sample_prior = TRUE, seed= 1234,
            prior =  c(set_prior('normal(0, 0.5)', class = 'b'),
                       set_prior('normal(0, 2)', class = 'Intercept')))
  
  save(bm3, file = 'Models/bm3.Rda')
  
}else{
  
  load('Models/bm3.Rda')
  
}



summary(bm3)

## Bayes factors:

# Note: the Bayes Factor is BH_10, so values >1 indicate evidence for the alternative, and values <1 indicate 
# evidence in support of the null. Brms reports them the other way around, but I reverse them here because I 
# Think BF_10 reporting is somewhat more common

# W1 length:
BFp1 = hypothesis(bm3, hypothesis = 'W1len1 = 0', seed= 1234)
1/BFp1$hypothesis$Evid.Ratio

library(posterior)

draws <- as_draws_df(bm3)

x <- draws$b_W1len1

# Calculate densities on the log scale
log_prior <- dnorm(0, mean = 0, sd = 2, log = TRUE)

log_post <- dnorm(0, mean = mean(x), sd = sd(x),
                  log = TRUE)

# Bayes factor in favour of H1
BF10 <- exp(log_prior - log_post)

BF10

# W2 length:
BFp2 = hypothesis(bm3, hypothesis = 'W2len1 = 0', seed= 1234)
1/BFp2$hypothesis$Evid.Ratio

# Interaction:
BFp3 = hypothesis(bm3, hypothesis = 'W1len1:W2len1 = 0', seed= 1234)
1/BFp3$hypothesis$Evid.Ratio


# Landing site:
BFp4 = hypothesis(bm3, hypothesis = 'landStart_c = 0', seed= 1234)
1/BFp4$hypothesis$Evid.Ratio



