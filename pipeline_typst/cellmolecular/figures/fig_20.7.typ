// =====================================================================
// 图 20.7 —— 4.4 BYO 锆石晶体预测产氧大气中的生命起源
// 原图：figures/fig_20.7.jpeg（1059×631）
// 原图为一张幻灯片：上方两行标题（“an O2 atmosphere”），下方是一颗倾斜放置的
// 锆石晶体阴极发光伪彩显微照片（灰白外缘 + 深蓝环带与亮蓝/白色增生区）。
// 照片用灰阶/蓝色多边形纹理示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1059
#let H = 631
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.47pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 极细灰色辅助线（原幻灯片截图残留）
  ln((520, 0), (0, 150), stroke: st(rgb("#cccccc"), 0.7pt))
  ln((850, 0), (1059, 140), stroke: st(rgb("#cccccc"), 0.7pt))

  // ---------------- 标题两行 ----------------
  txt(530, 46, [44亿年前的锆石晶体预测生命起源于], size: 6.98pt, weight: "bold")
  txt(430, 98, [一个O], size: 6.98pt, weight: "bold")
  txt(478, 106, [2], size: 4.74pt, weight: "bold")
  txt(600, 98, [大气层], size: 6.98pt, weight: "bold")

  // ---------------- 锆石晶体（倾斜示意） ----------------
  let ang = -12deg
  let c0 = (560, 370)
  let ca = calc.cos(ang); let sa = calc.sin(ang)
  let R(x, y) = {
    let dx = x - c0.at(0)
    let dy = y - c0.at(1)
    (c0.at(0) + dx * ca - dy * sa, c0.at(1) + dx * sa + dy * ca)
  }
  let drawpoly(pts, ..args) = {
    let q = ()
    for p in pts { q.push(R(p.at(0), p.at(1))) }
    poly(q, ..args)
  }
  // 外轮廓：不规则长椭圆多面体（灰白外缘）
  drawpoly(((120, 345), (150, 280), (215, 225), (310, 175), (420, 150), (530, 132),
            (650, 130), (760, 150), (870, 185), (960, 245), (1025, 320), (1040, 400),
            (1000, 465), (920, 500), (820, 525), (700, 548), (590, 550), (480, 530),
            (370, 505), (270, 465), (185, 415), (135, 375)),
    close: true, fill: rgb("#9a9a9a"), stroke: st(rgb("#4a4a4a"), 2pt))
  // 浅灰内环（亮边）
  drawpoly(((175, 350), (230, 285), (320, 230), (430, 192), (540, 172), (650, 170),
            (760, 195), (850, 240), (925, 300), (975, 370), (950, 435), (870, 480),
            (760, 510), (640, 522), (520, 510), (400, 485), (300, 445), (210, 395)),
    close: true, fill: rgb("#efefef"), stroke: st(rgb("#777777"), 1.4pt))
  // 主体蓝色增生域
  drawpoly(((225, 350), (285, 295), (380, 245), (480, 215), (590, 200), (700, 210),
            (800, 250), (880, 305), (930, 370), (910, 430), (840, 470), (740, 495),
            (630, 502), (510, 492), (395, 465), (305, 420), (250, 385)),
    close: true, fill: rgb("#16559c"), stroke: st(rgb("#0a2f5e"), 1.6pt))
  // 深蓝与亮蓝环带斑块
  drawpoly(((340, 340), (400, 300), (490, 285), (560, 290), (600, 320), (560, 350),
            (470, 360), (390, 370)),
    close: true, fill: rgb("#0e3f80"), stroke: none)
  drawpoly(((600, 250), (680, 245), (760, 275), (800, 320), (770, 360), (700, 370),
            (640, 350), (600, 310)),
    close: true, fill: rgb("#2a7fc4"), stroke: st(rgb("#0a2f5e"), 1pt))
  drawpoly(((460, 380), (540, 370), (630, 385), (700, 420), (660, 460), (580, 470),
            (500, 450), (450, 415)),
    close: true, fill: rgb("#256fb3"), stroke: st(rgb("#0a2f5e"), 1pt))
  // 白色/浅蓝亮斑
  drawpoly(((370, 420), (430, 405), (470, 430), (440, 462), (380, 458)),
    close: true, fill: rgb("#cfe6f5"), stroke: none)
  drawpoly(((740, 360), (800, 350), (840, 380), (810, 415), (750, 412)),
    close: true, fill: rgb("#d8ecf7"), stroke: none)
  drawpoly(((540, 225), (590, 222), (600, 260), (560, 268), (530, 250)),
    close: true, fill: rgb("#5fb0dd"), stroke: none)
  // 裂隙与环带细线
  for j in range(6) {
    let q = ()
    for t in range(12) {
      let x = 300 + t * 55
      let y = 285 + j * 36 + 22 * calc.sin(t * 0.7 + j * 1.1)
      q.push(R(x, y))
    }
    poly(q, stroke: st(rgb("#0a2f5e"), 1.1pt))
  }
  // 颗粒斑点
  for i in range(110) {
    let x = 200 + rnd(i + 9) * 760
    let y = 175 + rnd(i + 109) * 350
    let p = R(x, y)
    circle(p.at(0), p.at(1), 1 + rnd(i + 3) * 1.8, fill: rgb("#0c2f58"))
  }
})
