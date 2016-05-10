Consider the `caret::tecator` dataset, which contains samples spectrometric curve of absorbances of 215 pieces of finely chopped meat, along with their water, fat and protein content. Absorption data has not been measured continuously, but instead 100 distinct wavelengths were obtained. The following figure shows a sample of 10 such spectrometric curves.

[[https://github.com/haziqjamil/iprior/blob/master/images/Rplot8.jpg]]

```r
library(caret)
data(tecator)
endpoints <- as.data.frame(endpoints)
colnames(endpoints) <- c("water", "fat", "protein")

### Plot of 10 random spectra predicting fat content 
### (reproduced from package caret, v6.0-68)
set.seed(1)
inSubset <- sample(1:dim(endpoints)[1], 10)
 
absorpSubset <- absorp[inSubset,]
endpointSubset <- endpoints$fat[inSubset]
 
newOrder <- order(absorpSubset[,1])
absorpSubset <- absorpSubset[newOrder,]
endpointSubset <- endpointSubset[newOrder]
 
plotColors <- rainbow(10)
 
plot(absorpSubset[1,], type = "n", ylim = range(absorpSubset), xlim = c(0, 105), xlab = "Wavelength index", ylab = "Absorption")
for(i in 1:10){
   points(absorpSubset[i,], type = "l", col = plotColors[i], lwd = 2)
   text(105, absorpSubset[i,100], endpointSubset[i], col = plotColors[i])
}
title("Fat content predictor profiles for 10 random samples")
```

We will fit an I-prior curve on this dataset to predict fat content with three different kernels: 1) Canonical, 2) FBM (gamma = 0.5) and 3) FBM (gamma = 0.99). First differences of the wavelengths were taken and fitted. 

## Model 1: Canonical kernel

```r
### Prepare data for iprior
### n=215. Use first 160 for training
absorpTrain <- -t(diff(t(absorp)))	#this takes first differences using diff()
absorpTest <- absorpTrain[161:215,]
absorpTrain <- absorpTrain[1:160,]

fatTrain <- endpoints$fat[1:160]
fatTest <- endpoints$fat[161:215]

### Fit model
mod1 <- iprior(x=absorpTrain, y=fatTrain, one.lam=T, progress="full", lambda=3800, psi=0.12)
RMSE.Train1 <- mod1$sigma	#RMSE of training set
fatTestPredicted1 <- predict(mod1, absorpTest)
RMSE.Test1 <- sqrt(mean((fatTestPredicted1 - fatTest)^2)) #RMSE of test set
```

```r
> summary(mod1)

Call:
iprior(x = absorpTrain, y = fatTrain, one.lam = T)

RKHS used:
Canonical (X1, X2, X3, X4, X5, X6, X7, X8, X9, X10, X11, X12, X13, X14, X15, X16, X17, X18, X19, X20, X21, X22, X23, X24, X25, X26, X27, X28, X29, X30, X31, X32, X33, X34, X35, X36, X37, X38, X39, X40, X41, X42, X43, X44, X45, X46, X47, X48, X49, X50, X51, X52, X53, X54, X55, X56, X57, X58, X59, X60, X61, X62, X63, X64, X65, X66, X67, X68, X69, X70, X71, X72, X73, X74, X75, X76, X77, X78, X79, X80, X81, X82, X83, X84, X85, X86, X87, X88, X89, X90, X91, X92, X93, X94, X95, X96, X97, X98, X99) 
with a single scale parameter.

Residuals:
     Min.   1st Qu.    Median   3rd Qu.      Max. 
-10.42000  -1.59400   0.08577   1.81100   7.39400 

            Estimate     S.E.      z P[|Z>z|]    
(Intercept)   17.293    0.225 76.867   <2e-16 ***
lambda      3846.056 1797.344  2.140    0.032 *  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

EM converged to within 1e-07 tolerance. No. of iterations: 928
Standard deviation of errors: 2.846 with S.E.: 0.1659
T2 statistic: 5.494 on ??? degrees of freedom.
Log-likelihood value: -409.3242 

```

## Model 2: FBM kernel with gamma = 0.5

```r
mod2 <- iprior(x=absorpTrain, y=fatTrain, one.lam=T, kernel="FBM", gam=0.5, progress="full", maxit=1000, lambda= 0.29999463, psi= 2541.82098)
update(mod2, progress="full")
summary(mod2)
RMSE.Train2 <- mod2$sigma	#RMSE of training set
fatTestPredicted2 <- predict(mod2, absorpTest)
RMSE.Test2 <- sqrt(mean((fatTestPredicted2 - fatTest)^2)) #RMSE of test set
```
 
