// 图 8.7：rangerT 与 rangerD 的 y 值提琴图
#set page(width: 10cm, height: 10cm * 426 / 955, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 955
#let H = 426
#let u = 10cm / W
#let c-teal = rgb("#00BFC4")
#let c-salmon = rgb("#F8766D")
#let gauss(x, c, s, h) = h * calc.exp(-((x - c) * (x - c)) / (2 * s * s))

// 面板 x：[190, 555] 对应 y 值 0.165..0.215
#let X(v) = 190 + (v - 0.165) / 0.05 * 365

// 由高斯混合生成提琴轮廓并绘制
#let violin(cy, comps, fillcol) = {
  let prof = ()
  for i in range(0, 180) {
    let v = 0.164 + i * 0.0003
    let hw = 0.0
    for (c, s, h) in comps { hw = hw + gauss(v, c, s, h) }
    prof.push((X(v), calc.min(hw, 72)))
  }
  let upper = ()
  let lower = ()
  for (x, hw) in prof {
    if hw > 1.0 { upper.push((x, cy - hw)); lower.push((x, cy + hw)) }
  }
  let all = upper
  for i in range(0, lower.len()) { all.push(lower.at(lower.len() - 1 - i)) }
  if all.len() > 2 { poly(u, all, color: ink, thick: 1.3pt, fill: fillcol, close: true) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0.17, 0.18, 0.19, 0.20, 0.21) { seg(u, X(v), 45, X(v), 370, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for y in (128, 300) { seg(u, 190, y, 555, y, color: rgb("#EBEBEB"), thick: 0.6pt) }

  // rangerT（上，青色）
  violin(128, ((0.1700, 0.0022, 22), (0.1715, 0.0012, 16), (0.1760, 0.0020, 9), (0.1800, 0.0020, 12), (0.1905, 0.0028, 60), (0.1940, 0.0018, 22), (0.1975, 0.0022, 26), (0.2070, 0.0018, 9), (0.2110, 0.0012, 8)), c-teal)
  // rangerD（下，橙色）
  violin(300, ((0.1765, 0.0025, 18), (0.1810, 0.0022, 20), (0.1850, 0.0022, 18), (0.1940, 0.0026, 38), (0.2000, 0.0022, 52), (0.2030, 0.0016, 24), (0.2120, 0.0018, 20)), c-salmon)
  // 中位线
  for (x, cy, hh) in ((X(0.170), 128, 22), (X(0.195), 300, 44)) { seg(u, x, cy - hh, x, cy + hh, color: ink, thick: 2.6pt) }

  rect(u, 190, 45, 555, 370, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0.18, "0.18"), (0.19, "0.19"), (0.20, "0.20")) { seg(u, X(v), 370, X(v), 382, color: ink, thick: 1.1pt); lbl(u, X(v), 408, s, size: 10pt) }
  lbl(u, 172, 128, [rangerT], size: 10pt, anchor: "east")
  lbl(u, 172, 300, [rangerD], size: 10pt, anchor: "east")
  lbl(u, 40, 210, [配置：rangerD / rangerT], size: 11pt, rot: -90deg)

  // 图例
  lbl(u, 628, 175, [名称], size: 12pt, anchor: "west")
  rect(u, 628, 222, 656, 254, fill: c-salmon, color: ink, thick: 1.1pt)
  lbl(u, 665, 239, [rangerD], size: 10.5pt, anchor: "west")
  rect(u, 628, 270, 656, 302, fill: c-teal, color: ink, thick: 1.1pt)
  lbl(u, 665, 287, [rangerT], size: 10.5pt, anchor: "west")
})
