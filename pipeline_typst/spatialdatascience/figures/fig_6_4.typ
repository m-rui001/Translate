// =====================================================================
// 图 6.4 —— 四维栅格数据立方体的时间/波段/空间过滤（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_6_4.png（1465×1399 px）
//
// 上半部：3 个时间 × 4 个波段（blue/green/red/nir）的 6×7 栅格切片，
//   右侧标出 y 坐标（7167130…7165930）、下方标出 x 坐标（466380…467380）。
// 中部：三个粗箭头分别表示 按时间过滤 / 按波段过滤 / 按空间过滤。
// 下半部：三组过滤结果（4 波段 × 3 时间），被选中的单元保留数据色并以粗黑框标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1465×1399，宽 18 cm
#let u = 18 / 1465
#set page(width: 18cm, height: 1399 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 顶层 12 个栅格的数据颜色：data[time][band][row][col]
#let data = (
  (
  (
    (rgb("#87cad9"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#87cad9"), rgb("#9bd2de"), rgb("#6ec2d3"),),
    (rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"),),
    (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#bbdfe8"),),
    (rgb("#4091ad"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#acd9e4"),),
    (rgb("#409cb6"), rgb("#3fa6be"), rgb("#409cb6"), rgb("#3eb0c5"), rgb("#bbdfe8"), rgb("#87cad9"),),
    (rgb("#4091ad"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#4ebacc"), rgb("#9bd2de"), rgb("#bbdfe8"),),
    (rgb("#3fa6be"), rgb("#6ec2d3"), rgb("#6ec2d3"), rgb("#bbdfe8"), rgb("#bbdfe8"), rgb("#87cad9"),),
  ),
  (
    (rgb("#86c493"), rgb("#b5dabc"), rgb("#5db271"), rgb("#86c493"), rgb("#73bb82"), rgb("#5db271"),),
    (rgb("#73bb82"), rgb("#73bb82"), rgb("#c2e0c7"), rgb("#86c493"), rgb("#5db271"), rgb("#98cca1"),),
    (rgb("#73bb82"), rgb("#73bb82"), rgb("#399d45"), rgb("#43a85c"), rgb("#399d45"), rgb("#a7d3af"),),
    (rgb("#399d45"), rgb("#5db271"), rgb("#43a85c"), rgb("#399139"), rgb("#5db271"), rgb("#a7d3af"),),
    (rgb("#5db271"), rgb("#399d45"), rgb("#399139"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#86c493"),),
    (rgb("#43a85c"), rgb("#399139"), rgb("#73bb82"), rgb("#86c493"), rgb("#a7d3af"), rgb("#c2e0c7"),),
    (rgb("#399d45"), rgb("#5db271"), rgb("#86c493"), rgb("#c2e0c7"), rgb("#c2e0c7"), rgb("#a7d3af"),),
  ),
  (
    (rgb("#e8a3b1"), rgb("#f3c6ce"), rgb("#d2667f"), rgb("#edafbb"), rgb("#df8799"), rgb("#e495a5"),),
    (rgb("#e495a5"), rgb("#df8799"), rgb("#f5d0d6"), rgb("#d2667f"), rgb("#d9788d"), rgb("#edafbb"),),
    (rgb("#df8799"), rgb("#df8799"), rgb("#ca5472"), rgb("#df8799"), rgb("#d9788d"), rgb("#f0bbc5"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#e495a5"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"),),
    (rgb("#ca5472"), rgb("#d9788d"), rgb("#d2667f"), rgb("#df8799"), rgb("#f3c6ce"), rgb("#edafbb"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#df8799"), rgb("#e8a3b1"), rgb("#f0bbc5"), rgb("#f5d0d6"),),
    (rgb("#d9788d"), rgb("#e495a5"), rgb("#e495a5"), rgb("#f5d0d6"), rgb("#f5d0d6"), rgb("#edafbb"),),
  ),
  (
    (rgb("#c68bd4"), rgb("#d3a7de"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
    (rgb("#cd99d9"), rgb("#d3a7de"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#cd99d9"),),
    (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
    (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
    (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#cd99d9"),),
    (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
    (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
  ),
),
  (
  (
    (rgb("#3fa6be"), rgb("#bbdfe8"), rgb("#409cb6"), rgb("#87cad9"), rgb("#6ec2d3"), rgb("#6ec2d3"),),
    (rgb("#6ec2d3"), rgb("#4ebacc"), rgb("#acd9e4"), rgb("#4091ad"), rgb("#409cb6"), rgb("#6ec2d3"),),
    (rgb("#3eb0c5"), rgb("#409cb6"), rgb("#409cb6"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"),),
    (rgb("#4091ad"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#87cad9"),),
    (rgb("#4091ad"), rgb("#4091ad"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#6ec2d3"),),
    (rgb("#4091ad"), rgb("#409cb6"), rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#87cad9"), rgb("#87cad9"),),
    (rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#acd9e4"), rgb("#acd9e4"),),
  ),
  (
    (rgb("#43a85c"), rgb("#c2e0c7"), rgb("#5db271"), rgb("#98cca1"), rgb("#43a85c"), rgb("#5db271"),),
    (rgb("#86c493"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#86c493"), rgb("#5db271"), rgb("#86c493"),),
    (rgb("#86c493"), rgb("#5db271"), rgb("#5db271"), rgb("#399d45"), rgb("#399d45"), rgb("#86c493"),),
    (rgb("#43a85c"), rgb("#43a85c"), rgb("#43a85c"), rgb("#399139"), rgb("#86c493"), rgb("#a7d3af"),),
    (rgb("#5db271"), rgb("#399139"), rgb("#399139"), rgb("#73bb82"), rgb("#a7d3af"), rgb("#86c493"),),
    (rgb("#43a85c"), rgb("#399d45"), rgb("#86c493"), rgb("#98cca1"), rgb("#a7d3af"), rgb("#a7d3af"),),
    (rgb("#43a85c"), rgb("#43a85c"), rgb("#73bb82"), rgb("#b5dabc"), rgb("#c2e0c7"), rgb("#c2e0c7"),),
  ),
  (
    (rgb("#df8799"), rgb("#f5d0d6"), rgb("#d2667f"), rgb("#edafbb"), rgb("#d2667f"), rgb("#e495a5"),),
    (rgb("#e8a3b1"), rgb("#df8799"), rgb("#f3c6ce"), rgb("#ca5472"), rgb("#d9788d"), rgb("#e8a3b1"),),
    (rgb("#df8799"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#d9788d"), rgb("#edafbb"),),
    (rgb("#ca5472"), rgb("#ca5472"), rgb("#e495a5"), rgb("#d2667f"), rgb("#df8799"), rgb("#f0bbc5"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#edafbb"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#e495a5"), rgb("#e8a3b1"), rgb("#f0bbc5"), rgb("#f3c6ce"),),
    (rgb("#d9788d"), rgb("#df8799"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#f5d0d6"), rgb("#f3c6ce"),),
  ),
  (
    (rgb("#c68bd4"), rgb("#d3a7de"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
    (rgb("#cd99d9"), rgb("#cd99d9"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#c68bd4"),),
    (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
    (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
    (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#c68bd4"),),
    (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d3a7de"),),
    (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d8b2e3"),),
  ),
),
  (
  (
    (rgb("#3eb0c5"), rgb("#bbdfe8"), rgb("#4091ad"), rgb("#87cad9"), rgb("#87cad9"), rgb("#87cad9"),),
    (rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#87cad9"),),
    (rgb("#3eb0c5"), rgb("#409cb6"), rgb("#4091ad"), rgb("#4091ad"), rgb("#409cb6"), rgb("#acd9e4"),),
    (rgb("#4091ad"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#87cad9"),),
    (rgb("#4091ad"), rgb("#409cb6"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#9bd2de"), rgb("#9bd2de"),),
    (rgb("#4091ad"), rgb("#4091ad"), rgb("#3eb0c5"), rgb("#6ec2d3"), rgb("#acd9e4"), rgb("#acd9e4"),),
    (rgb("#409cb6"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#acd9e4"), rgb("#acd9e4"), rgb("#9bd2de"),),
  ),
  (
    (rgb("#5db271"), rgb("#c2e0c7"), rgb("#43a85c"), rgb("#98cca1"), rgb("#43a85c"), rgb("#73bb82"),),
    (rgb("#73bb82"), rgb("#5db271"), rgb("#b5dabc"), rgb("#98cca1"), rgb("#73bb82"), rgb("#98cca1"),),
    (rgb("#73bb82"), rgb("#43a85c"), rgb("#399d45"), rgb("#399139"), rgb("#399139"), rgb("#98cca1"),),
    (rgb("#43a85c"), rgb("#43a85c"), rgb("#43a85c"), rgb("#399139"), rgb("#73bb82"), rgb("#98cca1"),),
    (rgb("#5db271"), rgb("#399139"), rgb("#399139"), rgb("#86c493"), rgb("#a7d3af"), rgb("#98cca1"),),
    (rgb("#43a85c"), rgb("#399139"), rgb("#86c493"), rgb("#98cca1"), rgb("#c2e0c7"), rgb("#b5dabc"),),
    (rgb("#399d45"), rgb("#399139"), rgb("#73bb82"), rgb("#c2e0c7"), rgb("#c2e0c7"), rgb("#c2e0c7"),),
  ),
  (
    (rgb("#df8799"), rgb("#f5d0d6"), rgb("#ca5472"), rgb("#edafbb"), rgb("#d2667f"), rgb("#e495a5"),),
    (rgb("#e495a5"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#d2667f"), rgb("#df8799"), rgb("#edafbb"),),
    (rgb("#df8799"), rgb("#d2667f"), rgb("#ca5472"), rgb("#d9788d"), rgb("#d2667f"), rgb("#f0bbc5"),),
    (rgb("#ca5472"), rgb("#ca5472"), rgb("#e8a3b1"), rgb("#d9788d"), rgb("#d9788d"), rgb("#f0bbc5"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#d2667f"), rgb("#d9788d"), rgb("#f3c6ce"), rgb("#f0bbc5"),),
    (rgb("#ca5472"), rgb("#d2667f"), rgb("#df8799"), rgb("#edafbb"), rgb("#f3c6ce"), rgb("#f5d0d6"),),
    (rgb("#d9788d"), rgb("#d9788d"), rgb("#df8799"), rgb("#f5d0d6"), rgb("#f5d0d6"), rgb("#f3c6ce"),),
  ),
  (
    (rgb("#c68bd4"), rgb("#cd99d9"), rgb("#e3c8ea"), rgb("#c68bd4"), rgb("#b356c4"), rgb("#b356c4"),),
    (rgb("#cd99d9"), rgb("#cd99d9"), rgb("#d3a7de"), rgb("#e8d2ee"), rgb("#d3a7de"), rgb("#c68bd4"),),
    (rgb("#d3a7de"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#b356c4"), rgb("#b356c4"), rgb("#b86ac9"),),
    (rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#cd99d9"),),
    (rgb("#e3c8ea"), rgb("#b356c4"), rgb("#b356c4"), rgb("#d8b2e3"), rgb("#cd99d9"), rgb("#c68bd4"),),
    (rgb("#debee6"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d8b2e3"), rgb("#d3a7de"),),
    (rgb("#b86ac9"), rgb("#b356c4"), rgb("#d3a7de"), rgb("#d8b2e3"), rgb("#d3a7de"), rgb("#d8b2e3"),),
  ),
),
)

// 各波段淡色（未选中单元）与波段名
#let pale = (rgb("#d8e9ee"), rgb("#d7ebd9"), rgb("#f4dce2"), rgb("#f7eff9"))
#let band-names = ("blue", "green", "red", "nir")
#let dates = ("2020-10-01", "2020-10-13", "2020-10-25")

// 竖排文字辅助（避免与 CeTZ draw.rotate 冲突）
#let vtext(s, size: 9pt) = rotate(-90deg, reflow: true, text(size: size, s))
#let rtext(s, deg, size: 9pt) = rotate(deg, reflow: true, text(size: size, s))

// 栅格单元尺寸
#let GW = 83
#let GH = 96
#let cw = GW / 6
#let ch = GH / 7

// 绘制一个 6×7 栅格：fillfn(r, c) 返回该单元填充色（none 表示跳过）
#let draw-grid(x0, y0, fillfn, gap: 0.8, gridlines: false) = {
  if gridlines {
    for r in range(0, 7) {
      for c in range(0, 6) {
        let col = fillfn(r, c)
        if col != none {
          draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch),
            fill: col, stroke: none)
        }
      }
    }
    for k in range(0, 7) {
      let x = x0 + k * cw
      draw.line(P(x, y0), P(x, y0 + GH), stroke: 0.6pt + rgb("#bfbfbf"))
    }
    for k in range(0, 8) {
      let y = y0 + k * ch
      draw.line(P(x0, y), P(x0 + GW, y), stroke: 0.6pt + rgb("#bfbfbf"))
    }
  } else {
    for r in range(0, 7) {
      for c in range(0, 6) {
        let col = fillfn(r, c)
        if col != none {
          draw.rect(P(x0 + c * cw + gap, y0 + r * ch + gap),
            P(x0 + (c + 1) * cw - gap, y0 + (r + 1) * ch - gap), fill: col, stroke: none)
        }
      }
    }
  }
}

// 粗黑框（栅格四周，向外扩 2 px）
#let frame(x0, y0, lw: 2.4pt) = {
  draw.rect(P(x0 - 2, y0 - 2), P(x0 + GW + 2, y0 + GH + 2), fill: none, stroke: lw + black)
}

// 空间过滤器掩膜：8 个单元（rd, cd 相对行/列）
#let mask-cells = ((2, 3), (2, 4), (3, 2), (3, 3), (3, 4), (4, 3), (4, 4), (4, 5))
// 掩膜外轮廓（单元边界坐标 (col, row)）
#let mask-poly = ((3, 2), (5, 2), (5, 3), (4, 3), (4, 4), (6, 4), (6, 5), (3, 5), (3, 4), (2, 4), (2, 3), (3, 3))

// 判断 (r,c) 是否在掩膜内
#let in-mask(r, c) = mask-cells.any(m => m.at(0) == r and m.at(1) == c)

// 绘制下半部一组过滤面板
//   kind: 0=时间过滤, 1=波段过滤, 2=空间过滤
//   px: 面板左缘 x（第一列栅格左上角）
#let lower-panel(px, kind) = {
  let y0s = (1033, 1163, 1294)
  for ti in range(0, 3) {
    for bi in range(0, 4) {
      let x0 = px + bi * 91
      let y0 = y0s.at(ti)
      let selected(r, c) = {
        if kind == 0 { ti == 2 } else if kind == 1 { bi == 3 } else { in-mask(r, c) }
      }
      draw-grid(x0, y0, (r, c) => {
        let d = data.at(ti).at(bi).at(r).at(c)
        // 淡色化：未选中单元用各波段淡色
        if selected(r, c) { d } else { pale.at(bi) }
      })
      if kind == 0 and ti == 2 {
        frame(x0, y0)
      } else if kind == 1 and bi == 3 {
        frame(x0, y0)
      } else if kind == 2 {
        let pts = mask-poly.map(q => P(x0 + q.at(0) * cw, y0 + q.at(1) * ch))
        draw.line(..pts, close: true, stroke: 2.6pt + black)
      }
    }
  }
  // 面板坐标轴名（bands 标题在 canvas 中统一绘制）
  draw.content(P(px - 37, 1213), vtext("time", size: 12pt))
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1465, 1399), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 上半部：12 个输入栅格
  // -------------------------------------------------------------------
  let xs = (578, 670, 761, 852)
  let ys = (82, 212, 343)
  for ti in range(0, 3) {
    for bi in range(0, 4) {
      let x0 = xs.at(bi)
      let y0 = ys.at(ti)
      draw-grid(x0, y0, (r, c) => data.at(ti).at(bi).at(r).at(c), gridlines: true)
      frame(x0, y0, lw: 2.2pt)
    }
    // 左侧日期
    draw.content(P(512, ys.at(ti) + 14), anchor: "east", text(size: 10pt, dates.at(ti)))
  }
  // 顶部波段名（竖排 -90°）
  for bi in range(0, 4) {
    draw.content(P(xs.at(bi) + 41, 47), vtext(band-names.at(bi), size: 10pt))
  }
  // 右侧 y 坐标标签（水平小字，对应底部栅格的 7 行）
  let yvals = ("7167130", "7166930", "7166730", "7166530", "7166330", "7166130", "7165930")
  for r in range(0, 7) {
    let cy = 343 + (r + 0.5) * ch
    draw.content(P(944, cy), anchor: "west", text(size: 4.2pt, yvals.at(r)))
  }
  // 下方 x 坐标标签（竖排 -90°，对应底部栅格的 6 列）
  let xvals = ("466380", "466580", "466780", "466980", "467180", "467380")
  for c in range(0, 6) {
    let cx = 852 + (c + 0.5) * cw
    draw.content(P(cx, 474), vtext(xvals.at(c), size: 4.2pt))
  }

  // -------------------------------------------------------------------
  // 2. 中部：三个粗箭头与标签
  // -------------------------------------------------------------------
  let arrows = (
    ((597, 448), (241, 970)),
    ((762, 448), (762, 970)),
    ((926, 448), (1285, 970)),
  )
  for a in arrows {
    let st = a.at(0)
    let en = a.at(1)
    draw.line(P(st.at(0), st.at(1)), P(en.at(0), en.at(1)), stroke: 2.8pt + black)
    // 手绘开放式箭头（两条翼线）
    let dx = en.at(0) - st.at(0)
    let dy = en.at(1) - st.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L
    let uy = dy / L
    for sgn in (-1, 1) {
      let wx = en.at(0) - 42 * ux + sgn * 13 * (-uy)
      let wy = en.at(1) - 42 * uy + sgn * 13 * ux
      draw.line(P(en.at(0), en.at(1)), P(wx, wy), stroke: 2.8pt + black)
    }
  }
  draw.content(P(360, 755), rtext("按时间过滤", 60deg, size: 10pt))
  draw.content(P(738, 752), vtext("按波段过滤", size: 10pt))
  draw.content(P(1150, 755), rtext("按空间过滤", -60deg, size: 10pt))
  draw.content(P(241, 997), text(size: 12pt, "bands"))
  draw.content(P(763, 997), text(size: 12pt, "bands"))
  draw.content(P(1284, 997), text(size: 12pt, "bands"))

  // -------------------------------------------------------------------
  // 3. 下半部：三组过滤结果
  // -------------------------------------------------------------------
  lower-panel(57, 0)
  lower-panel(588, 1)
  lower-panel(1103, 2)
})
