
rm(list= ls())

load("power/Return_Sweep.Rda")


# load/ install required packages:
packages= c("simr", "MASS", "readr", 'lme4') # list of used packages:

for(i in 1:length(packages)){
  
  if(packages[i] %in% rownames(installed.packages())==FALSE){
    install.packages(packages[i])
    library(packages[i], character.only=TRUE)
  }else{
    library(packages[i], character.only=TRUE)
  }
}

factor <- rep(c("short", "long"), 1)
items <- 1:92
subjects<- 1:40
b= c(5.4653336, 0.7499568)# intercept, slope
VarCorr= as.matrix(VarCorr(m1))
s= 3.5820

X <- expand.grid(factor=factor, item=items, sub= subjects)

model1 <- makeLmer(y ~ factor + (factor|sub)+ (1|item), 
                   fixef=b, VarCorr=V1, sigma=s, data=X)
print(model1)



options(scipen = 999)

data_loss<- 0.10 #simulate data loss by excluding x% of data points from simulation
ES_reduction<- 0.5 # simulate 60% of observed effect size
# Motivation Vasilev at al. used speech that had ~ 180 wpm, compared to 90 wpm in
# the present study. If distraction is a function of the words present in the lyrics
# we may expect half of the effect size

NSim= 20 # number of simulations
nsub= 100  # number of subjects (multiple of 10)


RS$W1<- ifelse(is.element(RS$cond, c(1,3)), "short", "long")
RS$W1<- as.factor(RS$W1)
RS$W2<- RS$W1


contrasts(RS$W1)
contrasts(RS$W2)


# Landing position:
summary(m1<- lmer(LandStartLet~ W1 + (W1|sub) + (1|item),
                    data = RS))

library(ggeffects)

plot(ggeffect(m1, terms = c('W1')))

##simulations:

# parameters:
b <- coef(summary(m1))[,1] # fixed intercept and slopes
b[2]<- 0.5 # half letter
b[3]<- 0.5 # half letter
b[4]<- 0.5 # half letter

RE <- VarCorr(m1) # random effects
s <- 3.5820 # residual sd


# create fake dataset (placeholder):
df= extend(m1, along ="sub", n = nsub) # extend current to n subjects
df= getData(df) # get dataset from model

df<- subset(df, item<92)

# simulate data loss:
df= df[-sample(nrow(df), round(data_loss*nrow(df))), ]

# set up contrast coding:

df$W1<- as.factor(df$W1)
levels(df$W1)
contrasts(df$W1)


df$W2<- as.factor(df$W2)
levels(df$W2)
contrasts(df$W2)



# make fake data:
model1 <- makeLmer(LandStartLet~ W1*W2 + (W1|sub) + (1|item),
                   fixef=b, VarCorr= RE, sigma=s, data=df)
summary(model1)



sim_data<- getData(model1)

pc1<- powerCurve(model1, nsim=NSim, test = fixed(xname = 'font_sizesmall',
                                                 method = "z"),
                 along = 'sub', breaks= seq(30, 100, 10))
save(pc1, file= 'power/PC_TVT.Rda')

plot(pc1)


df<- data.frame('1st'= c('short', 'short', 'long', 'long'),
                '2nd'= c('short', 'long', 'short', 'long'),
                mean= c(5, 10, 7, 8))

library(tidyverse)
df %>% ggplot(aes(x= X2nd, y= mean, color= X1st, group= X1st))+
  geom_point()+
  geom_line()


