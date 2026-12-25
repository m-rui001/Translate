// 图 17.8 质膜两侧的离子分布与膜电位
#import "_kit.typ": *

#fig(759, 658, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6960
  let red = rgb(235, 20, 20)
  let blu = rgb(20, 40, 220)
  let grn = rgb(20, 150, 30)
  txt(P(380, 45), "质膜", size: fs(48), weight: "bold")
  txt(P(145, 115), "外部", size: fs(44), weight: "bold")
  txt(P(605, 115), "内部", size: fs(44), weight: "bold")
  // 膜（竖直带）
  let mx0 = 365; let mx1 = 425; let my0 = 95; let my1 = 640
  rect(P(mx0, my0), P(mx1, my1), fill: rgb(250, 250, 250), color: rgb(150, 150, 150), lw: 0.8pt)
  // 两侧磷脂头部（蓝色小圆排）
  for y in range(my0, my1, step: 9) {
    circ(P(mx0, y), 3.5, fill: rgb(90, 170, 220))
    circ(P(mx1, y), 3.5, fill: rgb(90, 170, 220))
    seg(P(mx0 + 5, y), P(mx0 + 24, y), lw: 0.6pt, color: rgb(180, 180, 180))
    seg(P(mx1 - 5, y), P(mx1 - 24, y), lw: 0.6pt, color: rgb(180, 180, 180))
  }
  // 膜内的通道/泵蛋白（淡黄/淡绿椭圆）
  let prots = ((150, 200, "g"), (295, 185, "y"), (408, 200, "g"), (155, 415, "y"), (330, 435, "g"), (505, 405, "y"))
  for (y, w, kind) in prots {
    let col = if kind == "g" { rgb(180, 220, 170) } else { rgb(250, 240, 160) }
    oval(P(395, y), 36, 14, fill: col, color: rgb(120, 130, 90), lw: 1pt)
  }
  // 外侧正电荷（+）与内侧负电荷（−）
  for y in range(110, 640, step: 30) {
    txt(P(352, y), "+", size: fs(24), weight: "bold")
    txt(P(438, y), "−", size: fs(28), weight: "bold")
  }
  // 外侧离子
  let out_cl = ((65, 140), (135, 175), (250, 165), (75, 230), (150, 250), (275, 230), (70, 325), (150, 330), (255, 330), (95, 385), (180, 420), (270, 390), (75, 445), (160, 470), (60, 540), (180, 540), (270, 555), (80, 590), (150, 600))
  for (x, y) in out_cl { txt(P(x, y), "Cl⁻", size: fs(24), weight: "bold", fill: blu) }
  let out_na = ((175, 135), (100, 195), (220, 195), (300, 185), (55, 260), (215, 265), (60, 300), (120, 370), (215, 360), (300, 335), (145, 405), (270, 440), (95, 505), (135, 505), (210, 465), (300, 505), (150, 560), (250, 585), (95, 630), (190, 630))
  for (x, y) in out_na { txt(P(x, y), "Na⁺", size: fs(24), weight: "bold", fill: red) }
  // 内侧离子
  let in_k = ((485, 145), (580, 145), (520, 190), (640, 180), (490, 235), (620, 255), (560, 285), (470, 340), (510, 365), (600, 360), (680, 380), (520, 450), (585, 425), (640, 470), (500, 520), (700, 510), (545, 555), (625, 590), (495, 600))
  for (x, y) in in_k { txt(P(x, y), "K⁺", size: fs(24), weight: "bold", fill: grn) }
  let in_na = ((565, 215), (575, 260), (730, 250), (510, 490), (600, 585), (730, 365))
  for (x, y) in in_na { txt(P(x, y), "Na⁺", size: fs(24), weight: "bold", fill: red) }
  let in_cl = ((550, 185), (515, 380), (490, 430), (725, 345), (730, 555))
  for (x, y) in in_cl { txt(P(x, y), "Cl⁻", size: fs(24), weight: "bold", fill: blu) }
})
