// 图 K.12 CISPR 11 第 2 组 A 类现场测量（距离 D）磁场辐射发射限值
// 横轴 0.1–100 MHz（对数），纵轴 -20–30 dBuA/m（线性）
#import "./_kcharts.typ": *

#chart(
  541, 445, 12.4,
  37, 61, 531, 403,
  0.1, 100, -20, 30,
  title: (
    "CISPR 11",
    "第 2 组 A 级。",
    "磁场辐射发射限值 [现场，距离 D]",
  ),
  xlabels: ((0.1, "0.1"), (1, "1"), (10, "10"), (100, "100")),
  yticks: (-20, -10, 0, 10, 20, 30),
  ylabel: "辐射发射/dBuA/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let fs = 5.8pt
    // 阶梯限值线：含 1.705–2.194 MHz 的 18.5 台阶
    let pts = (
      (0.15, 23.5), (0.49, 23.5), (0.49, 13.5), (1.705, 13.5),
      (1.705, 18.5), (2.194, 18.5), (2.194, 13.5), (3.95, 13.5),
      (3.95, -1.5), (20, -1.5), (20, -11.5), (30, -11.5),
    )
    plot(u, xp, yp, pts, col: bl, t: 1.3pt)
    // 曲线说明
    txt(u, xp(0.22), yp(24.4), "第 2 组。A 类。准峰值。原地。距离D。", size: fs, anchor: "left")
    // 数值标注
    txt(u, xp(0.102), yp(23.5) + 7, "23.5dBuA/米", size: fs, anchor: "left")
    txt(u, xp(0.65), yp(14.8), "13.5dBuA/米", size: fs)
    txt(u, xp(1.2), yp(19.5), "18.5dBuA/米", size: fs)
    txt(u, xp(6), yp(-0.3), "-1.5dBuA/m", size: fs)
    txt(u, xp(21), yp(-10), "-11.5dBuA/米", size: fs, anchor: "left")
    // 频率标注
    txt(u, xp(0.16), yp(21), "0.15兆赫", size: fs, anchor: "left")
    txt(u, xp(0.49), yp(10.3), "0.49MHz", size: fs)
    txt(u, xp(1.55), yp(10.3), "1.705兆赫", size: fs, anchor: "right")
    txt(u, xp(2.28), yp(10.3), "2.194兆赫", size: fs, anchor: "left")
    txt(u, xp(3.9), yp(-3.8), "3.95兆赫", size: fs, anchor: "right")
    txt(u, xp(20.5), yp(-14), "20兆赫兹", size: fs)
    txt(u, xp(31), yp(-14), "30兆赫兹", size: fs, anchor: "left")
  },
)
