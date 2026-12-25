// ============================================================
// 练习题图(p567 第 1 题)-- 九张概念草图(CONCEPT I ~ IX)
// 每格为一幅手绘场景:左侧为主体设施透视线稿,右上角为亮黑色小汽车
// 剪影示意车内位置,右下方为局部操作动作草图(带粗黑箭头)。
// 各格按原图 5 行 × 2 列排布(第 5 行仅左格)。照片以线稿近似重绘。
// 原图:figures/fig_ex_p567_1.png(1197×1849 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1197
#let H = 1849
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let soft = rgb("#555555")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 9pt)

// 细线折线
#let L(pts, th: 1.1pt, paint: soft, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th), fill: fill, close: close)
}
// 实心黑箭头(由 a 到 b,粗杆 + 三角头)
#let arrow(a, b, th: 7pt) = {
  let (ax, ay) = a
  let (bx, by) = b
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 杆
  draw.line(P(ax, ay), P(bx - ux * 14, by - uy * 14), stroke: (paint: rgb("#111111"), thickness: th))
  // 头(三角形)
  let hx = bx - ux * 26
  let hy = by - uy * 26
  let px = -uy
  let py = ux
  let tri = ((bx, by), (hx + px * 12, hy + py * 12), (hx - px * 12, hy - py * 12))
  draw.line(..tri.map(((x, y)) => P(x, y)), fill: rgb("#111111"), stroke: none, close: true)
}
// 小汽车剪影(顶部靠右, 以 (ox, oy) 为左上角)
#let car(ox, oy) = {
  // 车身
  let body = ((ox + 6, oy + 42), (ox + 24, oy + 24), (ox + 62, oy + 8), (ox + 110, oy + 4),
              (ox + 150, oy + 14), (ox + 168, oy + 34), (ox + 170, oy + 66), (ox + 158, oy + 86),
              (ox + 120, oy + 94), (ox + 70, oy + 94), (ox + 30, oy + 86), (ox + 8, oy + 68))
  draw.line(..body.map(((x, y)) => P(x, y)), fill: rgb("#1a1a1a"), stroke: none, close: true)
  // 车窗(白色块,保留黑框)
  let win = ((ox + 44, oy + 30), (ox + 76, oy + 18), (ox + 108, oy + 16), (ox + 128, oy + 28),
             (ox + 122, oy + 46), (ox + 62, oy + 50))
  L(win, th: 1.0pt, paint: rgb("#111111"), fill: white, close: true)
  L(((ox + 24, oy + 52), (ox + 92, oy + 52), (ox + 158, oy + 48)), th: 1.4pt, paint: rgb("#111111"))
  L(((ox + 90, oy + 50), (ox + 86, oy + 88)), th: 1.4pt, paint: rgb("#111111"))
  // 车轮
  draw.circle(P(ox + 44, oy + 92), radius: 11 * u, fill: rgb("#1a1a1a"), stroke: none)
  draw.circle(P(ox + 136, oy + 90), radius: 11 * u, fill: rgb("#1a1a1a"), stroke: none)
}
// 手/小人示意(简化手形线条)
#let hand(cx, cy, s: 1.0) = {
  L(((cx, cy), (cx + 18 * s, cy - 16 * s), (cx + 34 * s, cy - 20 * s), (cx + 42 * s, cy - 10 * s),
     (cx + 40 * s, cy + 4 * s), (cx + 24 * s, cy + 8 * s), (cx + 10 * s, cy + 6 * s)), th: 1.4pt, paint: ink)
  L(((cx + 14 * s, cy - 8 * s), (cx + 28 * s, cy - 10 * s)), th: 1.2pt, paint: ink)
}

