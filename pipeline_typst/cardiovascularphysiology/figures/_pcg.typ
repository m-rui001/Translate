// 心音图（phonocardiogram）时序条共用绘制函数：供 fig5.5a–g 使用
// 画面固定宽 300 像素；第一心音（M1 灰、T1 暗红）位于 x≈0 与 x≈165，
// 第二心音（A2 棕褐、P2 黑）位于 x≈78；灰色竖线阴影表示杂音时相与振幅包络。
#import "@preview/cetz:0.5.3"

#let fig-pcg(h, hatch: (), hatch-lines: ()) = {
  let U = 8.0cm / 300
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U
  set page(width: 8.0cm, height: h * 0.1cm * (8.0 / 30.0), margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
  cetz.canvas({
    import cetz.draw: *
    // 白色满幅底板
    rect(P(0, 0), P(300, h), fill: white, stroke: none)

    let c-m1 = rgb("#b0aaaa")
    let c-t1 = rgb("#522629")
    let c-a2 = rgb("#86745e")
    let c-p2 = rgb("#111111")
    let c-hatch = rgb("#cdcbcc")
    let c-pale = rgb("#d3cacb")

    // 杂音竖直阴影线（先画，位于心音条之下）
    for ln in hatch-lines {
      let (x, yt, yb) = ln
      line(P(x, yt), P(x, yb), stroke: (paint: c-hatch, thickness: lw(2.2)))
    }

    // 左缘被裁切的第一心音：M1 灰条 + T1 暗红条
    rect(P(0, 11), P(1.5, h - 17), fill: c-pale, stroke: none)
    rect(P(1.8, 8), P(5.4, h - 14), fill: c-m1, stroke: none)
    rect(P(5.8, 18), P(9.2, h - 31), fill: c-t1, stroke: none)

    // 第二心音 S2：A2（棕褐）+ P2（黑）
    rect(P(76, 3), P(79.2, h - 19), fill: c-a2, stroke: none)
    rect(P(81, 20), P(84.2, h - 33), fill: c-p2, stroke: none)

    // 下一次心搏的第一心音：M1（灰）+ T1（暗红）
    rect(P(160.5, 2), P(164, h - 19), fill: c-m1, stroke: none)
    rect(P(165, 18), P(169.5, h - 30), fill: c-t1, stroke: none)

    // 右侧图例色块
    rect(P(267, 2), P(271, 25), fill: c-m1, stroke: none)
    rect(P(267, 28), P(271, 51), fill: c-t1, stroke: none)
    rect(P(267, 54), P(271, 78), fill: c-a2, stroke: none)
    rect(P(267, 81), P(271, 100), fill: c-p2, stroke: none)

    // 图例文字
    let fs = 21.5 * U
    for (lab, yc) in (("M1", 14), ("T1", 40), ("A2", 66), ("P2", 91)) {
      content(P(276.5, yc), anchor: "west", text(size: fs, fill: rgb("#1a1a1a"), lab))
    }
  })
}
