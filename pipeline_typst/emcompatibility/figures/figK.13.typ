// 图 K.13 CISPR 11 第 2 组 A 类现场测量（距离 D）电场辐射发射限值
// 横轴 10–1000 MHz（对数），纵轴 20–60 dBuV/m（线性）
#import "./_kcharts.typ": *

#chart(
  599, 426, 12.4,
  42, 60, 586, 387,
  10, 1000, 20, 60,
  title: (
    "CISPR 11",
    "第 2 组 A 级。",
    "电场辐射发射限值 [现场，距离 D]",
  ),
  xlabels: ((10, "10"), (100, "100"), (1000, "1000")),
  yticks: (20, 30, 40, 50, 60),
  ylabel: "辐射发射 / dBuV/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let fs = 5.8pt
    // 阶梯限值线（含 80.872–81.848、134.786–136.414、156–174、188.7–190.979 等窄带台阶）
    let pts = (
      (30, 48), (47, 48), (47, 30), (68, 30), (68, 43), (80.872, 43),
      (80.872, 58), (81.848, 43), (87, 43), (87, 40), (134.786, 40),
      (134.786, 50), (136.414, 40), (156, 40), (156, 54), (174, 54),
      (174, 30), (188.7, 30), (188.7, 40), (190.979, 40), (190.979, 30),
      (230, 30), (230, 40), (400, 40), (400, 43), (470, 43), (470, 40), (1000, 40),
    )
    plot(u, xp, yp, pts, col: bl, t: 1.3pt)
    // 曲线说明
    txt(u, xp(10.3), yp(51.5), "第 2 组。A 类。准峰值。原地。距离D。", size: fs, anchor: "left")
    // 数值标注
    txt(u, xp(31), yp(48) - 7, "48dBuV/米", size: fs, anchor: "left")
    txt(u, xp(50), yp(30) - 7, "30dBuV/米", size: fs)
    txt(u, xp(69), yp(43) - 7, "43dBuV/米", size: fs, anchor: "left")
    txt(u, xp(78), yp(58) - 6, "58dBuV/米", size: fs, anchor: "right")
    txt(u, xp(88), yp(40) - 7, "40dBuV/米", size: fs, anchor: "left")
    txt(u, xp(130), yp(50) - 6, "50dBuV/米", size: fs, anchor: "right")
    txt(u, xp(158), yp(54) - 6, "54dBuV/米", size: fs, anchor: "left")
    txt(u, xp(410), yp(43) - 7, "43dBuV/米", size: fs)
    txt(u, xp(500), yp(40) - 7, "40dBuV/米", size: fs)
    // 频率标注
    txt(u, xp(31), yp(27.5), "30兆赫兹", size: fs)
    txt(u, xp(47), yp(27.5), "47兆赫兹", size: fs)
    txt(u, xp(70), yp(27.5), "68兆赫", size: fs)
    txt(u, xp(83), yp(58) + 3, "80.872-81.848MHz", size: fs, anchor: "left")
    txt(u, xp(88), yp(36), "87兆赫", size: fs)
    txt(u, xp(138), yp(43.5), "134.786-136.414MHz", size: fs, anchor: "left")
    txt(u, xp(176), yp(27.5), "174兆赫", size: fs, anchor: "right")
    txt(u, xp(185), yp(50.5), "156-174MHz", size: fs, anchor: "left")
    txt(u, xp(200), yp(32.5), "188.7-190.979MHz", size: fs, anchor: "left")
    txt(u, xp(234), yp(27.5), "230兆赫", size: fs, anchor: "left")
    txt(u, xp(470), yp(41), "400-470MHz", size: fs)
  },
)
