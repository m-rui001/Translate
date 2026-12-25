// =====================================================================
// 图 4.14 —— 金属增材制造技术的层次结构
// 原图：figures/fig4.14.jpg（778×355）
// 结构：顶层“金属增材制造”向下分出 5 类技术，其中粉末床熔融与
//       定向能量沉积再各自细分，右侧两条汇聚到混合技术。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 377
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let box = rgb("#f2f2f2")
#let line = rgb("#2b2b2b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 节点绘制：以中心坐标 (cx, cy) 放置若干行文字
  let node(cx, cy, w, h, lines, bold-first: true) = {
    rect(cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2, fill: box, stroke: st(line, 0.9pt))
    let n = lines.len()
    let lh = 15
    for (i, s) in lines.enumerate() {
      let wt = if i == 0 and bold-first { "bold" } else { "regular" }
      let sz = if i == 0 { 7.2pt } else { 5.4pt }
      txt(cx, cy + (i - (n - 1) / 2) * lh, s, size: sz, weight: wt)
    }
  }

  // ---------- 第一层 ----------
  node(389, 30, 196, 48, ([金属增材], [制造]))

  // ---------- 第二层：5 类技术 ----------
  node(70, 124, 125, 52, ([粘结剂喷射], [技术], [ExOne, Digital Metal]))
  node(226, 124, 155, 52, ([粉末床熔融], [技术]))
  node(400, 124, 172, 52, ([挤出技术], [Mark Forged Metal-X,], [Formfurura, Desktop Metal]))
  node(572, 124, 157, 52, ([定向能量], [沉积], [技术]))
  node(715, 124, 115, 52, ([墨水喷射], [技术], [X-Jet]))

  // ---------- 第三层 ----------
  node(174, 232, 146, 52, ([激光束], [熔化（LBM,], [SLM)]))
  node(328, 232, 126, 52, ([电子束], [熔化（EBM）]))
  node(555, 232, 148, 52, ([吹粉], [技术], [(LMD, CLAD, LENS)]))
  node(713, 232, 126, 52, ([焊丝], [技术], [(EBAM)]))

  // ---------- 第四层 ----------
  node(602, 317, 162, 44, ([混合技术], [(AM + CNC)]))

  // ---------- 连接线 ----------
  // 顶 → 第二层
  ln((389, 54), (389, 74), stroke: st(line, 0.9pt))
  ln((70, 74), (715, 74), stroke: st(line, 0.9pt))
  for x in (70, 226, 400, 572, 715) {
    ln((x, 74), (x, 98), stroke: st(line, 0.9pt))
  }
  // 粉末床熔融 → 两条细分
  ln((226, 150), (226, 174), stroke: st(line, 0.9pt))
  ln((174, 174), (328, 174), stroke: st(line, 0.9pt))
  ln((174, 174), (174, 206), stroke: st(line, 0.9pt))
  ln((328, 174), (328, 206), stroke: st(line, 0.9pt))
  // 定向能量沉积 → 两条细分
  ln((572, 150), (572, 174), stroke: st(line, 0.9pt))
  ln((555, 174), (713, 174), stroke: st(line, 0.9pt))
  ln((555, 174), (555, 206), stroke: st(line, 0.9pt))
  ln((713, 174), (713, 206), stroke: st(line, 0.9pt))
  // 输出/混合：实线由 Blown Powder 下接，虚线由 Wire Welding 折向 Hybrid
  ln((555, 258), (555, 317), stroke: st(line, 0.9pt))
  ln((555, 286), (602, 286), stroke: st(line, 0.9pt))
  ln((602, 260), (602, 255), stroke: st(line, 0.9pt))
  ln((713, 258), (713, 286), stroke: st(line, 0.9pt))
  pl(((602, 295), (713, 295)), stroke: st(line, 0.9pt, dash: (3pt, 2pt)))
  ln((713, 286), (713, 295), stroke: st(line, 0.9pt))
  ln((602, 286), (602, 295), stroke: st(line, 0.9pt), mark: none)
})
