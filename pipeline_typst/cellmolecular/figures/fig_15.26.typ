// 图 15.26 用核酸探针筛选基因组文库（噬菌斑原位杂交）
#import "_kit.typ": *

#fig(829, 599, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7298
  txt(P(415, 28), "筛选基因组文库，例如筛选珠蛋白基因", size: fs(29), weight: "bold")
  txt(P(205, 108), "制作复制滤膜", size: fs(28), weight: "bold")
  // 培养皿菌苔
  oval(P(190, 180), 125, 55, fill: white, color: black, lw: 0.8pt)
  let dots1 = ((110, 165), (150, 140), (190, 130), (230, 145), (270, 165), (130, 195), (175, 175), (215, 185), (255, 200), (100, 185), (160, 210), (200, 210), (240, 225), (285, 190))
  for (x, y) in dots1 { oval(P(x, y), 9, 5, fill: rgb(250, 200, 20), color: rgb(230, 170, 10), lw: 0.5pt) }
  arrow(P(335, 185), P(378, 185), lw: 2.5pt, color: black, head: 12)
  // 上方：揭起的滤膜（灰色平行四边形）
  poly((P(400, 205), P(540, 95), P(660, 50), P(520, 160)), close: true, fill: rgb(150, 150, 150), color: black, lw: 1pt)
  // 下方滤膜平面
  poly((P(390, 245), P(470, 160), P(680, 160), P(610, 245)), close: true, fill: rgb(235, 235, 235), color: black, lw: 1pt)
  // 滤膜上的噬菌斑
  let dots2 = ((500, 190), (545, 212), (600, 185), (640, 210), (465, 218), (530, 230), (585, 225), (620, 232))
  for (x, y) in dots2 { oval(P(x, y), 9, 5, fill: rgb(250, 200, 20), color: rgb(230, 170, 10), lw: 0.5pt) }
  // 揭膜弧形虚线箭头
  let da = ()
  for k in range(0, 8) {
    let t = k / 8
    let x = 500 + 60 * t
    let y = 150 - 35 * calc.sin(t * 3.14)
    circ(P(x, y), 2.5, fill: black)
  }
  arrow(P(555, 165), P(560, 205), lw: 1.5pt, color: black, head: 8)
  txtl(P(680, 55), ("铺上滤膜", "过滤"), size: fs(27), lh: 1.1, weight: "bold", anchor: "left")
  // 自显影箭头
  arrow(P(522, 270), P(522, 330), lw: 4pt, color: black, head: 14)
  txtl(P(430, 275), ("曝光和显影", "放射自显影"), size: fs(27), lh: 1.08, weight: "bold")
  // 自显影片（灰色平行四边形）
  poly((P(300, 470), P(380, 365), P(660, 365), P(585, 470)), close: true, fill: rgb(205, 205, 205), color: black, lw: 1pt)
  // 紫色噬菌斑圈 + 阳性黑星
  let rings = ((380, 395), (430, 420), (480, 390), (540, 410), (590, 390), (610, 420), (395, 445), (455, 455), (520, 440), (565, 450), (490, 425), (440, 380))
  for (x, y) in rings { oval(P(x, y), 10, 6, fill: none, color: rgb(150, 90, 180), lw: 1.2pt) }
  // 阳性信号黑星
  let sx = 462; let sy = 418
  let star = ()
  for k in range(16) {
    let a = k * 22.5deg
    let r = if calc.even(k) { 15 } else { 6 }
    star.push(P(sx + r * calc.cos(a), sy + r * calc.sin(a)))
  }
  poly(star, close: true, fill: black, color: black, lw: 0.5pt)
  // 底部项目符号
  let bullets = (
    "• 阳性信号；斑块含有带有珠蛋白基因的噬菌体",
    "• 用“阳性”斑块中的噬菌体感染细胞并收获",
    "  gobs of globin gene.",
    "• 然后对其进行测序……以及更多！",
  )
  for (i, line) in bullets.enumerate() {
    txt(P(22, 492 + i * 27), line, size: fs(25), weight: "bold", anchor: "left")
  }
})
