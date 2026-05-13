virus<-read.csv("epiSEIHCRD_combAge.csv")
###The details of this data is in Tutorial_6

head(virus)
ls.str(virus)

virus$t<-as.Date(virus$t, origin="2020-03-01")
head(virus)

virus1<-subset(virus, subset=(virus$t>="2020-07-01" & virus$t<="2020-12-31"))
plot(virus$t,virus1$h, type="l", col="red", xlab="MOnths", ylab="Number of Beds", main="data of virus")

