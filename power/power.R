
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


options(scipen = 999)

data_loss<- 0.10 #simulate data loss by excluding x% of data points from simulation
ES_reduction<- 0.5 # simulate 60% of observed effect size
# Motivation Vasilev at al. used speech that had ~ 180 wpm, compared to 90 wpm in
# the present study. If distraction is a function of the words present in the lyrics
# we may expect half of the effect size

NSim= 10 # number of simulations
nsub= 100  # number of subjects (multiple of 10)


RS$font_size<- ifelse(is.element(RS$cond, c(1,3)), "small", "large")
RS$font_size<- as.factor(RS$font_size)

# Total viewing time:
summary(m1<- lmer(LandStartLet~ font_size + (font_size|sub) + (1|item),
                    data = RS))


##simulations:

# parameters:
b <- coef(summary(m1))[,1] # fixed intercept and slopes
b[2]<- 0.5 # half letter

RE <- VarCorr(m1) # random effects
s <- 3.5820 # residual sd


# create fake dataset (placeholder):
df= extend(m1, along ="sub", n = nsub) # extend current to n subjects
df= getData(df) # get dataset from model

df<- subset(df, item<96)

# simulate data loss:
df= df[-sample(nrow(df), round(data_loss*nrow(df))), ]

# set up contrast coding:

df$font_size<- as.factor(df$font_size)
levels(df$font_size)
contrasts(df$font_size)


# make fake data:
model1 <- makeLmer(LandStartLet~ font_size + (font_size|sub) + (1|item),
                   fixef=b, VarCorr= RE, sigma=s, data=df)
summary(model1)



sim_data<- getData(model1)

pc1<- powerCurve(model1, nsim=NSim, test = fixed(xname = 'font_sizesmall',
                                                 method = "z"),
                 along = 'sub', breaks= seq(30, 100, 10))
save(pc1, file= 'power/PC_TVT.Rda')

plot(pc1)


