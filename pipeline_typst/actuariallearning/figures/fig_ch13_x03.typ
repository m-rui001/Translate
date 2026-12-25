// 代码截图转录：fig_ch13_x03（R 代码：摩托车数据预处理，19 行）
// 原图 1456×663，顶部横线 (1, 72, 1454)，底部横线 (658, 72, 1453)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 663, 72,
  (1, 72, 1454), (658, 72, 1453),
  (
    "library(CASdatasets)",
    "data(swmotorcycle)",
    "mcdata <- swmotorcycle",
    "mcdata$Gender <- as.factor(mcdata$Gender)",
    "mcdata$Area   <- as.factor(mcdata$Area)",
    "mcdata$Area   <- factor(mcdata$Area,levels(mcdata$Area)[c(1,7,3,6,5,4,2)])",
    "mcdata$Area   <- c(\"Zone 1\",\"Zone 2\",\"Zone 3\",\"Zone 4\",\"Zone 5\",",
    "                          \"Zone 6\",\"Zone 7\")[as.integer(mcdata$Area)]",
    "mcdata$Area       <- as.factor(mcdata$Area)",
    "mcdata$RiskClass  <- as.factor(mcdata$RiskClass)",
    "mcdata$RiskClass  <- factor(mcdata$RiskClass,",
    "               levels(mcdata$RiskClass)[c(1,6,7,3,4,5,2)])",
    "mcdata$RiskClass  <- as.integer(mcdata$RiskClass)",
    "mcdata$BonusClass <- as.integer(as.factor(mcdata$BonusClass))",
    "#",
    "mcdata  <- mcdata[which(mcdata$OwnerAge>=18),]  # only minimal age 18",
    "mcdata$OwnerAge <- pmin(70, mcdata$OwnerAge)    # set maximal age 70",
    "mcdata$VehAge <- pmin(30, mcdata$VehAge)        # set maximal motorcycle age 30",
    "mcdata <- mcdata[which(mcdata$Exposure>0),]     # only positive exposures",
  ),
)
