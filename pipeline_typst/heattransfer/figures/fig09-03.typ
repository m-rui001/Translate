// 图 9.3 图 9.2 中四种沸腾区域的典型照片：(b) 汽柱与汽块区两视图（旋转 90° 排版，灰阶示意近似）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9.02cm, height: 20.35cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 759
#let ph = 1117
#let u = 9.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: -90deg) = {
  let body = rotate(rot, reflow: true, text(size: size)[#s])
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 照片区域（灰阶底）
  let px0 = 140.0
  let px1 = 440.0
  let py0 = 8.0
  let py1 = 1112.0
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#b8b8b8"), stroke: none)
  // 右侧受热壁面（深色竖条，粗糙）
  draw.rect(P(px1 - 55, py0), P(px1, py1), fill: rgb("#2a2a2a"), stroke: none)
  for k in range(0, 140) {
    let y = py0 + 8 + k * 7.9
    let rr = 6 + 5 * calc.sin(k * 1.7)
    draw.circle(P(px1 - 40 + 8 * calc.sin(k * 2.3), y), radius: rr * u, fill: rgb("#181818"), stroke: none)
  }
  // 液膜/汽柱（左侧深色不规则块，灰阶插画近似）
  for k in range(0, 26) {
    let y = py0 + 25 + k * 42
    let w = 95 + 55 * calc.sin(k * 0.9 + 0.5)
    if calc.rem(k, 3) == 0 {
      // 亮的汽柱通道
      draw.line(P(px1 - 90, y), P(px1 - 90 - w, y - 10), stroke: 3.4pt + rgb("#666"))
    } else {
      // 不规则深色汽块
      let pts = ()
      let cx = px1 - 110 - 35 * calc.sin(k * 1.3)
      let cy = y
      for j in range(0, 13) {
        let a = 2 * calc.pi * j / 12.0
        let rr = 1 + 0.3 * calc.sin(3 * a + k)
        pts.push(P(cx + w * 0.55 * rr * calc.cos(a), cy + 26 * rr * calc.sin(a)))
      }
      draw.line(..pts, close: true, fill: rgb("#2e2e2e"), stroke: 1.2pt + rgb("#222"))
      // 内部高光
      draw.circle(P(cx - 10, cy - 6), radius: (6 + calc.rem(k, 5)) * u, fill: rgb("#9e9e9e"), stroke: none)
    }
  }
  // 左侧说明文字（自下而上阅读，旋转 -90°）
  L(60, 1005, [长 3.45 cm、直径 0.645 mm 的丝在甲醇中], size: 13pt, anchor: "start")
  L(92, 1005, [10 倍地面常重力下，$q = 1.04 times 10^6 "W/m"^2$], size: 13pt, anchor: "start")
  // 右侧说明文字
  L(520, 1005, [长 3.75 cm、直径 1.64 mm 的丝在苯中], size: 13pt, anchor: "start")
  L(552, 1005, [地面常重力下，$q = 0.35 times 10^6 "W/m"^2$], size: 13pt, anchor: "start")
  L(690, 920, [b. 弹状流与柱状流区两视图。], size: 13pt, anchor: "start")
  // 图框（细边）
  draw.rect(P(px0, py0), P(px1, py1), stroke: 1.2pt)
})
