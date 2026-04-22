library(tidyverse)


#Function for DF creation -------------------------------------------------


rawtodfs <- function(df, list_sep, name){
  L <- list()
  for(i in 1:length(list_sep)){
    n <- list_sep[[i]]
    L[[i]] <- df[, n, drop = FALSE]
  }
  names(L) <- name
  return(L)
}



#Creating Data frames-----------------------------------------------------------

#creating raw dataframe
raw_data <- read.csv("D:/RProjects/dataset_rp2.csv", header = T)


alldata <- rawtodfs(raw_data, list(c(4:11), c(12:18), c(19:28), c(29:43)),
                    name = c("gms", "sfpq", "tmgs", "mbiss"))

#growth mindset
names(alldata$gms) <- c("A", "B", "C", "D", "E", "F", "G", "H")


#Flow Proneness
names(alldata$sfpq) <- c("boredom", "balance", "goals", "feedback", "concentration",
                 "control", "enjoyment")


#Grit
names(alldata$tmgs) <- c("Effort1", "Effort2", "Effort3", "Consistency1", 
                 "Consistency2", "Consistency3", "Adapt1", "Adapt2", "Adapt3", "Adapt4")


#Burnout
names(alldata$mbiss) <- c("ex1", "ex2", "ex3", "ex4", "ex5",
                  "cyn1", "cyn2", "cyn3", "cyn4",
                  "ie1", "ie2", "ie3", "ie4", "ie5", "ie6")



#Reverse Scoring---------------------------------------------------------------

alldata$tmgs[, c("Consistency1", "Consistency2", "Consistency3")] <- map(
  alldata$tmgs[, c("Consistency1", "Consistency2", "Consistency3")], ~ 6 - .x)

alldata$sfpq$boredom <- 6 - alldata$sfpq$boredom



#Means-------------------------------------------------------------------------

alldata$gms$mean <- rowMeans(alldata$gms)
alldata$mbiss$mean <- rowMeans(alldata$mbiss)
alldata$sfpq$mean <- rowMeans(alldata$sfpq)
alldata$tmgs$mean <- rowMeans(alldata$tmgs)


#creating final dataset
finalmeans <- tibble(
  gms = alldata$gms$mean,
  mbiss = alldata$mbiss$mean,
  sfpq = alldata$sfpq$mean,
  tmgs = alldata$tmgs$mean
)
