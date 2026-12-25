// =====================================================================
// 图 8.2 —— Avery 等转化实验：肺炎双球菌的“转化因子”
// 原图：figures/fig_8.2.png（1312×983）
// 有毒 S 型 DNA + 无毒 R 型混合 → 转化后注射小鼠 → 24 h 后小鼠死亡；
// 结论：蛋白、脂类、RNA、糖类均无此效应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1312
#let H = 983
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.12pt, lang: "zh", region: "cn")

#let greenc = rgb("#1a6a1a")
#let redc = rgb("#e01818")
#let bluec = rgb("#1a1ad0")
#let yellow = rgb("#f0ec4a")

// 锥形瓶（x 中心，y 顶部，液体颜色）
#let flask(cx, y0, col) = {
  // 瓶口
  ellipse(cx, y0 + 10, 48, 12, fill: white, stroke: st(ink, 1.4pt))
  // 瓶颈
  ln((cx - 28, y0 + 22), (cx - 38, y0 + 95), stroke: st(ink, 1.4pt))
  ln((cx + 28, y0 + 22), (cx + 38, y0 + 95), stroke: st(ink, 1.4pt))
  // 瓶身轮廓
  poly(((cx - 38, y0 + 95), (cx - 85, y0 + 230), (cx - 85, y0 + 235),
        (cx - 70, y0 + 255), (cx + 70, y0 + 255), (cx + 85, y0 + 235),
        (cx + 85, y0 + 230), (cx + 38, y0 + 95)), stroke: st(ink, 1.4pt), close: true)
  // 液体
  ellipse(cx, y0 + 235, 72, 16, fill: col, stroke: st(rgb("#8a8a10"), 1pt))
  // 液面线
  ln((cx - 68, y0 + 230), (cx + 68, y0 + 230), stroke: st(rgb("#8a8a10"), 1.4pt))
  // 液体内部病原体示意（黄色细线）
  curve(((cx - 15, y0 + 150), (cx + 5, y0 + 170), (cx - 10, y0 + 190),
         (cx + 12, y0 + 210), (cx - 5, y0 + 225)), stroke: st(rgb("#b0a800"), 2pt))
}

