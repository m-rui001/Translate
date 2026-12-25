// 图 K.14 CISPR 32 市电端口传导发射限值（A/B 类，准峰值与平均值）
// 横轴 0.1–100 MHz（对数），纵轴 45–85 dBuV（线性）
#import "./_kcharts.typ": *

#chart(
  611, 486, 12.8,
  42, 61, 600, 434,
  0.1, 100, 45, 85,
  title: (
    "CISPR 32",
    "平均和准峰值。分辨率带宽 = 9kHz。",
    "传导发射限值 [电源端口]",
  ),
  xlabels: ((0.1, "0.1"), (0.5, "0,5"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (45, 55, 65, 75, 85),
  ylabel: "传导发射/dBuV",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.8pt
    // A 类准峰值（蓝虚线）：0.15–0.5 MHz 79 dBuV；0.5–30 MHz 73 dBuV
    plot(u, xp, yp, ((0.15, 79), (0.5, 79), (0.5, 73), (30, 73)), col: bl, t: 1.4pt, dash: (5pt, 4pt))
    // A 类平均值（蓝实线）：66 → 60 dBuV
    plot(u, xp, yp, ((0.15, 66), (0.5, 66), (0.5, 60), (30, 60)), col: bl, t: 1.4pt)
    // B 类准峰值（橙虚线）：0.15–0.5 斜坡 66→56；0.5–5 为 56；5–30 为 60
    plot(u, xp, yp, ((0.15, 66), (0.5, 56), (5, 56), (5, 60), (30, 60)), col: org, t: 1.4pt, dash: (5pt, 4pt))
    // B 类平均值（橙实线）：0.15–0.5 斜坡 56→46；0.5–5 为 46；5–30 为 50
    plot(u, xp, yp, ((0.15, 56), (0.5, 46), (5, 46), (5, 50), (30, 50)), col: org, t: 1.4pt)
    // 数值标注
    txt(u, xp(0.15), yp(79) - 9, "79dBuV", size: fs, anchor: "left")
    txt(u, xp(0.45), yp(79) - 9, "79dBuV", size: fs)
    txt(u, xp(0.15), yp(66) - 9, "66dBuV", size: fs, anchor: "left")
    txt(u, xp(0.45), yp(66) - 9, "66dBuV", size: fs)
    txt(u, xp(0.15), yp(56) - 6, "56dBuV", size: fs, anchor: "left")
    txt(u, xp(0.45), yp(56) - 9, "56dBuV", size: fs)
    txt(u, xp(0.35), yp(46) - 7, "46dBuV", size: fs)
    txt(u, xp(25), yp(60) - 9, "60dBuV", size: fs)
    txt(u, xp(25), yp(50) - 9, "50dBuV", size: fs)
    // 频率标注
    txt(u, xp(0.15), yp(52), "0.15兆赫", size: fs, anchor: "left")
    txt(u, xp(30), yp(47.5), "30兆赫兹", size: fs)
    // 曲线类别标注
    txt(u, xp(1.1), yp(72), "A类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(60.5), "A 类平均", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(56) - 7, "B类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(46) - 7, "B 级平均", size: fs, anchor: "left")
  },
)
