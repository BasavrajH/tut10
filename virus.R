virus<-read.csv("epiSEIHCRD_combAge.csv")
###The details of this data is in Tutorial_6

head(virus)
ls.str(virus)

virus$t<-as.Date(virus$t, origin="2020-03-01")
head(virus)

virus1<-subset(virus, subset=(virus$t>="2020-07-01" & virus$t<="2020-12-31"))
plot(virus1$t,virus1$H, type="l", col="red", xlab="MOnths", ylab="Number of Beds", main="data of virus")
head(virus1)
lines(virus1$t, virus1$C, col="violet")

lines(virus1$t, virus1$D, col="black")

legend("topright",
       legend=c("Hospitalized","Critical","Dead"),
       col=c("red","violet","black"),
       lty=1)