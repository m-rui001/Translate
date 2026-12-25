// 图 17.1 被动扩散与易化扩散的动力学比较
#import "_kit.typ": *

#fig(1135, 783, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6209
  txt(P(567, 42), "被动扩散与易化扩散的动力学", size: fs(44), weight: "bold")
  // 坐标轴
  seg(P(212, 130), P(212, 650), lw: 3pt, color: black)
  seg(P(212, 650), P(1010, 650), lw: 3pt, color: black)
  // 饱和虚线
  let q = ()
  for k in range(0, 62) {
    let x = 220 + k * 11.5
    seg(P(x, 166), P(x + 6, 166), lw: 2.5pt, color: black)
  }
  txt(P(150, 166), "Vmax", size: fs(34), weight: "bold")
  txt(P(950, 162), "“饱和”", size: fs(32), weight: "bold")
  // 易化扩散曲线（红）
  let redpts = ((214, 645), (225, 560), (240, 470), (260, 390), (285, 325), (320, 270), (360, 230), (410, 200), (470, 185), (540, 178), (620, 174), (720, 172), (830, 171), (945, 170))
  poly(redpts.map(t => P(t.at(0), t.at(1))), lw: 4pt, color: rgb(235, 20, 20))
  txt(P(710, 240), "易化扩散", size: fs(40), weight: "bold", fill: rgb(235, 20, 20))
  // 简单扩散（蓝直线）
  seg(P(214, 646), P(995, 552), lw: 4pt, color: rgb(20, 30, 220))
  txt(P(560, 570), "简单扩散", size: fs(40), weight: "bold", fill: rgb(20, 30, 220))
  // 轴标签
  txt(P(110, 390), "溶质速率", size: fs(36), weight: "bold", rot: -90deg)
  txt(P(152, 390), "运动（v）", size: fs(36), weight: "bold", rot: -90deg)
  txt(P(610, 730), "[溶质]", size: fs(40), weight: "bold")
})
