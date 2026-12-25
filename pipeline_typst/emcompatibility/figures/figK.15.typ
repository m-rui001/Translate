// 图 K.15 CISPR 32 电信/LAN 端口传导发射电压限值
// 横轴 0.1–100 MHz（对数），纵轴 60–100 dBuV（线性）
#import "./_kcharts.typ": *

#chart(
  611, 474, 12.8,
  48, 63, 601, 422,
  0.1, 100, 60, 100,
  title: (
    "CISPR 32",
    "平均和准峰值。分辨率带宽 = 9kHz。",
    "传导发射电压限值 [电信/LAN 端口]",
  ),
  xlabels: ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (60, 70, 80, 90, 100),
  ylabel: "传导发射/dBuV",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.8pt
    // A 类准峰值（蓝虚线）：0.15–0.5 MHz 斜坡 97→87；0.5–30 MHz 87
    plot(u, xp, yp, ((0.15, 97), (0.5, 87), (30, 87)), col: bl, t: 1.4pt, dash: (5pt, 4pt))
    // A 类平均值（蓝实线）：0.15–0.5 斜坡 84→74；0.5–30 为 74
    plot(u, xp, yp, ((0.15, 84), (0.5, 74), (30, 74)), col: bl, t: 1.4pt)
    // B 类准峰值（橙虚线）与 A 类平均值重合：84→74；74
    plot(u, xp, yp, ((0.15, 84), (0.5, 74), (30, 74)), col: org, t: 1.4pt, dash: (4pt, 4pt))
    // B 类平均值（橙实线）：74→64；64
    plot(u, xp, yp, ((0.15, 74), (0.5, 64), (30, 64)), col: org, t: 1.4pt)
    // 左侧数值标注
    txt(u, xp(0.15), yp(97) - 8, "97dBuV", size: fs, anchor: "left")
    txt(u, xp(0.15), yp(84) - 8, "84dBuV", size: fs, anchor: "left")
    txt(u, xp(0.15), yp(74) - 8, "74dBuV", size: fs, anchor: "left")
    // 右侧数值标注
    txt(u, xp(25), yp(87) - 8, "87dBuV", size: fs)
    txt(u, xp(25), yp(74) - 8, "74dBuV", size: fs)
    txt(u, xp(25), yp(64) - 8, "64dBuV", size: fs)
    // 频率标注
    txt(u, xp(0.15), yp(66), "0.15兆赫", size: fs, anchor: "left")
    txt(u, xp(0.5), yp(61.5), "0.5兆赫", size: fs, anchor: "right")
    txt(u, xp(29), yp(61.5), "30兆赫兹", size: fs)
    // 曲线类别标注
    txt(u, xp(1.1), yp(88.5), "A类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(75.8), "A 类平均，B 类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(65.8), "B 级平均", size: fs, anchor: "left")
  },
)
