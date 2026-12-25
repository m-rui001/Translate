// 图 K.16 CISPR 32 电信/LAN 端口传导发射电流限值
// 横轴 0.1–100 MHz（对数），纵轴 10–60 dBuA（线性）
#import "./_kcharts.typ": *

#chart(
  607, 385, 12.8,
  42, 49, 597, 342,
  0.1, 100, 10, 60,
  title: (
    "CISPR 32",
    "平均和准峰值。分辨率带宽 = 9kHz。",
    "传导发射电流限值 [电信/LAN 端口]",
  ),
  xlabels: ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (10, 20, 30, 40, 50, 60),
  ylabel: "传导发射/dBuA",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.8pt
    // A 类准峰值（蓝虚线）：0.15–0.5 MHz 斜坡 53→43；0.5–30 MHz 43
    plot(u, xp, yp, ((0.15, 53), (0.5, 43), (30, 43)), col: bl, t: 1.4pt, dash: (5pt, 4pt))
    // A 类平均值（蓝实线）：0.15–0.5 斜坡 40→30；0.5–30 为 30
    plot(u, xp, yp, ((0.15, 40), (0.5, 30), (30, 30)), col: bl, t: 1.4pt)
    // B 类准峰值（橙虚线）与 A 类平均值重合：40→30；30
    plot(u, xp, yp, ((0.15, 40), (0.5, 30), (30, 30)), col: org, t: 1.4pt, dash: (4pt, 4pt))
    // B 类平均值（橙实线）：0.5–30 MHz 为 20
    plot(u, xp, yp, ((0.5, 20), (30, 20)), col: org, t: 1.4pt)
    // 数值标注
    txt(u, xp(0.15), yp(53) - 8, "53dBuA", size: fs, anchor: "left")
    txt(u, xp(0.15), yp(40) - 8, "40分贝", size: fs, anchor: "left")
    txt(u, xp(25), yp(43) - 8, "43dBuA", size: fs)
    txt(u, xp(0.46), yp(21.5), "20分贝", size: fs)
    txt(u, xp(25), yp(21.5), "20分贝", size: fs)
    // 频率标注
    txt(u, xp(0.15), yp(33), "0.15兆赫", size: fs, anchor: "left")
    txt(u, xp(0.5), yp(12.5), "0.5兆赫", size: fs)
    txt(u, xp(28), yp(12.5), "30兆赫兹", size: fs)
    // 曲线类别标注
    txt(u, xp(1.1), yp(44.5), "A类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(31.5), "A 类平均，B 类准峰值", size: fs, anchor: "left")
    txt(u, xp(1.1), yp(21.5), "B 级平均", size: fs, anchor: "left")
  },
)
