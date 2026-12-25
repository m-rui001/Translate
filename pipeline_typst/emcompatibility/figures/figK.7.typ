// 图 K.7 CISPR 11 第 1 组 A 类设备直流电源端口传导发射电流限值
// 横轴 0.1–100 MHz（对数），纵轴 30–100 dBuA（线性）
#import "./_kcharts.typ": *

#chart(
  630, 483, 12.8,
  45, 63, 619, 447,
  0.1, 100, 30, 100,
  title: (
    "CISPR 11",
    "第 1 组. A 类。",
    "传导发射电流限值 [直流电源端口]",
  ),
  xlabels: ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (30, 40, 50, 60, 70, 80, 90, 100),
  ylabel: "传导发射/dBuA",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.8pt
    // 黑虚线：>75 kVA，准峰值
    plot(u, xp, yp, ((0.15, 88.5), (5, 78.5), (30, 61.5)), col: ink, t: 1.3pt, dash: (4pt, 3pt))
    // 黑实线：>75 kVA，平均值
    plot(u, xp, yp, ((0.15, 78), (5, 68), (30, 48)), col: ink, t: 1.3pt)
    // 橙虚线：>20 kVA、≤75 kVA，准峰值
    plot(u, xp, yp, ((0.15, 72), (5, 62), (30, 45)), col: org, t: 1.3pt, dash: (4pt, 3pt))
    // 橙实线：>20 kVA、≤75 kVA，平均值
    plot(u, xp, yp, ((0.15, 62), (5, 52), (30, 32)), col: org, t: 1.3pt)
    // 左侧起点数值标注
    txt(u, xp(0.17), yp(88.5) - 9, "88分贝", size: fs, anchor: "left")
    txt(u, xp(0.17), yp(78) - 9, "78分贝", size: fs, anchor: "left")
    txt(u, xp(0.17), yp(72) - 9, "72dBuA", size: fs, anchor: "left")
    txt(u, xp(0.17), yp(62) - 9, "62dBuA", size: fs, anchor: "left")
    // 曲线说明（沿曲线略倾斜）
    txt(u, xp(0.33), yp(86.3), "第 1 组 (>75kVA)，准峰值。", size: fs, anchor: "left", angle: -7deg)
    txt(u, xp(0.33), yp(75.6), "第 1 组 (>75kVA)，平均。", size: fs, anchor: "left", angle: -6deg)
    txt(u, xp(0.33), yp(69.8), "第 1 组（>20kVA，≤75kVA），准峰值。", size: fs, anchor: "left", angle: -6deg)
    txt(u, xp(0.33), yp(60.0), "第 1 组（>20kVA，≤75kVA），平均。", size: fs, anchor: "left", angle: -6deg)
    // 5 MHz 折点处数值标注
    txt(u, xp(5.1), yp(79.5), "78分贝", size: fs, anchor: "left")
    txt(u, xp(5.1), yp(67), "67dBuA", size: fs, anchor: "left")
    txt(u, xp(5.1), yp(61), "62dBuA", size: fs, anchor: "left")
    txt(u, xp(5.1), yp(51), "52dBuA", size: fs, anchor: "left")
    // 30 MHz 终点数值标注
    txt(u, xp(31.5), yp(61.5), "61dBuA", size: fs, anchor: "left")
    txt(u, xp(31.5), yp(48.5), "48分贝", size: fs, anchor: "left")
    txt(u, xp(31.5), yp(43.2), "45分贝", size: fs, anchor: "left")
    txt(u, xp(31.5), yp(32), "32dBuA", size: fs, anchor: "left")
    // 频率标注
    txt(u, xp(0.15), yp(56), "0.15兆赫", size: fs, anchor: "right")
    txt(u, xp(4.8), yp(47.5), "5兆赫兹", size: fs, anchor: "right")
    txt(u, xp(30), yp(27.5), "30兆赫兹", size: fs)
    // 无直流端口限值说明
    txt(u, xp(0.45), yp(44.5), "A 类、1 组、≤20kVA 直流端口无限制", size: fs, anchor: "left")
  },
)
