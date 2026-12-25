// 图 16.4 三层膜结构电镜照片（示意近似）
#import "_kit.typ": *

#fig(1320, 584, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7645
  let pur = rgb(120, 50, 170)
  txt(P(660, 38), "三层膜结构", size: fs(48), weight: "bold")
  // ---- 左：电镜照片（灰底 + 椭圆细胞膜 + 颗粒纹理） ----
  rect(P(0, 88), P(560, 584), fill: rgb(235, 235,235), color: rgb(160, 160, 160), lw: 1pt)
  // 随机模板纹理
  for k in range(300) {
    let x = calc.rem(k * 137.3, 555.0)
    let y = 95 + calc.rem(k * 97.7, 480.0)
    let r = 1.5 + calc.rem(k * 7.3, 2.5)
    circ(P(x, y), r, fill: rgb(120, 120, 120))
  }
  // 细胞膜椭圆（三层）
  for (rx, ry, lw) in ((215, 195, 4pt), (228, 208, 1.5pt), (205, 185, 1.5pt)) {
    oval(P(285, 345), rx, ry, fill: none, color: rgb(60, 60, 60), lw: lw)
  }
  // 膜内颗粒
  for k in range(90) {
    let a = (k * 47) * 1deg
    let rr = 0.55 + calc.rem(k * 0.137, 0.35)
    let x = 285 + 210 * rr * calc.cos(a)
    let y = 345 + 190 * rr * calc.sin(a)
    circ(P(x, y), 2.2, fill: rgb(90, 90, 90))
  }
  // ---- 中：放大局部（竖条） ----
  rect(P(572, 102), P(830, 560), fill: rgb(240, 240, 240), color: rgb(160, 160, 160), lw: 1pt)
  // 放大斜向三层膜
  let band(off, lw, col) = {
    let q = ()
    for k in range(21) {
      let t = k / 20
      let x = 585 + t * 185
      let y = 120 + t * 400 + off
      q.push(P(x, y))
    }
    draw.line(..q, stroke: (paint: col, thickness: lw))
  }
  band(-14, 2pt, rgb(120, 120, 120))
  band(0, 7pt, rgb(50, 50, 50))
  band(16, 7pt, rgb(50, 50, 50))
  band(32, 2pt, rgb(150, 150, 150))
  // 放大图纹理
  for k in range(70) {
    let x = 580 + calc.rem(k * 71.3, 240.0)
    let y = 110 + calc.rem(k * 113.7, 430.0)
    let t = (y - 120) / 400
    let c = 585 + t * 185
    if calc.abs(x - c) > 26 { circ(P(x, y), 2.2, fill: rgb(140, 140, 140)) }
  }
  // 连线（左图 → 放大条）
  seg(P(470, 250), P(575, 185), lw: 2pt, color: black)
  seg(P(495, 295), P(575, 225), lw: 2pt, color: black)
  seg(P(495, 440), P(575, 520), lw: 2pt, color: black)
  seg(P(475, 470), P(575, 545), lw: 2pt, color: black)
  // 紫色箭头与说明
  arrow(P(905, 115), P(680, 220), lw: 5pt, color: pur, head: 20)
  arrow(P(905, 130), P(730, 255), lw: 5pt, color: pur, head: 20)
  arrow(P(905, 365), P(735, 405), lw: 5pt, color: pur, head: 20)
  txtl(P(920, 100), ("高电子密度", "层：蛋白质", "结合于", "磷脂"), size: fs(34), lh: 1.1, weight: "bold")
  // 紫色斜体强调部分用独立文本
  txt(P(960, 92), "高电子密度", size: fs(34), weight: "bold", fill: pur, style: "italic")
  txtl(P(920, 345), ("电子透明", "层 - 磷脂", "脂肪酸尾部", "在电子-", "致密层"), size: fs(34), lh: 1.08, weight: "bold")
  // 覆盖 purple 强调行（与上面文字位置对应用重复覆盖不优雅，直接单独绘制）
  rect(P(915, 88), P(1250, 120), fill: rgb(255, 255, 255), color: rgb(255, 255, 255), lw: 0.1pt)
  txtl(P(920, 88), ("高电子密度", "层：蛋白质", "结合于", "磷脂"), size: fs(34), lh: 1.35, weight: "bold")
  txt(P(920, 88), "高电子密度", size: fs(34), weight: "bold", fill: pur, style: "italic")
  rect(P(915, 330), P(1310, 362), fill: rgb(255, 255, 255), color: rgb(255, 255, 255), lw: 0.1pt)
  txtl(P(920, 330), ("电子透明", "层 - 磷脂", "脂肪酸尾部", "在电子-", "致密层"), size: fs(34), lh: 1.35, weight: "bold")
})
