### training data
filename <- paste("http://www.broadinstitute.org/mpr/publications/projects/", "Global_Cancer_Map/GCM_Training.res", sep="")
    dat0 <- read.delim(filename, sep="\t", header=FALSE, skip=3, quote="")
    tmp <- dat0[,1:290]
    tmp <- tmp[, -seq(4, 290, by=2)]
    tmp <- tmp[, -(1:2)]
    train <- t(tmp)
    filename <- paste("http://www.broadinstitute.org/mpr/publications/projects/",
                        "Global_Cancer_Map/GCM_Training.cls", sep="")
    train.classes <- read.table(filename, skip=2)+1
    train.classes <- unlist(train.classes)
    ### test data
       filename <- paste("http://www.broadinstitute.org/mpr/publications/projects/",
                           "Global_Cancer_Map/GCM_Test.res", sep="")
    dat0 <- read.delim(filename, sep="\t", header=FALSE, skip=3, quote="")
    tmp <- dat0[,1:110]
    tmp <- tmp[, -seq(4, 110, by=2)]
    tmp <- tmp[, -(1:2)]
    test <- t(tmp)[1:46,]
    filename <- paste("http://www.broadinstitute.org/mpr/publications/projects/",
                        "Global_Cancer_Map/GCM_Test.cls", sep="")
    test.classes <- read.table(filename, skip=2)+1
    test.classes <- test.classes[test.classes!=15]
    test.classes <- unlist(test.classes)
    ### pre-processing data
       train[train < 20] <- 20
    train[train > 16000] <- 16000
    filter <- apply(train, 2,
                      function(x) if(max(x)/min(x) > 5 && max(x)-min(x) > 500)
                         return(1)
                      else 0)
    train <- train[, filter==1]
    train <- log10(train)
    x <- train
    meanx <- colMeans(x)
    one <- rep(1,nrow(x))
    normx <- sqrt(drop(one %*% (x^2)))
    train <- scale(train, meanx, normx)
    tmp <- cbind(train, train.classes)
    tmp <- cbind(train, train.classes)
    nx <- dim(tmp)[2]
    a0 <- b0 <- 0
    for(k in 1:length(table(train.classes))){
      tmp1 <- subset(tmp, tmp[,nx]==k)
      xc.bar <- colMeans(tmp1[,-nx])   ###average of gene j across class k
      xa.bar <- colMeans(tmp[,-nx])    ### average of gene j across all samples
      a0 <- a0 + dim(tmp1)[1] * ((xc.bar - xa.bar)^2)
      b0 <- b0 + colSums((tmp[,-nx] - xc.bar)^2)
   }
    bw <- a0/b0
    npre <- nx - 1  ### use all genes and ignore bw values
    bw1 <- order(bw, decreasing=TRUE)[1:npre]
    train <- train[,bw1]
    test[test < 20] <- 20
    test[test > 16000] <- 16000
    test <- test[, filter==1]
    test <- log10(test)
    test <- scale(test, meanx, normx)[, bw1]
    test <- as.data.frame(test)
    colnames(train) <- paste("x", 1:dim(train)[2], sep="")
    colnames(test) <- paste("x", 1:dim(test)[2], sep="")
