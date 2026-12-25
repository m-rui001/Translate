// =====================================================================
// 图 ch11_fig02 —— SAR 影像预处理流程（单行六步流程图）
// 原图 923×97：轨道文件应用 → 滑窗滤波 →
// 辐射定标 → To dB → 地形校正 → 子集生成
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 97
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 六个圆角步骤框
  let boxes = (
    (8, "轨道文件应用"),
    (160, "滑窗滤波"),
    (330, "辐射定标"),
    (512, "To dB"),
    (642, "地形校正"),
    (786, "子集生成"),
  )
  for b in boxes {
    let x0 = b.at(0)
    let w = if b.at(1) == "滑窗滤波" { 150 } else if b.at(1) == "辐射定标" { 166 } else if b.at(1) == "地形校正" { 130 } else if b.at(1) == "子集生成" { 130 } else if b.at(1) == "轨道文件应用" { 136 } else { 110 }
    rect(x0, 10, x0 + w, 84, fill: white, stroke: (paint: black, thickness: 1.4pt), radius: 10pt)
    // 分行显示（按单词）
    let words = b.at(1).split(" ")
    if words.len() == 2 {
      txt(x0 + w / 2, 36, words.at(0), size: 10pt)
      txt(x0 + w / 2, 58, words.at(1), size: 10pt)
    } else if words.len() == 3 {
      txt(x0 + w / 2, 28, words.at(0), size: 10pt)
      txt(x0 + w / 2, 48, words.at(1), size: 10pt)
      txt(x0 + w / 2, 68, words.at(2), size: 10pt)
    } else {
      txt(x0 + w / 2, 47, b.at(1), size: 10pt)
    }
    // 箭头到下一框
    if b != boxes.last() {
      arr((x0 + w + 4, 47), (x0 + w + 16, 47), stroke: 1.4pt, scale: 0.6)
    }
  }
})
