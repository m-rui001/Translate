// 图 10.14：7 种算法（cvglmnet/dl/kkn/ranger/rpart/svm/xgboost）的 T/D 变体 y 值提琴图
// 提琴轮廓按原图像素量取（每行对称），中位线位置同样量取。
#set page(width: 12cm, height: 12cm * 1480 / 1078, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *
#import "fig-10-14-data.typ": violin-data

#let W = 1078
#let H = 1480
#let u = 12cm / W

// 行标签（自上而下）
#let rownames = ("xgboostT", "xgboostD", "svmT", "svmD", "rpartT", "rpartD", "rangerT", "rangerD", "kknT", "kknD", "dlT", "dlD", "cvglmnetT", "cvglmnetD")
// 颜色：按算法（7 色）
#let colmap = (
  "xgboost": rgb("#FB61D7"), "svm": rgb("#A58AFF"), "rpart": rgb("#00B6EB"),
  "ranger": rgb("#00C094"), "kkn": rgb("#53B400"), "dl": rgb("#C49A00"), "cvglmnet": rgb("#F8766D"),
)
#let getcol(name) = {
  if name.starts-with("cvglmnet") { colmap.at("cvglmnet") }
  else if name.starts-with("dl") { colmap.at("dl") }
  else if name.starts-with("kkn") { colmap.at("kkn") }
  else if name.starts-with("ranger") { colmap.at("ranger") }
  else if name.starts-with("rpart") { colmap.at("rpart") }
  else if name.starts-with("svm") { colmap.at("svm") }
  else { colmap.at("xgboost") }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格线（水平对应各行；竖直对应 0.18/0.20/0.22 及次刻度）
  for k in range(0, 14) {
    let cy = 85.5 + 93.6 * k
    seg(u, 179.5, cy, 799.5, cy, color: rgb("#EBEBEB"), thick: 0.6pt)
  }
  for x in (294, 379, 464, 548.5, 633.5, 718.5) {
    seg(u, x, 29.5, x, 1359.5, color: rgb("#EBEBEB"), thick: 0.6pt)
  }

  // 14 个提琴
  for k in range(0, 14) {
    let cy = 85.5 + 93.6 * k
    let (prof, meds) = violin-data.at(k)
    let upper = ()
    let lower = ()
    for p in prof {
      upper.push((p.at(0), cy - p.at(1)))
      lower.push((p.at(0), cy + p.at(1)))
    }
    let all = upper
    for i in range(0, lower.len()) { all.push(lower.at(lower.len() - 1 - i)) }
    poly(u, all, color: ink, thick: 1.2pt, fill: getcol(rownames.at(k)), close: true)
    // 中位线
    let ms = if type(meds) == array { meds } else { (meds,) }
    for mx in ms {
      let hw = 0
      for p in prof { if calc.abs(p.at(0) - mx) <= 6 { hw = calc.max(hw, p.at(1)) } }
      if hw > 2 { seg(u, mx, cy - hw, mx, cy + hw, color: ink, thick: 1.2pt) }
    }
  }

  // 面板边框
  rect(u, 179.5, 29.5, 799.5, 1359.5, fill: none, color: ink, thick: 1.2pt)

  // y 轴行标签
  for k in range(0, 14) {
    lbl(u, 170, 85.5 + 93.6 * k + 1, rownames.at(k), size: 9.5pt, anchor: "east")
  }
  lbl(u, 12, 695, [算法], size: 10.5pt, rot: -90deg)

  // x 轴刻度与标题
  for (v, x) in (("0.18", 294), ("0.20", 464), ("0.22", 633.5)) {
    seg(u, x, 1359.5, x, 1371, color: ink, thick: 1.1pt)
    lbl(u, x, 1405, v, size: 10.5pt)
  }
  lbl(u, 489, 1450, [y], size: 10.5pt)

  // 图例
  lbl(u, 820, 560, [算法], size: 12pt, anchor: "west")
  let leg = (("cvglmnet", "cvglmnet"), ("dl", "dl"), ("kkn", "kkn"), ("ranger", "ranger"), ("rpart", "rpart"), ("svm", "svm"), ("xgboost", "xgboost"))
  for k in range(0, 7) {
    let yy = 600 + k * 44
    rect(u, 820, yy - 16, 856, yy + 16, fill: colmap.at(leg.at(k).at(0)), color: ink, thick: 1.1pt)
    lbl(u, 870, yy, leg.at(k).at(1), size: 10.5pt, anchor: "west")
  }
})
