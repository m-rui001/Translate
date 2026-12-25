// 图 K.11 CISPR 11 第 1 组 A 类现场测量（30 m）电场辐射发射限值
// 横轴 10–1000 MHz（对数），纵轴 20–50 dBuV/m（线性）
#import "./_kcharts.typ": *

#chart(
  606, 496, 12.6,
  42, 70, 593, 450,
  10, 1000, 20, 50,
  title: (
    "CISPR 11",
    "第 1 组. A 类。",
    "电场辐射发射限值 [现场，30m 距离]",
  ),
  xlabels: ((10, "10"), (100, "100"), (1000, "1000")),
  yticks: (20, 30, 40, 50),
  ylabel: "辐射发射 / dBuV/m",
  body: (u, xp, yp) => {
    let bl = rgb("#1f4e9c")
    let fs = 5.8pt
    // 30–230 MHz 为 30 dBuV/m，230–1000 MHz 阶跃至 37 dBuV/m
    plot(u, xp, yp, ((30, 30), (230, 30), (230, 37), (1000, 37)), col: bl, t: 1.3pt)
    txt(u, xp(30) + 10, yp(30) - 8, "30dBuV/米", size: fs, anchor: "left")
    txt(u, xp(230) + 10, yp(37) - 8, "37dBuV/米", size: fs, anchor: "left")
    txt(u, xp(30), yp(20) + 10, "30兆赫兹", size: fs)
    txt(u, xp(230), yp(20) + 10, "230兆赫", size: fs)
    txt(u, xp(1000), yp(20) + 10, "1000兆赫", size: fs)
  },
)
