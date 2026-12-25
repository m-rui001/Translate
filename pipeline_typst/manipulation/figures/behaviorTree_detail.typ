// =====================================================================
// behaviorTree_detail —— 完整行为树细节（根 ?→→ 与五个 Fallback）
// 原图：pipeline_typst/manipulation/figures/behaviorTree_detail.png（1250×222 px）
// 每个 Fallback 下有两个叶子：左椭圆（条件）、右圆角框（动作）；底部按原图裁切。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1250
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 222 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#let ellipse(cx, cy, rx, ry, stroke: 1pt) = {
  let pts = range(48).map(i => {
    let t = 2 * calc.pi * i / 48
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(1250, 222), fill: white, stroke: none)

  // 根 Fallback 与右侧 Ask for Help
  draw.rect(P(616, 2), P(654, 39), stroke: 1.1pt)
  draw.content(P(635, 20), text(size: 10pt)[?], anchor: "center")
  draw.rect(P(717, 36), P(800, 80), radius: 3pt, stroke: 1pt)
  draw.content(P(758, 58), text(size: 6pt)[请求帮助], anchor: "center")
  draw.line(P(654, 22), P(717, 48), stroke: 1pt)

  // 根下方的 Sequence 节点 →
  draw.rect(P(617, 68), P(652, 100), stroke: 1.1pt)
  draw.content(P(634.5, 84), text(size: 10pt)[→], anchor: "center")
  draw.line(P(635, 39), P(635, 68), stroke: 1pt)

  // 第五个 ? 节点中心列位置（等间距 252.5 px）
  let cols = (135, 386, 635, 889, 1141)
  // → 底部分叉到五个 ? 节点
  for cx in cols {
    draw.line(P(635, 100), P(cx, 136), stroke: 1pt)
    draw.rect(P(cx - 19, 136), P(cx + 19, 173), stroke: 1pt)
    draw.content(P(cx, 154), text(size: 9pt)[?], anchor: "center")
  }

  // 每列下方叶子：左椭圆（条件）、右圆角框（动作）
  let items = (
    ([找到球], [找 \ 球]),
    ([球靠近], [接近 \ 球]),
    ([球已抓取], [抓取 \ 球]),
    ([箱近], [接近 \ 箱]),
    ([球已放置], [放置 \ 球]),
  )
  for (i, (cond, act)) in items.enumerate() {
    let cx = cols.at(i)
    let ex = cx - 57
    let bx = cx + 28
    // ? 底部到两个叶子的连线
    draw.line(P(cx, 173), P(cx, 177), stroke: 1pt)
    draw.line(P(ex, 177), P(bx + 38, 177), stroke: 1pt)
    draw.line(P(ex, 177), P(ex, 190), stroke: 1pt)
    
    // 左椭圆（条件）
    ellipse(ex, 199.5, 50, 22.5, stroke: 1pt)
    draw.content(P(ex, 199.5), text(size: 6pt)[#cond], anchor: "center")
    // 右圆角框（动作）
    draw.rect(P(bx, 177), P(bx + 76, 222), radius: 3pt, stroke: 1pt)
    draw.content(P(bx + 38, 199.5), text(size: 6pt)[#act], anchor: "center")
  }
})
