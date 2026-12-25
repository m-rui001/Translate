// 图 K.17 CISPR 32 1 GHz 以下辐射发射限值（3 m 与 10 m 测量距离）
// 横轴 10–1000 MHz（对数），纵轴 20–60 dBuV/m（线性）
#import "./_kcharts.typ": *

#chart(
  570, 375, 12.4,
  39, 48, 557, 334,
  10, 1000, 20, 60,
  title: (
    "CISPR 32",
    "准峰值。分辨率带宽 = 120kHz。",
    "辐射发射限值 [10m 和 3m 测量距离]",
  ),
  xlabels: ((10, "10"), (100, "100"), (1000, "1000")),
  yticks: (20, 30, 40, 50, 60),
  ylabel: "辐射发射 / dBuV/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.2pt
    // A 类准峰值 @3m（蓝虚线）：50.5 → 57.5
    plot(u, xp, yp, ((30, 50.5), (230, 50.5), (230, 57.5), (1000, 57.5)), col: bl, t: 1.4pt, dash: (5pt, 4pt))
    // B 类准峰值 @3m（橙虚线）：40.5 → 47.5
    plot(u, xp, yp, ((30, 40.5), (230, 40.5), (230, 47.5), (1000, 47.5)), col: org, t: 1.4pt, dash: (5pt, 4pt))
    // A 类准峰值 @10m（蓝实线）：40 → 47
    plot(u, xp, yp, ((30, 40), (230, 40), (230, 47), (1000, 47)), col: bl, t: 1.4pt)
    // B 类准峰值 @10m（橙实线）：30 → 37
    plot(u, xp, yp, ((30, 30), (230, 30), (230, 37), (1000, 37)), col: org, t: 1.4pt)
    // 左端数值标注
    txt(u, xp(30), yp(50.5) - 7, "50.5dBuV/米", size: fs)
    txt(u, xp(30), yp(40.5) - 7, "40.5dBuV/米", size: fs)
    txt(u, xp(30), yp(40) + 8, "40dBuV/米", size: fs)
    txt(u, xp(30), yp(30) - 7, "30dBuV/米", size: fs)
    // 右端数值标注
    txt(u, xp(950), yp(57.5) - 7, "57.5dBuV/米", size: fs, anchor: "right")
    txt(u, xp(950), yp(47.5) - 7, "47.5dBuV/米", size: fs, anchor: "right")
    txt(u, xp(950), yp(47) + 8, "47dBuV/米", size: fs, anchor: "right")
    txt(u, xp(950), yp(37) - 7, "37dBuV/米", size: fs, anchor: "right")
    // 曲线说明
    txt(u, xp(100), yp(50.5) - 7, "A 类准峰值 @ 3m", size: fs)
    txt(u, xp(100), yp(40.5) - 7, "B 类准峰值 @ 3m", size: fs)
    txt(u, xp(100), yp(40) + 8, "A类准峰值@10m", size: fs)
    txt(u, xp(100), yp(30) - 7, "B类准峰值@10m", size: fs)
    // 频率标注
    txt(u, xp(30), yp(25), "30兆赫兹", size: fs)
    txt(u, xp(230), yp(25), "230兆赫", size: fs)
  },
)
