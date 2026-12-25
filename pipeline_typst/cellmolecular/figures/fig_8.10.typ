// =====================================================================
// 图 8.10 —— 人类有丝分裂中期染色体铺展（荧光显微照片示意）
// 原图：figures/fig_8.10.jpeg（1254×542）
// 左侧黑底为分散的中期染色体；右侧文字说明制样与显带/形态观察；
// 右下角 5 μm 标尺。原图为照片，重绘以灰阶矢量杆状近似示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1254
#let H = 542
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 1.84pt, lang: "zh", region: "cn")

// 一根染色体（两条姐妹染色单体，带亮带）
#let chrom(x, y, ang: 0deg, len: 70) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let tr(px, py) = (x + px * ca - py * sa, y + px * sa + py * ca)
  for off in (-9, 9) {
    let a = tr(-len / 2, off)
    let b = tr(len / 2, off)
    ln(a, b, stroke: st(rgb("#8a8a8a"), 7pt))
    // 明暗带
    for i in range(4) {
      let t0 = -0.35 + i * 0.22
      ln(tr(len * t0, off), tr(len * (t0 + 0.1), off), stroke: st(rgb("#d8d8d8"), 6pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧黑底照片 ----------------
  rect(0, 0, 566, 542, fill: rgb("#060606"), stroke: none)
  // 染色体散布（位置/角度近似原图）
  let chs = (
    (205, 35, 30deg, 58), (155, 115, 20deg, 70), (250, 105, -15deg, 72),
    (300, 105, -20deg, 66), (115, 145, 35deg, 62), (245, 145, -25deg, 66),
    (255, 220, -55deg, 76), (196, 235, -40deg, 70), (290, 188, -30deg, 66),
    (150, 190, 40deg, 58), (170, 265, -30deg, 62), (225, 292, -65deg, 70),
    (365, 180, 20deg, 52), (330, 255, -35deg, 58), (405, 190, 25deg, 52),
    (430, 270, 40deg, 60), (480, 285, 55deg, 56), (335, 330, -65deg, 74),
    (190, 350, -35deg, 62), (120, 325, -70deg, 60), (300, 388, -20deg, 66),
    (390, 345, 30deg, 56), (455, 355, 45deg, 56), (380, 420, 20deg, 62),
    (265, 460, -55deg, 66), (145, 430, -60deg, 60), (450, 470, -45deg, 58),
    (335, 505, 35deg, 52), (495, 415, -50deg, 54), (60, 215, 10deg, 40),
  )
  for (x, y, a, len) in chs { chrom(x, y, ang: a, len: len) }
  // 标尺
  txt(452, 480, [5 μm], size: 6.44pt, weight: "bold", fill: white)
  rect(410, 512, 495, 520, fill: white, stroke: none)

  // ---------------- 右侧文字 ----------------
  txt(600, 95, [人类染色体], size: 7.81pt, weight: "bold", anchor: "west")
  let lines = (
    [有丝分裂染色体是],
    [通过细胞破裂传播],
    [有丝分裂和染色以],
    [显示条带和],
    [形态变异],
    [沿着它们的长度。],
  )
  for (i, s) in lines.enumerate() {
    txt(598, 185 + i * 52, s, size: 7.81pt, weight: "bold", anchor: "west")
  }
})
