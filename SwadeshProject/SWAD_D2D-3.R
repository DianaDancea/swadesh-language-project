library(data.table)
library(stringdist)

options(warn=1)
FILENAME<-fread("_LatinLanguages232.txt",fill=TRUE) #CHANGE FILENAME HERE

dim_FN<-dim(FILENAME)

DIST<-matrix(0,207,dim_FN[1]*(dim_FN[1]-1)/2)
COMPNAMES<-character(dim_FN[1]*(dim_FN[1]-1)/2)

for (p in 1:(dim_FN[1]-1)) {
  for (q in (p+1):dim_FN[1]) {
    
    INDEX<-(p-1)*(dim_FN[1]-1-p/2)+q-1
    
LANG1<-as.data.frame(fread(as.character(FILENAME[p]),fill=TRUE))
LANG1<-as.data.frame(LANG1[,colSums(is.na(LANG1))==0])
#print(head(LANG1))
dim_1<-dim(LANG1)

LANG2<-as.data.frame(fread(as.character(FILENAME[q]),fill=TRUE))
LANG2<-as.data.frame(LANG2[,colSums(is.na(LANG2))==0])
#print(head(LANG2))
dim_2<-dim(LANG2)

COMPNAMES[INDEX]<-paste(FILENAME[p],"vs",FILENAME[q])
print(COMPNAMES[INDEX])

for (i in 1:207)
{

  temp1<-as.character(LANG1[i,])
  for (a in 1:dim_1[2]){
    if (is.na(temp1[a])){temp1[a]=""}}

  temp2<-as.character(LANG2[i,])
  for (b in 1:dim_2[2]){
    if (is.na(temp2[b])){temp2[b]=""}}

  tempDIST<-999999
  for (j in 1:dim_1[2]){
    for (k in 1:dim_2[2]){
    if ((nchar(temp1[j])>0)&(nchar(temp2[k])>0)){
         tempDIST<-min(tempDIST,stringdist(temp2[k],temp1[j]))
      }
    }
  }
  if (tempDIST==999999){
    DIST[i,INDEX]<-NA
  } else {
    DIST[i,INDEX]<-tempDIST
  }
}

  }
}

#write.table(DIST, file = "ALL_DIST_TEMP.tsv", row.names=FALSE, sep="\t")
#write.table(COMPNAMES, file = "ALL_COMPNAME_TEMP.tsv", row.names=FALSE, sep="\t")
