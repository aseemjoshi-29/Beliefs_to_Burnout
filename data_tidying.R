library(tidyverse)


#Creating Data frames-----------------------------------------------------------

#creating raw dataframe
raw_data <- read.csv("dataset_rp2.csv", header = T)


#growth mindset
gms <- raw_data[, c(4:11)]
names(gms) <- c("A", "B", "C", "D", "E", "F", "G", "H")


#Flow Proneness
sfpq <- raw_data[, c(12:18)]
names(sfpq) <- c("boredom", "balance", "goals", "feedback", "concentration",
                 "control", "enjoyment")


#Grit
tmgs <- raw_data[, c(19:28)]
names(tmgs) <- c("Effort1", "Effort2", "Effort3", "Consistency1", 
                 "Consistency2", "Consistency3", "Adapt1", "Adapt2", "Adapt3", "Adapt4")


#Burnout
mbiss <- raw_data[,c(29:43)]
names(mbiss) <- c("ex1", "ex2", "ex3", "ex4", "ex5",
                  "cyn1", "cyn2", "cyn3", "cyn4",
                  "ie1", "ie2", "ie3", "ie4", "ie5", "ie6")



#Reverse Scoring---------------------------------------------------------------

tmgs$Consistency1<-6-tmgs$Consistency1
tmgs$Consistency2<-6-tmgs$Consistency2
tmgs$Consistency3<-6-tmgs$Consistency3

sfpq$boredom <- 6-sfpq$boredom



#Means-------------------------------------------------------------------------

gms$mean <- rowMeans(gms)
mbiss$mean <- rowMeans(mbiss)
sfpq$mean <- rowMeans(sfpq)
tmgs$mean <- rowMeans(tmgs)


#creating final dataset
finalmeans <- tibble(
  gms = gms$mean,
  mbiss = mbiss$mean,
  sfpq = sfpq$mean,
  tmgs = tmgs$mean
)
