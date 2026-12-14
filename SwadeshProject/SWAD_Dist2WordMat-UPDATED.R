#Updated Swadesh code - now generates clusters alongside the matrices
library(gdata)

for (i in 1:207)
{
  #i=1
  print(i)
  M<-matrix(0,232,232)
  I=0

  for (j in 1:231) {
    M[j,(j+1):232]<-DIST[i,(I+1):(I+232-j)]
    I<-I+232-j
    #print(c(j,I))
  }
  
  for (k in 1:231) {
    for (l in (k+1):232) {
      M[l,k]<-M[k,l]
    }
    
  }
  
  colnames(M)<-LangNames$LangName
  rownames(M)<-LangNames$LangName
  
  BadIndex<-c()
  for (m in 1:232) {
    if (sum(is.na(M[m,])) == 231) {
      BadIndex<-c(BadIndex,m)
    }
  }
  if (length(BadIndex)>0) {
    M<-M[-BadIndex,-BadIndex]
  }
  M<-as.dist(M)
  if (length(which(is.na(M)))>0){
    M[which(is.na(M))]<-max(M, na.rm=TRUE)+1
  }
  
  Cl <- hclust(M, method="complete")
  Clust <- cutree(Cl, h=3)
  
  nam<-paste0("M_",i)
  mv(from = "M", to = nam)
  
  nam<-paste0("Cl_",i)
  mv(from = "Cl", to = nam)
  
  nam<-paste0("Clust_",i)
  mv(from = "Clust", to = nam)
  
}
