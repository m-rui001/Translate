// 代码截图转录：fig_ch13_x01（R 代码：数据预处理，16 行）
// 原图 1456×568，顶部横线 (1, 72, 1454)，底部横线 (558, 72, 1454)。
#import "/fig_code_kit.typ": codefig

#codefig(
  1456, 568, 72,
  (1, 72, 1454), (558, 72, 1454),
  (
    "#",
    "data(freMTPL2freq)",
    "dat <- freMTPL2freq[, -2]",
    "dat$VehGas <- factor(dat$VehGas)",
    "data(freMTPL2sev)",
    "sev <- freMTPL2sev",
    "sev$ClaimNb <- 1",
    "dat0 <- aggregate(sev, by=list(IDpol=sev$IDpol), FUN = sum)[c(1,3:4)]",
    "names(dat0)[2] <- \"ClaimTotal\"",
    "dat <- merge(x=dat, y=dat0, by=\"IDpol\", all.x=TRUE)",
    "dat[is.na(dat)] <- 0",
    "dat <- dat[which(dat$ClaimNb <=5),]",
    "dat$Exposure <- pmin(dat$Exposure, 1)",
    "sev <- sev[which(sev$IDpol %in% dat$IDpol), c(1,2)]",
    "dat$VehBrand <- factor(dat$VehBrand, levels=c(\"B1\",\"B2\",\"B3\",\"B4\",\"B5\",\"B6\",",
    "                                 \"B10\",\"B11\",\"B12\",\"B13\",\"B14\"))",
  ),
)
