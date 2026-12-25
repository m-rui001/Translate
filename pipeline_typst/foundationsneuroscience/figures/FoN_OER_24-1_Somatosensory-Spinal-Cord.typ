// ============================================================
//  图：躯体感觉的脊髓通路（FoN_OER_24-1_Somatosensory-Spinal-Cord，1281x~601）
//  红色示初级传入纤维：自背根神经节（含躯体感觉细胞体）进入脊髓，
//  在背柱内上行；同时示背角、背根、腹根、脊神经等结构。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  spinal-base(u, dy: -40, body: white, gray: rgb("#b9b9b9"), nerve: white)
  let red = rgb("#d63a3a")
  // 初级传入纤维（自左端进入）
  draw.line(P(180, 300), P(255, 300), stroke: 2.4pt + red)
  // 经背根神经节（红点细胞体）
  draw.bezier(P(255, 300), P(300, 270), P(280, 285), P(295, 275), stroke: 2.4pt + red)
  draw.circle(P(330, 215), radius: 0.13, fill: red, stroke: 1pt + black)
  // 沿背根上行进入背柱
  draw.bezier(P(330, 205), P(400, 130), P(360, 165), P(420, 110), stroke: 2.4pt + red)
  draw.bezier(P(420, 110), P(540, 70), P(480, 88), P(520, 72), stroke: 2.4pt + red)
  // 在脊髓背柱内上行并在背角分支
  draw.bezier(P(520, 72), P(600, 70), P(560, 70), P(585, 66), stroke: 2.4pt + red)
  draw.bezier(P(555, 70), P(575, 110), P(565, 90), P(572, 100), stroke: 2pt + red)
  draw.circle(P(575, 118), radius: 0.09, fill: red, stroke: none)

  // 标签
  T(P(120, 160), [躯体感觉], size: 10pt)
  T(P(120, 188), [胞体], size: 10pt)
  ARR(P(190, 205), P(322, 215), stroke: 0.9pt + black, scale: 0.42)
  T(P(250, 55), [上行], size: 10pt)
  T(P(250, 83), [纤维], size: 10pt)
  ARR(P(360, 70), P(480, 75), stroke: 0.9pt + black, scale: 0.42)
  T(P(430, 25), [背侧], size: 10pt)
  T(P(430, 52), [索], size: 10pt)
  ARR(P(465, 60), P(552, 100), stroke: 0.9pt + black, scale: 0.42)
  T(P(620, 45), [背侧], size: 10pt)
  T(P(620, 72), [角], size: 10pt)
  ARR(P(650, 85), P(590, 150), stroke: 0.9pt + black, scale: 0.42)
  T(P(760, 125), [背根], size: 10pt, anchor: "start")
  ARR(P(755, 140), P(610, 175), stroke: 0.9pt + black, scale: 0.42)
  T(P(780, 245), [背根], size: 10pt, anchor: "start")
  T(P(780, 272), [神经节], size: 10pt, anchor: "start")
  ARR(P(775, 258), P(682, 255), stroke: 0.9pt + black, scale: 0.42)
  T(P(800, 335), [脊神经], size: 10pt, anchor: "start")
  ARR(P(795, 340), P(750, 340), stroke: 0.9pt + black, scale: 0.42)
  T(P(790, 510), [腹根], size: 10pt, anchor: "start")
  ARR(P(785, 510), P(690, 485), stroke: 0.9pt + black, scale: 0.42)
  T(P(90, 465), [初级], size: 10pt)
  T(P(90, 493), [传入纤维], size: 10pt)
  ARR(P(180, 445), P(185, 310), stroke: 0.9pt + black, scale: 0.42)
})
