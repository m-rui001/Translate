// 图 18.26 钙离子调节肌钙蛋白-原肌球蛋白复合物构象
#import "_kit.typ": *

// 细肌丝横截面（三个浅蓝肌动蛋白 + 两团绿色肌钙蛋白 + 红/紫点）
#let cross(P, cx, cy) = {
  let blue = rgb(175, 205, 240)
  let dblue = rgb(80, 120, 180)
  let green = rgb(170, 215, 150)
  let dgreen = rgb(80, 130, 60)
  let red = rgb(230, 25, 25)
  let pur = rgb(100, 50, 160)
  // 三个肌动蛋白球
  circ(P(cx, cy), 55, fill: blue, stroke: (paint: dblue, thickness: 1.2pt))
  circ(P(cx + 55, cy - 55), 50, fill: blue, stroke: (paint: dblue, thickness: 1.2pt))
  circ(P(cx - 40, cy + 72), 52, fill: blue, stroke: (paint: dblue, thickness: 1.2pt))
  // 上方肌钙蛋白复合物
  oval(P(cx + 45, cy - 130), 42, 24, fill: green, color: dgreen, lw: 1.5pt)
  // 下方肌钙蛋白复合物
  oval(P(cx - 42, cy + 150), 44, 24, fill: green, color: dgreen, lw: 1.5pt)
  // 紫色 troposin-C 圆点
  circ(P(cx + 40, cy - 140), 10, fill: pur, stroke: (paint: black, thickness: 1pt))
  circ(P(cx - 30, cy + 152), 10, fill: pur, stroke: (paint: black, thickness: 1pt))
  // 红色 tropomyosin
  for (x, y) in ((cx + 8, cy - 128), (cx + 28, cy - 115), (cx - 58, cy + 132), (cx - 20, cy + 148)) {
    circ(P(x, y), 9, fill: red, stroke: (paint: black, thickness: 1pt))
  }
  // 白色圆点（Ca 结合位点）
  for (x, y) in ((cx + 62, cy - 140), (cx - 55, cy + 152)) {
    circ(P(x, y), 9, fill: white, stroke: (paint: black, thickness: 1pt))
  }
}

#fig(1059, 763, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5549
  let pur = rgb(110, 50, 170)
  let grn = rgb(80, 140, 60)
  let red = rgb(220, 20, 20)
  let blue = rgb(60, 130, 190)
  txtl(P(530, 15), (
    "Ca⁺⁺ 离子通过结合来调节收缩",
    "肌钙蛋白并引起构象变化",
    "在肌钙蛋白和原肌球蛋白中...",
  ), size: fs(42), lh: 1.08, weight: "bold")
  // 上方复合物
  cross(P, 545, 330)
  // 标签与引线
  txt(P(340, 210), "troponin-C", size: fs(42), weight: "bold", fill: pur)
  seg(P(450, 215), P(575, 275), lw: 1.5pt, color: black)
  txt(P(700, 195), "troponin-T", size: fs(42), weight: "bold", fill: grn)
  seg(P(690, 205), P(630, 245), lw: 1.5pt, color: black)
  txt(P(760, 250), "troponin-I", size: fs(42), weight: "bold")
  seg(P(755, 255), P(630, 300), lw: 1.5pt, color: black)
  txt(P(780, 325), "原肌球蛋白", size: fs(42), weight: "bold", fill: red)
  seg(P(775, 320), P(620, 320), lw: 1.5pt, color: black)
  // G-actin 标注
  txt(P(820, 390), "G-肌动蛋白", size: fs(42), weight: "bold", fill: blue)
  seg(P(720, 395), P(620, 360), lw: 1.5pt, color: black)
  seg(P(720, 385), P(620, 330), lw: 1.5pt, color: black)
  seg(P(720, 395), P(540, 430), lw: 1.5pt, color: black)
  seg(P(720, 385), P(510, 390), lw: 1.5pt, color: black)
  // 左侧文字
  txtl(P(220, 280), ("横截面", "细丝的"), size: fs(44), lh: 1.05, weight: "bold")
  // 向下箭头与 Ca++
  arrow(P(505, 420), P(505, 550), lw: 4pt, color: black, head: 14)
  // 弯曲箭头加 Ca
  bez((P(525, 470), P(575, 460), P(605, 470), P(620, 490)), lw: 4pt, color: black)
  txt(P(690, 505), "Ca⁺⁺", size: fs(52), weight: "bold")
  // 下方复合物（构象改变）
  cross(P, 560, 605)
  // 下方 Ca++ 标记
  txt(P(475, 540), "Ca⁺⁺", size: fs(46), weight: "bold", rot: -35deg)
  seg(P(520, 560), P(490, 595), lw: 1.5pt, color: black)
  txt(P(690, 690), "Ca⁺⁺", size: fs(46), weight: "bold")
  seg(P(645, 685), P(585, 650), lw: 1.5pt, color: black)
  // 左下文字与双向箭头
  txtl(P(150, 595), ("肌球蛋白头可以", "现在结合于此"), size: fs(44), lh: 1.05, weight: "bold", anchor: "left")
  // 两条黑色弯箭头
  bez((P(430, 590), P(480, 600), P(530, 610), P(560, 640)), lw: 3pt, color: black)
  arrow(P(550, 630), P(565, 648), lw: 3pt, color: black, head: 12)
  bez((P(430, 610), P(460, 635), P(490, 655), P(525, 660)), lw: 3pt, color: black)
  arrow(P(515, 658), P(532, 662), lw: 3pt, color: black, head: 12)
})
