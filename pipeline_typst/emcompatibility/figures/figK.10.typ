// 图 K.10 CISPR 11 第 1 组 A 类现场测量（30 m）磁场辐射发射限值
// 横轴 0.1–100 MHz（对数），纵轴 -30–20 dBuA/m（线性）
#import "./_kcharts.typ": *

#chart(
  600, 478, 12.6,
  41, 65, 589, 434,
  0.1, 100, -30, 20,
  title: (
    "CISPR 11",
    "第 1 组. A 类。",
    "磁场辐射发射限值 [现场，30m 距离]",
  ),
  xlabels: ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (-30, -20, -10, 0, 10, 20),
  ylabel: "辐射发射/dBuA/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let fs = 5.8pt
    // 阶梯限值线：0.15–0.49 MHz 13.5；0.49–3.95 MHz 3.5；3.95–20 MHz -11.5；20–30 MHz -21.5
    let pts = (
      (0.15, 13.5), (0.49, 13.5), (0.49, 3.5), (3.95, 3.5),
      (3.95, -11.5), (20, -11.5), (20, -21.5), (30, -21.5),
    )
    plot(u, xp, yp, pts, col: bl, t: 1.3pt)
    // 曲线说明
    txt(u, xp(0.35), yp(16.5), "第 1 组。A 类。准峰值。原地。 30m。", size: fs, anchor: "left")
    // 各段数值标注（原文用逗号小数）
    txt(u, xp(0.15) - 2, yp(13.5) - 9, "13.5dBuA/米", size: fs, anchor: "right")
    txt(u, xp(0.53), yp(5.3), "3.5dBuA/米", size: fs, anchor: "left")
    txt(u, xp(5.1), yp(-10.3), "-11,5dBuA/m", size: fs, anchor: "left")
    txt(u, xp(20.5), yp(-17.8), "-21,5dBuA/m", size: fs, anchor: "left")
    // 频率标注
    txt(u, xp(0.16), yp(10.5), "0.15兆赫", size: fs, anchor: "left")
    txt(u, xp(0.5), yp(0.5), "0.49MHz", size: fs)
    txt(u, xp(4.0), yp(-14.8), "3.95兆赫", size: fs, anchor: "right")
    txt(u, xp(19.5), yp(-25), "20兆赫兹", size: fs, anchor: "right")
    txt(u, xp(31), yp(-25), "30兆赫兹", size: fs, anchor: "left")
  },
)