// 小鼠（live=true 存活；false 仰卧死亡）
#let mouse(cx, cy, live: true) = {
  if live {
    // 身体
    curve(((cx - 75, cy + 20), (cx - 60, cy - 35), (cx + 10, cy - 45), (cx + 65, cy - 15),
           (cx + 72, cy + 25), (cx + 30, cy + 45), (cx - 35, cy + 45)),
          fill: rgb("#d8d8d8"), stroke: st(ink, 2pt), close: true)
    // 头
    curve(((cx + 55, cy - 20), (cx + 95, cy - 35), (cx + 120, cy - 10), (cx + 108, cy + 18),
           (cx + 60, cy + 10)), fill: rgb("#d8d8d8"), stroke: st(ink, 2pt), close: true)
    // 耳朵
    circle(cx + 78, cy - 38, 16, fill: rgb("#d8d8d8"), stroke: st(ink, 2pt))
    // 眼、鼻
    circle(cx + 100, cy - 14, 4, fill: ink)
    circle(cx + 122, cy - 4, 4, fill: ink)
    // 腿
    ln((cx - 25, cy + 42), (cx - 35, cy + 62), stroke: st(ink, 2pt))
    ln((cx + 25, cy + 42), (cx + 15, cy + 62), stroke: st(ink, 2pt))
    // 尾巴
    curve(((cx - 72, cy + 28), (cx - 105, cy + 60), (cx - 115, cy + 95), (cx - 95, cy + 120)),
          stroke: st(ink, 2pt))
    // 毛发纹理
    for i in range(10) {
      let x = cx - 55 + i * 10
      ln((x, cy - 25 + calc.rem(i * 7, 20)), (x + 5, cy - 15 + calc.rem(i * 7, 20)),
         stroke: st(ink, 0.8pt))
    }
  } else {
    // 仰卧死亡小鼠
    curve(((cx - 90, cy - 5), (cx - 60, cy - 30), (cx + 40, cy - 32), (cx + 105, cy - 10),
           (cx + 115, cy + 15), (cx + 60, cy + 30), (cx - 50, cy + 28), (cx - 88, cy + 18)),
          fill: rgb("#d8d8d8"), stroke: st(ink, 2pt), close: true)
    // 头（右）
    curve(((cx + 95, cy - 12), (cx + 135, cy - 8), (cx + 150, cy + 8), (cx + 110, cy + 18)),
          fill: rgb("#d8d8d8"), stroke: st(ink, 2pt), close: true)
    // 四脚朝上
    for (x, y) in ((cx + 55, cy - 28), (cx + 75, cy - 26), (cx + 10, cy - 28), (cx - 30, cy - 26)) {
      ln((x, y), (x + 5, y - 24), stroke: st(ink, 2pt))
      ln((x + 5, y - 24), (x + 14, y - 20), stroke: st(ink, 1.8pt))
    }
    // 尾巴（左）
    curve(((cx - 88, cy + 5), (cx - 125, cy - 10), (cx - 150, cy - 40), (cx - 120, cy - 62),
           (cx - 105, cy - 45)), stroke: st(ink, 2pt))
    // 毛发
    for i in range(12) {
      let x = cx - 60 + i * 12
      ln((x, cy - 12), (x + 6, cy - 4), stroke: st(ink, 0.8pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(655, 40), anchor: "center", text(size: 9.79pt, weight: "bold")[
    Avery et al. ask: What causes transformation?
  ])
  draw.content(P(655, 115), anchor: "center", text(size: 9.79pt, weight: "bold")[
    (What is the #text(fill: bluec, style: "italic")[转化因子])?
  ])

  // ---------------- 顶部实验流程 ----------------
  txt(240, 205, [来自……的DNA], size: 8.73pt, weight: "bold", fill: greenc)
  txt(275, 262, [毒性（S）细胞], size: 8.73pt, weight: "bold", fill: redc)
  // 标签 → 瓶口的弧箭头
  curve(((395, 215), (470, 245), (530, 310)), stroke: st(ink, 3.4pt),
        mark: (end: "stealth", scale: 0.7, fill: ink))
  flask(540, 235, yellow)
  flask(932, 235, yellow)
  // time 箭头
  txt(710, 318, [时间], size: 9.79pt, weight: "bold")
  ln((635, 362), (830, 362), stroke: st(ink, 9pt), mark: (end: "stealth", scale: 0.85, fill: ink))
  // 大弧线：从第二个瓶 → 注射器
  curve(((925, 285), (1015, 175), (1135, 200), (1140, 510), (1080, 585),
         (400, 585), (250, 610), (165, 665)), stroke: st(ink, 4pt),
        mark: (end: "stealth", scale: 0.75, fill: ink))
  txt(545, 528, [非致病性\R细胞], size: 8.73pt, weight: "bold", fill: bluec)

  // ---------------- 注射器与小鼠 ----------------
  // 注射器（约 -40° 斜放）
  poly(((70, 662), (105, 648), (215, 755), (190, 782)), fill: white, stroke: st(ink, 1.8pt), close: true)
  poly(((150, 705), (205, 752), (190, 772), (138, 724)), fill: yellow, stroke: st(ink, 1.4pt), close: true)
  ln((68, 662), (98, 645), stroke: st(rgb("#808080"), 3pt))
  ln((60, 648), (92, 660), stroke: st(rgb("#808080"), 3pt))
  ln((100, 650), (82, 630), stroke: st(rgb("#808080"), 3pt))
  ln((202, 768), (280, 838), stroke: st(ink, 2pt))
  // 活鼠
  mouse(410, 880, live: true)
  // 24 hr 箭头
  txt(600, 850, [24小时], size: 10.85pt, weight: "bold")
  ln((530, 888), (690, 888), stroke: st(ink, 9pt), mark: (end: "stealth", scale: 0.85, fill: ink))
  // 死鼠
  mouse(890, 895, live: false)

  // ---------------- 右下说明文字 ----------------
  txt(680, 700, [...既不是蛋白质也不是脂质], size: 8.47pt, weight: "bold", anchor: "west")
  txt(680, 742, [既非RNA也非CHO等], size: 8.47pt, weight: "bold", anchor: "west")
  txt(680, 784, [有这种作用。], size: 8.47pt, weight: "bold", anchor: "west")
})
