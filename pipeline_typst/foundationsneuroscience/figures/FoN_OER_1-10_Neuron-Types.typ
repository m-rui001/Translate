// ============================================================
//  图：神经元的形态类型（FoN_OER_1-10_Neuron-Types，1281x853）
//  上半：多极神经元与双极样神经元；下半：浦肯野样神经元与另一型。
//  橙色树突、黑色胞体、蓝色轴突；箭头标注各部位对应关系。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 853 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let OR = rgb("#c77b2b")
#let AX = rgb("#2b7bb9")

// 小树突分叉簇：从中心向外画若干弯曲分支
#let tree(cx, cy, r, n, col, w: 1.1pt, ang0: -160deg, ang1: 160deg) = {
  for i in range(n) {
    let a = ang0 + (ang1 - ang0) * i / (n - 1)
    let x1 = cx + calc.cos(a) * r * 0.55
    let y1 = cy + calc.sin(a) * r * 0.55
    let x2 = cx + calc.cos(a + 0.18rad) * r
    let y2 = cy + calc.sin(a + 0.18rad) * r
    draw.bezier(P(cx, cy), P(cx + calc.cos(a) * r * 0.25, cy + calc.sin(a) * r * 0.25), P(x1, y1), P(x2, y2), stroke: w + col)
    // 末端小叉
    draw.line(P(x2, y2), P(x2 + calc.cos(a - 0.5rad) * r * 0.28, y2 + calc.sin(a - 0.5rad) * r * 0.28), stroke: 0.7pt + col)
    draw.line(P(x2, y2), P(x2 + calc.cos(a + 0.5rad) * r * 0.28, y2 + calc.sin(a + 0.5rad) * r * 0.28), stroke: 0.7pt + col)
    // 中段小叉
    draw.line(P(x1, y1), P(x1 + calc.cos(a - 0.7rad) * r * 0.22, y1 + calc.sin(a - 0.7rad) * r * 0.22), stroke: 0.7pt + col)
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 853), fill: white, stroke: none)

// ---------- 上半：多极神经元（左） ----------
tree(230, 180, 105, 14, OR, ang0: -170deg, ang1: 20deg)
draw.circle(P(240, 200), radius: 0.22, fill: rgb("#1a1a1a"), stroke: none)
draw.bezier(P(240, 225), P(245, 280), P(230, 320), P(235, 380), stroke: 2pt + AX)
draw.line(P(235, 380), P(235, 470), stroke: 2pt + AX)
tree(235, 470, 70, 10, AX, w: 1pt, ang0: 20deg, ang1: 160deg)

// ---------- 上半：右侧神经元 ----------
tree(1090, 110, 60, 12, OR, ang0: -170deg, ang1: -10deg)
draw.bezier(P(1090, 135), P(1085, 190), P(1098, 230), P(1090, 300), stroke: 1.8pt + OR)
draw.circle(P(1090, 315), radius: 0.16, fill: rgb("#1a1a1a"), stroke: none)
draw.bezier(P(1090, 335), P(1085, 390), P(1100, 430), P(1090, 500), stroke: 2pt + AX)
tree(1090, 500, 45, 6, AX, w: 0.9pt, ang0: 10deg, ang1: 170deg)

// 上半标签
T(P(770, 90), [树突], size: 9.5pt)
ARR2(P(655, 90), P(975, 90), stroke: 0.8pt + DGRAY, scale: 0.42)
T(P(750, 170), [胞体], size: 9.5pt)
ARR2(P(680, 190), P(1085, 250), stroke: 0.8pt + DGRAY, scale: 0.42)
T(P(750, 300), [轴突], size: 9.5pt)
ARR2(P(680, 300), P(1055, 300), stroke: 0.8pt + DGRAY, scale: 0.42)

// ---------- 下半：浦肯野样神经元（左） ----------
// 巨大扇形树突树：多条同心弧状分支
for k in range(7) {
  let yy = 560 + k * 24
  let half = 20 + k * 22
  let cx = 260
  for j in range(-6, 7) {
    let a = -90deg + j * 9deg
    let r = half * 1.5
    draw.bezier(P(cx + j * 6, yy), P(cx + j * 20, yy - r * 0.4), P(cx + calc.cos(a) * r * 0.9, yy + calc.sin(a) * r * 0.7), P(cx + calc.cos(a) * r, yy + calc.sin(a) * r * 0.95), stroke: 0.75pt + OR)
  }
}
draw.bezier(P(260, 730), P(250, 760), P(268, 780), P(255, 800), stroke: 2pt + OR)
draw.circle(P(258, 800), radius: 0.14, fill: rgb("#1a1a1a"), stroke: none)
draw.line(P(258, 815), P(258, 845), stroke: 2pt + AX)

// ---------- 下半：右侧神经元 ----------
tree(1100, 380, 60, 7, AX, w: 1pt, ang0: -150deg, ang1: -30deg)
draw.line(P(1100, 390), P(1100, 520), stroke: 2pt + AX)
draw.line(P(1090, 520), P(1110, 520), stroke: 2pt + AX)
draw.bezier(P(1110, 520), P(1150, 560), P(1120, 560), P(1130, 580), stroke: 1.6pt + AX)
tree(1130, 590, 50, 6, OR, w: 1pt, ang0: -160deg, ang1: -20deg)
draw.line(P(1100, 520), P(1090, 640), stroke: 1.5pt + AX)
draw.bezier(P(1090, 640), P(1085, 690), P(1095, 730), P(1090, 790), stroke: 2pt + AX)
draw.circle(P(1090, 800), radius: 0.16, fill: rgb("#1a1a1a"), stroke: none)

// 下半标签
T(P(830, 385), [轴突], size: 9.5pt)
ARR(P(760, 385), P(1085, 385), stroke: 0.8pt + DGRAY, scale: 0.42)
T(P(790, 530), [树突], size: 9.5pt)
ARR2(P(720, 530), P(1040, 590), stroke: 0.8pt + DGRAY, scale: 0.42)
T(P(760, 640), [胞体], size: 9.5pt)
ARR(P(650, 650), P(250, 790), stroke: 0.8pt + DGRAY, scale: 0.42)
ARR(P(850, 620), P(1085, 780), stroke: 0.8pt + DGRAY, scale: 0.42)
T(P(790, 715), [轴突], size: 9.5pt)
ARR(P(710, 715), P(250, 810), stroke: 0.8pt + DGRAY, scale: 0.42)
})