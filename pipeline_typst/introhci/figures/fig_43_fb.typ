// ============================================================
//  图 43-3（原 fig_43_fb.png） 控制组与实验组在“减少消极内容”
//  与“减少积极内容”两种任务下的词频（百分比）条形图（含误差棒）。
//  上图为总词频，下图为消极词频；原图 790×756。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 790
#let H = 756
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let ctrl = rgb("#3b5a8c")
#let expt = rgb("#a9b8dc")
#let figpage(wcm, hpx, wpx, body) = {
  set page(width: wcm * 1cm, height: wcm * hpx / wpx * 1cm, margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn", size: 8pt)
  body
}

#figpage(wcm, H, W, context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ln(a, b, t: 1.2pt) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: t))
  }
  let txt(x, y, body, size: 10pt, anchor: "center", weight: "regular", angle: 0deg) = {
    let c = text(size: size, weight: weight, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  let errbar(x, y, half: 16, w: 17) = {
    ln((x, y - half), (x, y + half), t: 1.6pt)
    ln((x - w, y - half), (x + w, y - half), t: 1.6pt)
    ln((x - w, y + half), (x + w, y + half), t: 1.6pt)
  }

  // ================= 上图：总词频 =================
  // 坐标轴
  ln((125, 80), (125, 408), t: 1.4pt)
  ln((125, 399), (755, 399), t: 1.4pt)
  for (yy, lab) in ((85, [5.4]), (164, [5.3]), (242, [5.2]), (321, [5.1]), (399, [5.0])) {
    ln((117, yy), (125, yy), t: 1.4pt)
    txt(95, yy, lab, size: 10.6pt)
  }
  txt(38, 245, [总词频（百分比）], size: 10.8pt, angle: -90deg)

  // 柱子（上端在数值处，下端 399）
  draw.rect(P(150, 212), P(265, 399), fill: ctrl, stroke: none)
  draw.rect(P(267, 171), P(385, 399), fill: expt, stroke: none)
  draw.rect(P(510, 194), P(628, 399), fill: ctrl, stroke: none)
  draw.rect(P(631, 305), P(749, 399), fill: expt, stroke: none)
  // 黑色轮廓（上边与两侧）
  draw.line(P(150, 399), P(150, 212), P(265, 212), P(265, 399), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(267, 399), P(267, 171), P(385, 171), P(385, 399), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(510, 399), P(510, 194), P(628, 194), P(628, 399), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(631, 399), P(631, 305), P(749, 305), P(749, 399), stroke: (paint: ink, thickness: 1.2pt))
  errbar(207, 212)
  errbar(326, 171)
  errbar(569, 194)
  errbar(690, 305)
  txt(250, 425, [减少消极内容], size: 10.8pt)
  txt(630, 425, [减少积极内容], size: 10.8pt)

  // ================= 下图：消极词频 =================
  ln((125, 455), (125, 710), t: 1.4pt)
  ln((125, 466), (755, 466), t: 1.4pt)
  for (yy, lab) in ((466, [1.50]), (546, [1.60]), (626, [1.70]), (706, [1.80])) {
    ln((117, yy), (125, yy), t: 1.4pt)
    txt(95, yy, lab, size: 10.6pt)
  }
  txt(38, 590, [消极词频（百分比）], size: 10.8pt, angle: -90deg)

  // 向下延伸的柱子（从 466 到对应值）
  draw.rect(P(150, 466), P(265, 691), fill: ctrl, stroke: none)
  draw.rect(P(267, 466), P(385, 633), fill: expt, stroke: none)
  draw.rect(P(510, 466), P(628, 700), fill: ctrl, stroke: none)
  draw.rect(P(631, 466), P(749, 700), fill: expt, stroke: none)
  draw.line(P(150, 466), P(150, 691), P(265, 691), P(265, 466), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(267, 466), P(267, 633), P(385, 633), P(385, 466), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(510, 466), P(510, 700), P(628, 700), P(628, 466), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(631, 466), P(631, 700), P(749, 700), P(749, 466), stroke: (paint: ink, thickness: 1.2pt))
  errbar(207, 691, half: 14)
  errbar(326, 633, half: 14)
  errbar(569, 700, half: 14)
  errbar(690, 700, half: 14)
  txt(250, 735, [减少消极内容], size: 10.8pt)
  txt(630, 735, [减少积极内容], size: 10.8pt)

  // ================= 图例 =================
  draw.rect(P(536, 66), P(727, 152), fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.rect(P(550, 82), P(576, 104), fill: ctrl, stroke: (paint: ink, thickness: 0.8pt))
  txt(592, 94, [控制组], size: 10.8pt, anchor: "west")
  draw.rect(P(550, 116), P(576, 138), fill: expt, stroke: (paint: ink, thickness: 0.8pt))
  txt(592, 128, [实验组], size: 10.8pt, anchor: "west")
}, length: 1cm))
