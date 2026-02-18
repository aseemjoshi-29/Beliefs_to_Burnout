install.packages("lavaan")
library(tidyverse); library(lavaan); library(rempsyc)
library(corrtable)



#Variable Creation-------------------------------------------------------------

chain_model <- '
 tmgs ~ a1*gms
 sfpq ~ a2*tmgs + b1*gms
 mbiss ~ a3*sfpq + b2*tmgs + c_prime*gms
 
 ind_fullchain := a1 * a2 * a3
 ind_gms_flow := b1 * a3
 ind_gms_grit := a1 * b2
 
 total := c_prime + ind_fullchain + ind_gms_flow + ind_gms_grit
'



#creating bootstrap------------------------------------------------------------

set.seed(777)

bootmodel <- sem(
  chain_model,
  data = finalmeans,
  se = "bootstrap",
  bootstrap = 10000
)


#regular summary
summary(
  bootmodel,
  standardized = T,
  ci = T,
  boot.ci.type = "perc"
)



#Fit indices-------------------------------------------------------------------


fitMeasures(bootmodel, c("cfi", "tli", "rmsea", "srmr"))