```r
> summary(mod2)

Call:
iprior(x = absorpTrain, y = fatTrain, one.lam = T)

RKHS used:
Fractional Brownian Motion with Hurst coef. 0.99 (X1, X2, X3, X4, X5, X6, X7, X8, X9, X10, X11, X12, X13, X14, X15, X16, X17, X18, X19, X20, X21, X22, X23, X24, X25, X26, X27, X28, X29, X30, X31, X32, X33, X34, X35, X36, X37, X38, X39, X40, X41, X42, X43, X44, X45, X46, X47, X48, X49, X50, X51, X52, X53, X54, X55, X56, X57, X58, X59, X60, X61, X62, X63, X64, X65, X66, X67, X68, X69, X70, X71, X72, X73, X74, X75, X76, X77, X78, X79, X80, X81, X82, X83, X84, X85, X86, X87, X88, X89, X90, X91, X92, X93, X94, X95, X96, X97, X98, X99) 
with a single scale parameter.

Residuals:
    Min.  1st Qu.   Median  3rd Qu.     Max. 
-0.89750 -0.18670  0.01049  0.18470  0.79450 

             Estimate      S.E.     z P[|Z>z|]    
(Intercept)    17.293    22.153 0.781    0.435    
lambda      23755.978  2489.400 9.543   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

EM converged to within 1e-07 tolerance. No. of iterations: 9246
Standard deviation of errors: 0.424 with S.E.: 0.0335
T2 statistic: 69.03 on ??? degrees of freedom.
Log-likelihood value: -271.7223 

```

## Model 3: FBM kernel with rough MLE of gamma = 0.85

```r
mod3 <- iprior(x=absorpTrain, y=fatTrain, one.lam=T, progress="full", kernel="FBM", gam=0.99, lambda= 23752.1696, psi= 5.56280784)
summary(mod3)
RMSE.Train3 <- mod3$sigma	#RMSE of training set
fatTestPredicted3 <- predict(mod3, absorpTest)
RMSE.Test3 <- sqrt(mean((fatTestPredicted3 - fatTest)^2)) #RMSE of test set
```

```r
> summary(mod3)

Call:
iprior(x = absorpTrain, y = fatTrain, one.lam = T)

RKHS used:
Fractional Brownian Motion with Hurst coef. 0.99 (X1, X2, X3, X4, X5, X6, X7, X8, X9, X10, X11, X12, X13, X14, X15, X16, X17, X18, X19, X20, X21, X22, X23, X24, X25, X26, X27, X28, X29, X30, X31, X32, X33, X34, X35, X36, X37, X38, X39, X40, X41, X42, X43, X44, X45, X46, X47, X48, X49, X50, X51, X52, X53, X54, X55, X56, X57, X58, X59, X60, X61, X62, X63, X64, X65, X66, X67, X68, X69, X70, X71, X72, X73, X74, X75, X76, X77, X78, X79, X80, X81, X82, X83, X84, X85, X86, X87, X88, X89, X90, X91, X92, X93, X94, X95, X96, X97, X98, X99, X100) 
with a single scale parameter.

Residuals:
   Min. 1st Qu.  Median 3rd Qu.    Max. 
-18.250  -7.705  -2.380   6.108  30.580 

            Estimate     S.E.      z P[|Z>z|]    
(Intercept) -26.4395   7.8577 -3.365    0.001 ***
lambda        0.0238   0.0144  1.649    0.099 .  
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

EM converged to within 1e-07 tolerance. No. of iterations: 4161
Standard deviation of errors: 11.04 with S.E.: 0.606
T2 statistic: 1.308 on ??? degrees of freedom.
Log-likelihood value: -615.4772 

```

## Summary

```r
tab <- c(mod1$log.lik, RMSE.Train1, RMSE.Test1)
tab <- rbind(tab, c(mod2$log.lik,RMSE.Train2, RMSE.Test2))
tab <- rbind(tab, c(mod3$log.lik,RMSE.Train3, RMSE.Test3))
rownames(tab) <- c("Canonical", "FBM gam=0.5", "FBM gam=0.99")
colnames(tab) <- c("Log-lik", "Training", "Test")
```

```r
> tab #Showing log-likelihood values and RMSE for the three models
                   Log-lik   Training      Test
Canonical        -409.3242 2.84572507 3.2407539
FBM gam=0.5      -243.6796 0.01983435 0.8587404
FBM gam=0.99     -271.7223 0.42400557 0.7065438
```