// 图 10.8：dlD（默认）与 dlT（调优）的 y 值提琴图
// 提琴轮廓与中位线按原图像素量取。
#set page(width: 10cm, height: 10cm * 450 / 947, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *
#import "fig-10-8-data.typ": vdata

#let W = 947
#let H = 450
#let u = 10cm / W
#let c-teal = rgb("#00BFC4")
#let c-salmon = rgb("#F8766D")

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格
  for x in (276, 348.5, 421, 493, 565.5, 637) {
    seg(u, x, 31.5, x, 398, color: rgb("#EBEBEB"), thick: 0.6pt)
  }
  for y in (131, 322) {
    seg(u, 155.5, y, 708, y, color: rgb("#EBEBEB"), thick: 0.6pt)
  }

  // 两个提琴：k=0 为 dlT（上），k=1 为 dlD（下）
  let centers = (131, 322)
  let fills = (c-teal, c-salmon)
  for k in range(0, 2) {
    let cy = centers.at(k)
    let (prof, meds) = vdata.at(k)
    let upper = ()
    let lower = ()
    for p in prof {
      upper.push((p.at(0), cy - p.at(1)))
      lower.push((p.at(0), cy + p.at(1)))
    }
    let all = upper
    for i in range(0, lower.len()) { all.push(lower.at(lower.len() - 1 - i)) }
    poly(u, all, color: ink, thick: 1.3pt, fill: fills.at(k), close: true)
    let ms = if type(meds) == array { meds } else { (meds,) }
    for mx in ms {
      let hw = 0
      for p in prof { if calc.abs(p.at(0) - mx) <= 5 { hw = calc.max(hw, p.at(1)) } }
      if hw > 2 { seg(u, mx, cy - hw, mx, cy + hw, color: ink, thick: 1.3pt) }
    }
  }

  rect(u, 155.5, 31.5, 708, 398, fill: none, color: ink, thick: 1.2pt)

  // y 轴标签与轴标题
  lbl(u, 145, 131, [dlT], size: 10pt, anchor: "east")
  lbl(u, 145, 322, [dlD], size: 10pt, anchor: "east")
  lbl(u, 22, 225, [配置：dlD / dlT], size: 11pt, rot: -90deg)

  // x 轴刻度
  for (v, x) in (("0.18", 276), ("0.19", 421), ("0.20", 565.5)) {
    seg(u, x, 398, x, 409, color: ink, thick: 1.1pt)
    lbl(u, x, 432, v, size: 10pt)
  }

  // 图例
  lbl(u, 758, 150, [名称], size: 11pt, anchor: "west")
  for (k, yy, name) in ((1, 205, [dlD]), (0, 255, [dlT])) {
    rect(u, 758, yy - 16, 784, yy + 16, fill: fills.at(k), color: ink, thick: 1.1pt)
    lbl(u, 795, yy, name, size: 10pt, anchor: "west")
  }
})
