// =====================================================================
// 图 ch11_fig07 —— 淹没区与场景高程分布、土地覆盖类别占比、水体出现频率
// 原图 925×800：a 高程概率直方图；b 土地覆盖饼图；c 水体出现频率直方图
// 注：直方图柱高按原图分布以解析式近似重绘
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 800
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#6fa8dc")
#let orange = rgb("#e0662a")

// 饼图扇区绘制（角度以度为单位，顺时针从 90° 起）
#let pie(cx, cy, R, parts) = {
  let total = 0.0
  for p in parts { total += p.at(1) }
  let start = 90deg
  for p in parts {
    let sweep = p.at(1) / total * 360deg
    // 用折线近似扇形弧
    let pts = ((cx, cy),)
    let n = calc.max(6, calc.round(sweep / 6deg))
    for i in range(int(calc.round(n)) + 1) {
      let ang = start - i / n * sweep
      pts.push((cx + R * calc.cos(ang), cy - R * calc.sin(ang)))
    }
    poly(pts, fill: p.at(0), stroke: (paint: rgb("#444444"), thickness: 0.6pt))
    start -= sweep
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a 高程直方图 =================
  let x0 = 96; let x1 = 454; let y0 = 40; let y1 = 300
  rect(x0, y0, x1, y1, fill: white, stroke: 0.8pt)
  for i in range(9) {
    let v = i * 0.02
    let y = y1 - v / 0.16 * (y1 - y0)
    txt(x0 - 6, y, if i == 0 { "0" } else { str(calc.round(v * 100) / 100) }, size: 7.5pt, anchor: "east")
  }
  for v in (0, 20, 40, 60, 80, 100, 120) {
    let x = x0 + v / 130 * (x1 - x0)
    txt(x, y1 + 12, str(v), size: 7.5pt)
  }
  draw.content(P(34, (y0 + y1) / 2), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[概率]))
  txt((x0 + x1) / 2, y1 + 32, [高程（m）], size: 9pt)
  // 淹没区高程（蓝）：尖峰 8~12m，高 0.157
  let bins = 62
  for i in range(bins) {
    let elev = 2 + i * 2
    let xa = x0 + elev / 130 * (x1 - x0)
    let xb = x0 + (elev + 2) / 130 * (x1 - x0)
    let p1 = 0.165 * calc.exp(-((elev - 9.2) / 2.6) * ((elev - 9.2) / 2.6)) + 0.006 * calc.exp(-((elev - 24) / 12) * ((elev - 24) / 12))
    let p2 = 0.058 * calc.exp(-((elev - 18) / 9) * ((elev - 18) / 9)) + 0.022 * calc.exp(-((elev - 30) / 13) * ((elev - 30) / 13)) + 0.018 * calc.exp(-((elev - 46) / 16) * ((elev - 46) / 16)) + 0.008 * calc.exp(-((elev - 70) / 22) * ((elev - 70) / 22)) + 0.002 * calc.exp(-((elev - 100) / 14) * ((elev - 100) / 14))
    rect(xa, y1 - p1 / 0.16 * (y1 - y0), xb - 0.6, y1, fill: blue, stroke: none)
    rect(xa, y1 - p2 / 0.16 * (y1 - y0), xb - 0.6, y1, fill: rgb("#d08050"), stroke: none)
  }
  // 图例
  rect(x0 + 150, y0 + 8, x0 + 330, y0 + 48, fill: white, stroke: 0.6pt)
  rect(x0 + 158, y0 + 16, x0 + 182, y0 + 26, fill: blue, stroke: 0.5pt)
  txt(x0 + 188, y0 + 21, [淹没区高程], size: 6.5pt, anchor: "west")
  rect(x0 + 158, y0 + 32, x0 + 182, y0 + 42, fill: rgb("#d08050"), stroke: 0.5pt)
  txt(x0 + 188, y0 + 37, [场景高程], size: 6.5pt, anchor: "west")
  txt((x0 + x1) / 2, y1 + 58, [a], size: 10pt, weight: "bold")

  // ================= b 土地覆盖饼图 =================
  let cx = 694; let cy = 190; let R = 140
  // 扇区：Pasture 47.69%, Cultivated 28.78%, 其他 10.1%, 草地 6.26%, 开阔水域 3.78%, 木本湿地 3.39%
  // 原图 Pasture 与 Cultivated 被拉出饼心（exploded）
  pie(cx, cy, R, (
    (rgb("#d4d040"), 47.69),
    (rgb("#b07a20"), 28.78),
    (rgb("#7a7a78"), 10.1),
    (rgb("#c8c8b0"), 6.26),
    (rgb("#3a5fa0"), 3.78),
    (rgb("#a8d0e0"), 3.39),
  ))
  // 标注
  txt(584, 244, [牧草/干草], size: 11pt, fill: rgb("#d02020"), weight: "bold")
  txt(584, 266, [47.69%], size: 11pt, fill: rgb("#d02020"), weight: "bold")
  txt(760, 160, [耕地], size: 10pt, fill: rgb("#d02020"), weight: "bold")
  txt(768, 182, [28.78%], size: 10pt, fill: rgb("#d02020"), weight: "bold")
  txt(608, 44, [开阔水域], size: 7pt)
  txt(610, 58, [3.78%], size: 7pt)
  txt(520, 62, [草地], size: 7pt)
  txt(524, 76, [6.26%], size: 7pt)
  txt(694, 22, [其他], size: 7pt)
  txt(700, 36, [10.1%], size: 7pt)
  txt(780, 54, [木本湿地], size: 7pt)
  txt(792, 68, [3.39%], size: 7pt)
  txt(cx, y1 + 58, [b], size: 10pt, weight: "bold")

  // ================= c 水体出现频率直方图 =================
  let cx0 = 232; let cx1 = 690; let cy0 = 380; let cy1 = 660
  rect(cx0, cy0, cx1, cy1, fill: white, stroke: 0.8pt)
  // 对数 y 轴 1e-4 ~ 1e0
  let logY(v) = cy1 - (calc.log(v, base: 10) + 4) / 4 * (cy1 - cy0)
  for p in (0, -1, -2, -3, -4) {
    let y = cy1 - (p + 4) / 4 * (cy1 - cy0)
    ln(((cx0, y), (cx1, y)), stroke: (paint: rgb("#e0e0e0"), thickness: 0.5pt))
    txt(cx0 - 8, y, [$10^#(p)$], size: 8pt, anchor: "east")
  }
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    let x = cx0 + v / 100 * (cx1 - cx0)
    ln(((x, cy1), (x, cy1 + 4)), stroke: 0.6pt)
    txt(x, cy1 + 14, str(v), size: 7.5pt)
  }
  draw.content(P(196, (cy0 + cy1) / 2), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[概率]))
  txt((cx0 + cx1) / 2, cy1 + 34, [水体出现频率], size: 10pt)
  for i in range(100) {
    let xa = cx0 + i / 100 * (cx1 - cx0)
    let xb = cx0 + (i + 1) / 100 * (cx1 - cx0)
    // 概率（对数域）：0 处最高 ~1，随后回落，75 附近小峰，98 小峰
    let pv = 0.9 * calc.exp(-(i / 1.6) * (i / 1.6)) + 0.00045 + 0.003 * calc.exp(-((i - 75) / 4.5) * ((i - 75) / 4.5)) + 0.0015 * calc.exp(-((i - 98) / 1.2) * ((i - 98) / 1.2)) + 0.004 * calc.exp(-((i - 5) / 8) * ((i - 5) / 8))
    let yv = logY(calc.max(0.0001, calc.min(1.0, pv)))
    rect(xa, yv, xb - 0.5, cy1, fill: rgb("#6fa8dc"), stroke: none)
  }
  txt((cx0 + cx1) / 2, cy1 + 62, [c], size: 10pt, weight: "bold")
})
