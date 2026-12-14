library(data.table)
library(stringdist)

ENG<-fread("eng-000.txt",fill=TRUE)
dim_ENG<-dim(ENG)

FRA<-fread("fra-000.txt",fill=TRUE)
dim_FRA<-dim(FRA)

DIST<-numeric(110)

for (i in 1:110)
{
  tempENG<-as.character(ENG[i])
  tempFRA<-as.character(FRA[i])
  
  tempDIST<-999999
  for (j in 1:dim_ENG[2]){
    for (k in 1:dim_FRA[2]){
    if ((nchar(tempENG[j])>0)&(nchar(tempFRA[k])>0)){
      
         tempDIST<-min(tempDIST,stringdist(tempFRA[k],tempENG[j]))
      }
    }
  }
  if (tempDIST==999999){
    DIST[i]<-NA
  } else {
    DIST[i]<-tempDIST
  }
}
print(DIST)
write.table(DIST, file = "ENG_FRA.tsv", row.names=FALSE, sep="\t")