// 鞋/脚示意图(第 8 格下方)
#let shoe() = {
  draw.circle(P(150, 300), radius: 16 * u, fill: rgb("#d8d8d8"), stroke: (paint: ink, thickness: 1.1pt))
}
// 画一格概念草图
#let panel(x0, y0, x1, y1, label, variant) = {
  // 外粗框
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: rgb("#2a2a2a"), thickness: 4.5pt))
  // 标签
  draw.content(P((x0 + x1) / 2 - 30, y0 + 30), anchor: "center",
    text(size: 9.5pt, weight: "bold", label))
  // 汽车剪影(靠右上)
  let cxr = x1 - 210
  let cyr = y0 + 32
  car(cxr, cyr)
  // 主体草图区域: x0+40 .. x1-230, y0+50 .. y0+270
  let sx = x0 + 48
  let sy = y0 + 78
  if variant == 1 {
    // 立式柜/台: 高箱体 + 斜顶
    L(((sx + 40, sy + 20), (sx + 140, sy + 6), (sx + 154, sy + 150), (sx + 54, sy + 170)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 40, sy + 20), (sx + 40, sy + 176), (sx + 54, sy + 170), (sx + 54, sy + 20)), th: 1.4pt, paint: ink)
    L(((sx + 88, sy + 12), (sx + 100, sy + 160)), th: 1.0pt, paint: soft)
    // 下方翻页操作
    L(((sx + 130, sy + 210), (sx + 220, sy + 190), (sx + 250, sy + 240), (sx + 160, sy + 260)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    arrow((sx + 70, sy + 220), (sx + 128, sy + 216), th: 6pt)
    arrow((sx + 250, sy + 218), (sx + 205, sy + 215), th: 6pt)
  } else if variant == 2 {
    // 台面与翻盖
    L(((sx + 20, sy + 70), (sx + 170, sy + 40), (sx + 200, sy + 96), (sx + 50, sy + 130)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 30, sy + 130), (sx + 60, sy + 170), (sx + 130, sy + 150)), th: 1.2pt, paint: ink)
    L(((sx + 60, sy + 20), (sx + 96, sy + 8)), th: 1.0pt, paint: soft)
    L(((sx + 100, sy + 110), (sx + 136, sy + 170)), th: 1.2pt, paint: ink)
    L(((sx + 150, sy + 200), (sx + 250, sy + 180), (sx + 270, sy + 230), (sx + 180, sy + 250)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
  } else if variant == 3 {
    // 斜面板带 3 个按键
    L(((sx + 30, sy + 30), (sx + 170, sy + 50), (sx + 160, sy + 150), (sx + 24, sy + 170)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    for i in range(0, 3) {
      draw.circle(P(sx + 60 + i * 34, sy + 76 + i * 8), radius: 10 * u,
        fill: rgb("#3a3a3a"), stroke: none)
    }
    // 三张卡片
    for i in range(0, 3) {
      L(((sx + 150 + i * 14, sy + 180 + i * 14), (sx + 220 + i * 14, sy + 170 + i * 14),
         (sx + 236 + i * 14, sy + 206 + i * 14), (sx + 166 + i * 14, sy + 216 + i * 14)),
        th: 1.2pt, paint: ink, fill: rgb("#fafafa"), close: true)
    }
    arrow((sx + 130, sy + 230), (sx + 168, sy + 228), th: 6pt)
  } else if variant == 4 {
    // 弧面墙板 + 铰链翻板
    L(((sx + 40, sy + 40), (sx + 110, sy + 20), (sx + 150, sy + 44), (sx + 156, sy + 150),
       (sx + 96, sy + 172), (sx + 36, sy + 150)), th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 70, sy + 56), (sx + 126, sy + 50), (sx + 130, sy + 110), (sx + 76, sy + 120)),
      th: 1.2pt, paint: ink, fill: white, close: true)
    // 翻板与小卡片
    L(((sx + 170, sy + 180), (sx + 246, sy + 160), (sx + 270, sy + 210), (sx + 190, sy + 230)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 186, sy + 196), (sx + 240, sy + 184)), th: 1.0pt, paint: soft)
    arrow((sx + 160, sy + 246), (sx + 200, sy + 226), th: 7pt)
  } else if variant == 5 {
    // 弧形隔断 + 圆盘
    L(((sx + 30, sy + 60), (sx + 110, sy + 44), (sx + 180, sy + 66), (sx + 186, sy + 154),
       (sx + 110, sy + 174), (sx + 34, sy + 150)), th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    draw.circle(P(sx + 108, sy + 106), radius: 24 * u, fill: white, stroke: (paint: ink, thickness: 1.4pt))
    draw.circle(P(sx + 108, sy + 106), radius: 10 * u, fill: rgb("#3a3a3a"), stroke: none)
    // 小操作台
    L(((sx + 140, sy + 190), (sx + 230, sy + 176), (sx + 250, sy + 228), (sx + 160, sy + 242)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    arrow((sx + 120, sy + 200), (sx + 150, sy + 196), th: 6pt)
  } else if variant == 6 {
    // 柱状信息亭 + 插槽
    L(((sx + 50, sy + 30), (sx + 150, sy + 20), (sx + 160, sy + 160), (sx + 58, sy + 170)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    for i in range(0, 3) {
      draw.rect(P(sx + 72, sy + 56 + i * 30), P(sx + 132, sy + 68 + i * 30),
        fill: white, stroke: (paint: ink, thickness: 1.1pt))
    }
    // 底座与动作
    L(((sx + 130, sy + 196), (sx + 230, sy + 184), (sx + 244, sy + 232), (sx + 144, sy + 246)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    arrow((sx + 100, sy + 200), (sx + 136, sy + 196), th: 6pt)
    arrow((sx + 244, sy + 220), (sx + 210, sy + 212), th: 6pt)
  } else if variant == 7 {
    // 方箱 + 掀开的盖子 + 投入卡片
    L(((sx + 36, sy + 60), (sx + 140, sy + 44), (sx + 154, sy + 170), (sx + 50, sy + 190)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 50, sy + 190), (sx + 154, sy + 170), (sx + 150, sy + 210), (sx + 52, sy + 228)),
      th: 1.2pt, paint: soft, fill: rgb("#eeeeee"), close: true)
    // 掀盖
    L(((sx + 40, sy + 58), (sx + 118, sy - 14), (sx + 156, sy + 36), (sx + 92, sy + 70)),
      th: 1.4pt, paint: ink, fill: white, close: true)
    // 投递卡片与箭头
    L(((sx + 190, sy + 190), (sx + 266, sy + 174), (sx + 284, sy + 218), (sx + 206, sy + 236)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    arrow((sx + 170, sy + 230), (sx + 196, sy + 202), th: 6pt)
    arrow((sx + 252, sy + 168), (sx + 220, sy + 176), th: 6pt)
  } else if variant == 8 {
    // 旋转座椅/圆台 + 屏幕
    L(((sx + 60, sy + 22), (sx + 148, sy + 14), (sx + 160, sy + 100), (sx + 72, sy + 110)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    L(((sx + 82, sy + 40), (sx + 130, sy + 36), (sx + 138, sy + 84), (sx + 90, sy + 88)),
      th: 1.1pt, paint: ink, fill: white, close: true)
    L(((sx + 60, sy + 170), (sx + 168, sy + 158), (sx + 180, sy + 206), (sx + 72, sy + 220)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    // 支架
    L(((sx + 108, sy + 108), (sx + 116, sy + 160)), th: 1.4pt, paint: ink)
    L(((sx + 96, sy + 220), (sx + 140, sy + 220), (sx + 140, sy + 260), (sx + 96, sy + 260)),
      th: 1.2pt, paint: ink, fill: white, close: true)
    L(((sx + 118, sy + 260), (sx + 118, sy + 286)), th: 1.2pt, paint: ink)
    shoe()
    arrow((sx + 180, sy + 180), (sx + 138, sy + 190), th: 6pt)
  } else {
    // 圆筒形垃圾桶 + 掀开的圆盖
    L(((sx + 50, sy + 44), (sx + 140, sy + 34), (sx + 150, sy + 194), (sx + 62, sy + 206)),
      th: 1.4pt, paint: ink, fill: rgb("#f4f4f4"), close: true)
    draw.circle(P(sx + 100, sy + 208), radius: 48 * u, fill: rgb("#eeeeee"),
      stroke: (paint: ink, thickness: 1.3pt))
    draw.circle(P(sx + 102, sy + 44), radius: 54 * u, fill: white,
      stroke: (paint: ink, thickness: 1.4pt))
    L(((sx + 52, sy + 40), (sx + 150, sy + 30)), th: 1.2pt, paint: ink)
    // 手部操作示意
    hand(sx + 170, sy + 220, s: 0.9)
    arrow((sx + 190, sy + 180), (sx + 152, sy + 196), th: 6pt)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左右列边界与各行 y 范围
  let lx0 = 16
  let lx1 = 594
  let rx0 = 616
  let rx1 = 1182
  let rowy = (24, 386, 738, 1066, 1400)
  let rowh = (322, 316, 310, 310, 394)
  let labels = ("CONCEPT I", "CONCEPT II", "CONCEPT III", "CONCEPT IV", "CONCEPT V",
                "CONCEPT VI", "CONCEPT VII", "CONCEPT VIII", "CONCEPT IX")
  // 第 1-4 行左右各一格
  for r in range(0, 4) {
    let y0 = rowy.at(r)
    let y1 = y0 + rowh.at(r)
    panel(lx0, y0, lx1, y1, labels.at(r * 2), r * 2 + 1)
    panel(rx0, y0, rx1, y1, labels.at(r * 2 + 1), r * 2 + 2)
  }
  // 第 5 行仅左格
  panel(lx0, rowy.at(4), lx1, rowy.at(4) + rowh.at(4), labels.at(8), 9)
}, length: 1cm)
