// ============================================================
//  图：毛细胞的激活与抑制（FoN_OER_31-5_Hair-Cell-Activation，1281x~450）
//  上：膜电位阶梯（向动纤毛偏转去极化、背离则超极化）；
//  下：静息/向动纤毛（放电增多）/背离动纤毛（放电减少）的毛细胞。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 毛细胞：cx 中心，dump 是否去极化（更圆），bend: 纤毛偏转
#let hair(cx, cy, bend: 0) = {
  // 细胞体
  draw.rect(P(cx - 35, cy), P(cx + 35, cy + 90), radius: 0.1, fill: rgb("#8ac0e0"), stroke: 2pt + black)
  draw.circle(P(cx, cy + 60), radius: 0.075, fill: rgb("#6a9ab8"), stroke: 1.2pt + black)
  // 纤毛束（3 根，向右逐渐增高）
  let hs = (34, 46, 58)
  for i in range(3) {
    let bx = cx - 14 + i * 14
    let h = hs.at(i)
    draw.line(P(bx, cy), P(bx + bend, cy - h), stroke: 2.2pt + black)
  }
  // 动纤毛（最长，最右）
  draw.line(P(cx + 14, cy), P(cx + 20 + bend * 1.2, cy - 70), stroke: 6pt + rgb("#4a4a4a"))
  draw.line(P(cx + 14, cy), P(cx + 20 + bend * 1.2, cy - 70), stroke: 1.4pt + black)
  // 突触前（绿色）+ 传入纤维
  draw.circle(P(cx, cy + 102), radius: 0.09, fill: rgb("#3fa87a"), stroke: 1.6pt + black)
  draw.line(P(cx, cy + 112), P(cx, cy + 140), stroke: 3pt + black)
  draw.line(P(cx - 20, cy + 140), P(cx + 20, cy + 140), stroke: 2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // ---------- 上：膜电位阶梯 ----------
  let y_mid = 130
  let y_dep = 60
  let y_hyp = 175
  draw.line(P(600, y_mid), P(750, y_mid), stroke: 2pt + black)
  draw.line(P(750, y_mid), P(750, y_dep), stroke: 2pt + black)
  draw.line(P(750, y_dep), P(940, y_dep), stroke: 2pt + black)
  draw.line(P(940, y_dep), P(940, y_mid), stroke: 2pt + black)
  draw.line(P(940, y_mid), P(990, y_mid), stroke: 2pt + black)
  draw.line(P(990, y_mid), P(990, y_hyp), stroke: 2pt + black)
  draw.line(P(990, y_hyp), P(1160, y_hyp), stroke: 2pt + black)
  draw.line(P(1160, y_hyp), P(1160, y_mid), stroke: 2pt + black)
  draw.line(P(1160, y_mid), P(1230, y_mid), stroke: 2pt + black)
  T(P(840, 30), [去极化], size: 13pt)
  T(P(1080, 200), [超极化], size: 13pt)
  // 左侧标签
  draw.line(P(560, 45), P(560, 180), stroke: 1.6pt + black)
  draw.line(P(540, 45), P(560, 45), stroke: 1.6pt + black)
  draw.line(P(540, 180), P(560, 180), stroke: 1.6pt + black)
  T(P(540, 110), [膜], size: 13pt, anchor: "end")
  T(P(540, 138), [电位], size: 13pt, anchor: "end")
  draw.line(P(560, 240), P(560, 300), stroke: 1.6pt + black)
  draw.line(P(540, 240), P(560, 240), stroke: 1.6pt + black)
  draw.line(P(540, 300), P(560, 300), stroke: 1.6pt + black)
  T(P(540, 265), [神经放电], size: 13pt, anchor: "end")

  // ---------- 毛细胞 ----------
  hair(640, 300, bend: 0)
  hair(880, 300, bend: 20)
  hair(1080, 300, bend: -15)

  // ---------- 底部放电（竖线尖峰） ----------
  // 静息：稀疏规律
  for x in (600, 630, 665, 700, 735, 770, 805, 840, 875, 910, 945, 980, 1015, 1050, 1085, 1120, 1155, 1190, 1225) {
    draw.line(P(x, 340), P(x, 365), stroke: 2pt + black)
  }
  T(P(640, 415), [静息], size: 13pt)
  T(P(880, 415), [朝向], size: 13pt)
  T(P(880, 443), [动纤毛], size: 13pt)
  T(P(1080, 415), [远离], size: 13pt)
  T(P(1080, 443), [动纤毛], size: 13pt)
})
