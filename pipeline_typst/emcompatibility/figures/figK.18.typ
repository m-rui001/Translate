// 图 K.18 CISPR 32 1 GHz 以上辐射发射限值（3 m 测量距离）
// 横轴 1–6 GHz（线性），纵轴 45–85 dBuV/m（线性）
#import "./_kcharts.typ": *

#chart(
  607, 390, 12.6,
  42, 51, 604, 349,
  1, 6, 45, 85,
  xlog: false,
  title: (
    "CISPR 32",
    "平均值和峰值。分辨率带宽 = 1MHz。",
    "辐射发射限值 [1 GHz 以上]",
  ),
  xlabels: ((1, "1"), (2, "2"), (3, "3"), (4, ""), (5, ""), (6, "6")),
  yticks: (45, 55, 65, 75, 85),
  xlabel: "频率/GHz",
  ylabel: "辐射发射 / dBuV/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let org = rgb("#e07b1a")
    let fs = 5.4pt
    // A 类峰值 @3m：1–3 GHz 76，3–6 GHz 80
    plot(u, xp, yp, ((1, 76), (3, 76), (3, 80), (6, 80)), col: bl, t: 1.4pt, dash: (5pt, 4pt))
    // B 类峰值 @3m：70 → 74
    plot(u, xp, yp, ((1, 70), (3, 70), (3, 74), (6, 74)), col: org, t: 1.4pt, dash: (5pt, 4pt))
    // A 类平均值 @3m：56 → 60
    plot(u, xp, yp, ((1, 56), (3, 56), (3, 60), (6, 60)), col: bl, t: 1.4pt)
    // B 类平均值 @3m：50 → 54
    plot(u, xp, yp, ((1, 50), (3, 50), (3, 54), (6, 54)), col: org, t: 1.4pt)
    // 左端数值标注
    txt(u, xp(1.05), yp(76) - 7, "76dBuV/米", size: fs, anchor: "left")
    txt(u, xp(1.05), yp(70) - 7, "70dBuV/米", size: fs, anchor: "left")
    txt(u, xp(1.05), yp(56) - 7, "56dBuV/米", size: fs, anchor: "left")
    txt(u, xp(1.05), yp(50) - 7, "50dBuV/米", size: fs, anchor: "left")
    // 右端数值标注
    txt(u, xp(3.1), yp(80) - 7, "80dBuV/米", size: fs, anchor: "left")
    txt(u, xp(3.1), yp(74) - 7, "74dBuV/米", size: fs, anchor: "left")
    txt(u, xp(3.1), yp(60) - 7, "60dBuV/米", size: fs, anchor: "left")
    txt(u, xp(3.1), yp(54) - 7, "54dBuV/米", size: fs, anchor: "left")
    // 曲线说明
    txt(u, xp(2.15), yp(76) - 7, "A 级峰值 @ 3m", size: fs)
    txt(u, xp(2.15), yp(70) - 7, "B 级峰值 @ 3m", size: fs)
    txt(u, xp(2.15), yp(56) - 7, "A 级平均值 @ 3m", size: fs)
    txt(u, xp(2.15), yp(50) - 7, "B 级平均值 @ 3m", size: fs)
  },
)
