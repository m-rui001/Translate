// 全书插图（CeTZ 重绘）
// 依据 Elaine Shi《Foundations of Distributed Consensus and Blockchains》2020 草稿原图重绘，
// 采用简洁、清晰的矢量风格，并对图中的说明文字作了中文化处理。
#import "@preview/cetz:0.3.4": canvas, draw

// ---------- 通用样式与绘图辅助 ----------
#let _ink = rgb("#2b2b2b")
#let _soft = luma(90)
#let _blue = rgb("#2471a3")
#let _red = rgb("#c0392b")
#let _orange = rgb("#e67e22")
#let _green = rgb("#1e8449")
#let _teal = rgb("#1f7a6b")

// 圆形节点
#let _node(x, y, label, fill: rgb("#eaf2fa"), r: 0.19, size: 8.2pt, weight: "regular", stroke-col: luma(55)) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: (paint: stroke-col, thickness: 0.8pt))
  draw.content((x, y), text(size: size, weight: weight, fill: _ink, label), anchor: "center")
}

// 圆角矩形节点
#let _rbox(x, y, label, w: 0.72, h: 0.38, fill: rgb("#f4f8fc"), stroke-col: luma(55), sw: 0.8pt, r: 0.07, size: 8.5pt, weight: "regular") = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: fill, stroke: (paint: stroke-col, thickness: sw), radius: r)
  draw.content((x, y), text(size: size, weight: weight, fill: _ink, label), anchor: "center")
}

// 把线段两端分别向内收缩 ra/rb（让箭头停在节点边界上）
#let _trim(a, b, ra: 0.19, rb: 0.19) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  ((a.at(0) + ux * ra, a.at(1) + uy * ra), (b.at(0) - ux * rb, b.at(1) - uy * rb))
}

// 有向箭头（可选虚线、颜色、粗细）
#let _arrow(a, b, color: _ink, dash: none, thick: 0.8pt, ra: 0.19, rb: 0.19, mark: true) = {
  let (p, q) = _trim(a, b, ra: ra, rb: rb)
  let st = if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: "dashed") }
  let mk = if mark { (end: "stealth", scale: 0.55) } else { none }
  draw.line(p, q, stroke: st, mark: mk)
}

// 直线（无箭头）
#let _wire(a, b, color: _ink, dash: none, thick: 0.8pt) = {
  let st = if dash == none { (paint: color, thickness: thick) } else { (paint: color, thickness: thick, dash: "dashed") }
  draw.line(a, b, stroke: st)
}

// 带白底的文字标注
#let _lbl(x, y, body, color: _ink, size: 8pt, weight: "regular") = {
  draw.content((x, y), box(fill: white, inset: 0.6pt, outset: 0.4pt, text(size: size, fill: color, weight: weight, body)), anchor: "center")
}

// =====================================================================
// 图 4.1（第 4 章）：Far、Mor 与 Les 之间的两轮通信示例
// =====================================================================
#let fig-far-mor-les() = canvas(length: 1.55cm, {
  draw.set-style(stroke: 0.8pt + _ink)
  let panel(ox, title) = {
    // 三个节点：F 在上方，M、L 在下方左右两侧
    _node(ox, 0.75, [F], fill: rgb("#eaf2fa"))
    _node(ox - 0.62, -0.25, [M], fill: rgb("#eaf2fa"))
    _node(ox + 0.62, -0.25, [L], fill: rgb("#eaf2fa"))
    _lbl(ox + 0.18, 0.96, [诚实], color: _blue, size: 7pt)
    _lbl(ox, -1.0, title, color: _soft, size: 8pt)
  }
  // 第一轮：F 向 M、L 均发送 “M”
  panel(-1.35, [第一轮])
  _arrow((-1.35, 0.75), (-1.35 - 0.62, -0.25))
  _arrow((-1.35, 0.75), (-1.35 + 0.62, -0.25))
  _lbl(-1.35 - 0.38, 0.35, [“M”], color: _red, size: 8pt)
  _lbl(-1.35 + 0.38, 0.35, [“M”], color: _red, size: 8pt)
  // 第二轮：M 对 L 谎称 “听说 L”，L 诚实向 M 转述 “听说 M”
  panel(1.35, [第二轮])
  _arrow((1.35 - 0.62, -0.25), (1.35 + 0.62, -0.25), color: _red)
  _arrow((1.35 + 0.62, -0.25), (1.35 - 0.62, -0.25), color: _blue)
  _lbl(1.35, -0.02, [“听说 L”], color: _red, size: 7.2pt)
  _lbl(1.35, -0.52, [“听说 M”], color: _blue, size: 7.2pt)
  // 图下部的中文注解
  _lbl(0, -1.38, [M 偏离协议以避免自己当选；L 无法分辨是 F 腐化还是 M 说谎], color: _soft, size: 7.5pt)
})

// =====================================================================
// 图 4.2（第 4 章）：六节点“六边形”假想实验
// =====================================================================
#let fig-hexagon() = canvas(length: 2.1cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  let rr = 1.05
  let pt(deg) = (rr * calc.cos(deg * 1deg), rr * calc.sin(deg * 1deg))
  let L = pt(180)
  let M = pt(120)
  let F = pt(60)
  let Lp = pt(0)
  let Mp = pt(-60)
  let Fp = pt(-120)
  // 六边形两两信道
  for (a, b) in ((L, M), (M, F), (F, Lp), (Lp, Mp), (Mp, Fp), (Fp, L)) {
    _wire(a, b, color: luma(70))
  }
  // 两个诚实发送者以蓝色高亮，其余四人灰色
  _node(L.at(0), L.at(1), [L], fill: rgb("#f0f0f0"))
  _node(M.at(0), M.at(1), [M], fill: rgb("#f0f0f0"))
  _node(F.at(0), F.at(1), [F], fill: rgb("#d6eaf8"))
  _node(Lp.at(0), Lp.at(1), [L′], fill: rgb("#f0f0f0"))
  _node(Mp.at(0), Mp.at(1), [M′], fill: rgb("#f0f0f0"))
  _node(Fp.at(0), Fp.at(1), [F′], fill: rgb("#d6eaf8"))
  // 输入比特标注
  _lbl(F.at(0) + 0.34, F.at(1) + 0.22, [输入 0], color: _red, size: 8pt, weight: "bold")
  _lbl(Fp.at(0) - 0.34, Fp.at(1) - 0.22, [输入 1], color: _red, size: 8pt, weight: "bold")
  _lbl(0, 0, [每个节点仅连接两个邻居，可解释为三种三节点执行], color: _soft, size: 7.2pt)
})

// =====================================================================
// 图 7.1（第 7 章）：Streamlet 最终确定规则示例
// =====================================================================
#let fig-streamlet-example() = canvas(length: 1.8cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  // 绘制单个区块（带中文小标题“纪元”）
  let blk(x, y, e, col: luma(55), fill: white) = {
    draw.rect((x - 0.30, y - 0.22), (x + 0.30, y + 0.22), fill: fill, stroke: (paint: col, thickness: 0.85pt), radius: 0.05)
    draw.content((x, y + 0.05), text(size: 6.5pt, fill: luma(120))[纪元], anchor: "center")
    draw.content((x, y - 0.08), text(size: 10pt, weight: "bold", fill: _ink)[#e], anchor: "center")
  }
  // 创世块 ⟂
  draw.content((0, 0.35), text(size: 13pt)[$perp$], anchor: "center")
  // 上方主链：2 - 5 - 6 - 7
  blk(0.82, 0.35, [2])
  blk(1.64, 0.35, [5])
  blk(2.46, 0.35, [6])
  blk(3.28, 0.35, [7])
  // 下方分叉：1 - 3 - X
  blk(0.82, -0.55, [1])
  blk(1.64, -0.55, [3])
  blk(2.46, -0.55, [X], col: _red)
  // 红叉标记冲突区块 X
  _wire((2.34, -0.67), (2.58, -0.43), color: _red, thick: 1.4pt)
  _wire((2.34, -0.43), (2.58, -0.67), color: _red, thick: 1.4pt)
  // 链连接线（父节点在左）
  for (a, b) in ((0.05, 0.52), (1.12, 1.34), (1.94, 2.16), (2.76, 2.98)) {
    _wire((a, 0.35), (b, 0.35), color: luma(90), thick: 1.1pt)
  }
  for (a, b) in ((0.05, 0.52), (1.12, 1.34), (1.94, 2.16)) {
    _wire((a, -0.55), (b, -0.55), color: luma(90), thick: 1.1pt)
  }
  // 分叉线：从创世块到 1
  _wire((0.02, 0.24), (0.02, -0.55), color: luma(90), thick: 1.1pt)
  _wire((0.02, -0.55), (0.52, -0.55), color: luma(90), thick: 1.1pt)
  // 用红色圆角框标出连续的 5、6、7
  draw.rect((1.36, 0.08), (3.58, 0.62), fill: none, stroke: (paint: _red, thickness: 1.0pt, dash: "dashed"), radius: 0.08)
  _lbl(2.46, 0.94, [连续纪元 5, 6, 7 $=>$ 最终确定至 6（前缀 $perp$-2-5-6）], color: _red, size: 7.5pt)
  _lbl(3.85, 0.35, [主链], color: _teal, size: 8pt, weight: "bold")
  _lbl(3.08, -0.55, [冲突分叉], color: _red, size: 7.5pt)
})

// =====================================================================
// 图 8.1（第 8 章）：部分同步不可能性证明中的执行配置
// =====================================================================
#let fig-partial-sync-impossibility() = canvas(length: 2.0cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  // 腐化节点 P 的大圆角框，内部“脑中模拟” P0、P1
  draw.rect((-0.95, 0.72), (0.95, 1.62), fill: rgb("#fdecea"), stroke: (paint: _red, thickness: 0.9pt), radius: 0.12)
  draw.circle((-0.48, 1.16), radius: 0.26, fill: white, stroke: (paint: _red, thickness: 0.8pt, dash: "dashed"))
  draw.circle((0.48, 1.16), radius: 0.26, fill: white, stroke: (paint: _red, thickness: 0.8pt, dash: "dashed"))
  draw.content((-0.48, 1.16), text(size: 8pt, fill: _ink)[$P_0$], anchor: "center")
  draw.content((0.48, 1.16), text(size: 8pt, fill: _ink)[$P_1$], anchor: "center")
  _lbl(0, 1.82, [腐化节点 $P$（在脑中模拟 $P_0, P_1$）], color: _red, size: 8pt)
  // 诚实节点 Q0、Q1
  _node(-0.95, -0.25, [$Q_0$], fill: rgb("#d6eaf8"), r: 0.24, size: 8.5pt)
  _node(0.95, -0.25, [$Q_1$], fill: rgb("#fdebd0"), r: 0.24, size: 8.5pt)
  _lbl(-1.38, 0.12, [输入 0], color: _blue, size: 7.5pt, weight: "bold")
  _lbl(1.38, 0.12, [输入 1], color: _orange, size: 7.5pt, weight: "bold")
  // 快速信道（蓝色、橙色阴影带）
  draw.rect((-0.76, 0.80), (-0.18, -0.02), fill: rgb("#d6eaf8"), stroke: none, radius: 0.06)
  draw.rect((0.18, 0.80), (0.76, -0.02), fill: rgb("#fdebd0"), stroke: none, radius: 0.06)
  _arrow((-0.48, 0.88), (-0.95, -0.02), color: _blue)
  _arrow((0.48, 0.88), (0.95, -0.02), color: _orange)
  _lbl(-0.92, 0.46, [1 轮延迟], color: _blue, size: 7pt)
  _lbl(0.92, 0.46, [1 轮延迟], color: _orange, size: 7pt)
  // Q0 与 Q1 之间的长延迟
  _wire((-0.68, -0.25), (0.68, -0.25), color: luma(80), dash: "dashed", thick: 0.9pt)
  _lbl(0, -0.55, [长延迟 $> T(3, 1) + 5$], color: _soft, size: 7.8pt)
})

// =====================================================================
// 图 9.1（第 9 章）：执行序列（4 节点 2 轮协议，f = 2）
//   每个小图用左右两列（R1、R2）之间的完全二分图表示通信图；
//   橙色虚线 = 被擦除的第 2 轮消息，绿色虚线 = 被擦除的第 1 轮消息。
// =====================================================================
#let fig-round-lowerbound() = canvas(length: 1.45cm, {
  draw.set-style(stroke: 0.5pt + luma(45))
  // 单个小图：erased2 / erased1 分别为 (i,j) 列表，i,j ∈ {0,1,2,3}
  let panel(ox, oy, inputs, e1, e2) = {
    let xl = ox
    let xr = ox + 1.12
    let ys = (0, -0.36, -0.72, -1.08).map(d => oy + d)
    // R1/R2 列标题
    draw.content((xl, oy + 0.26), text(size: 6.5pt, fill: luma(90))[R1], anchor: "center")
    draw.content((xr, oy + 0.26), text(size: 6.5pt, fill: luma(90))[R2], anchor: "center")
    // 左侧输入比特
    for (k, y) in ys.enumerate() {
      if inputs.at(k) == 1 {
        draw.rect((xl - 0.34, y - 0.095), (xl - 0.10, y + 0.095), fill: rgb("#ffe066"), stroke: none, radius: 0.03)
      }
      draw.content((xl - 0.22, y), text(size: 6.8pt, fill: _ink)[#inputs.at(k)], anchor: "center")
    }
    // 全部 16 条边
    for i in range(4) {
      for j in range(4) {
        let p = (xl + 0.05, ys.at(i))
        let q = (xr - 0.05, ys.at(j))
        let in1 = e1.contains((i, j))
        let in2 = e2.contains((i, j))
        if not in1 and not in2 {
          draw.line(p, q, stroke: (paint: luma(120), thickness: 0.42pt))
        } else {
          if in2 {
            let pp = (p.at(0), p.at(1) + 0.012)
            let qq = (q.at(0), q.at(1) + 0.012)
            draw.line(pp, qq, stroke: (paint: _orange, thickness: 0.95pt, dash: "dashed"))
          }
          if in1 {
            let pp = (p.at(0), p.at(1) - 0.012)
            let qq = (q.at(0), q.at(1) - 0.012)
            draw.line(pp, qq, stroke: (paint: _green, thickness: 0.95pt, dash: "dashed"))
          }
        }
      }
    }
    // 顶点
    for y in ys {
      draw.circle((xl, y), radius: 0.042, fill: luma(35), stroke: none)
      draw.circle((xr, y), radius: 0.042, fill: luma(35), stroke: none)
    }
  }
  // 15 个执行面板
  let zero = (0, 0, 0, 0)
  let one_only = (1, 0, 0, 0)
  let all_one = (1, 1, 1, 1)
  let all_row(i) = range(4).map(j => (i, j))
  let panels = (
    // (a)-(c)
    (inputs: zero, e1: (), e2: (), cap: "(a) 执行 0"),
    (inputs: zero, e1: (), e2: ((1, 0),), cap: "(b) 执行 1"),
    (inputs: zero, e1: (), e2: ((1, 0), (1, 2)), cap: "(c) 执行 2"),
    // (d)-(f)
    (inputs: zero, e1: (), e2: all_row(1), cap: "(d) 执行 3"),
    (inputs: zero, e1: ((0, 1),), e2: all_row(1), cap: "(e) 执行 4"),
    (inputs: zero, e1: ((0, 1),), e2: (), cap: "(f) 执行 4 + (n−1)"),
    // (g)-(i)
    (inputs: zero, e1: ((0, 1),), e2: all_row(2), cap: "(g) 执行 4 + 2(n−1)"),
    (inputs: zero, e1: ((0, 1), (0, 2)), e2: all_row(2), cap: "(h) 执行 5 + 2(n−1)"),
    (inputs: zero, e1: ((0, 1), (0, 2)), e2: (), cap: "(i) 执行 5 + 3(n−1)"),
    // (j)-(l)
    (inputs: zero, e1: ((0, 1), (0, 2)), e2: all_row(3), cap: "(j) 执行 5 + 4(n−1)"),
    (inputs: zero, e1: ((0, 1), (0, 2), (0, 3)), e2: all_row(3), cap: "(k) 执行 6 + 4(n−1)"),
    (inputs: zero, e1: ((0, 1), (0, 2), (0, 3)), e2: (), cap: "(l) 执行 6 + 5(n−1)"),
    // (m)-(o)
    (inputs: zero, e1: ((0, 1), (0, 2), (0, 3)), e2: all_row(0), cap: "(m) 执行 6 + 6(n−1)"),
    (inputs: one_only, e1: ((0, 1), (0, 2), (0, 3)), e2: all_row(0), cap: "(n) 执行 7 + 6(n−1)"),
    (inputs: all_one, e1: (), e2: (), cap: "(o) 最终执行"),
  )
  let cxs = (0.0, 3.35, 6.70)
  let cys = (0.0, -2.18, -4.36, -6.54, -8.72)
  for (idx, p) in panels.enumerate() {
    let col = calc.rem(idx, 3)
    let row = calc.quo(idx, 3)
    let ox = cxs.at(col)
    let oy = cys.at(row)
    panel(ox, oy, p.inputs, p.e1, p.e2)
    draw.content((ox + 0.56, oy - 1.52), text(size: 7.2pt, fill: _ink, p.cap), anchor: "center")
    // 面板之间的箭头（仅同一行内）
    if col < 2 {
      let ax = ox + 2.18
      let ay = oy - 0.52
      if idx == 13 {
        // (n) -> (o) 用省略号表示重复过程
        draw.content((ox + 2.72, ay + 0.02), text(size: 8pt, fill: _soft)[$dots.down$], anchor: "center")
      } else {
        draw.line((ax, ay), (ax + 0.60, ay), stroke: (paint: luma(55), thickness: 0.7pt), mark: (end: "stealth", scale: 0.5))
        if idx in (4, 7, 10) {
          // 大步骤：n−1 次转移
          draw.content((ax + 0.30, ay + 0.16), text(size: 6.3pt, fill: _ink)[$n - 1$], anchor: "center")
        }
      }
    }
  }
  // 图例
  _lbl(3.3, -11.25, [橙色虚线：被擦除的第 2 轮消息；绿色虚线：被擦除的第 1 轮消息；黄色：被翻转的输入比特], color: _soft, size: 7.2pt)
})

// =====================================================================
// 图 9.2（第 9 章）：定义执行序列的递归算法（伪代码）
// =====================================================================
#let fig-round-lowerbound-algorithm() = {
  let algbox(title, body) = block(
    width: 100%,
    inset: 6pt,
    radius: 2pt,
    stroke: 0.6pt + luma(165),
    fill: luma(250),
  )[
    #text(size: 8.3pt, weight: "bold", fill: _ink)[#title]
    #v(2pt)
    #set text(size: 7.5pt, font: ("DejaVu Sans Mono", "Noto Sans SC"), fill: _ink)
    #set par(leading: 0.68em, justify: false)
    #body
  ]
  let delete_body = [
    ```text
Delete(i, r):
  若 r = f:
    对所有 j ∈ [n]: DeleteOne(i, j, f)
  否则:
    对所有 j ∈ [n]:
      - Delete(j, r + 1)
      - DeleteOne(i, j, r)
      - Restore(j, r + 1)
    Delete(i, r + 1)
```
  ]
  let restore_body = [
    ```text
Restore(i, r):
  若 r = f:
    对所有 j ∈ [n]: RestoreOne(i, j, f)
  否则:
    Restore(i, r + 1)
    对所有 j ∈ [n]:
      - Delete(j, r + 1)
      - RestoreOne(i, j, r)
      - Restore(j, r + 1)
```
  ]
  let main_body = [
    ```text
Main():
  对所有 i ∈ [m]:
    - Delete(i, 1)
    - 翻转 i 的输入比特并输出
    - Restore(i, 1)
```
  ]
  let one_body = [
    ```text
DeleteOne(i, j, r):
  删除 i →^r j 并输出

RestoreOne(i, j, r):
  恢复 i →^r j 并输出
```
  ]
  grid(
    columns: (1fr, 1fr),
    column-gutter: 7pt,
    row-gutter: 7pt,
    algbox([Delete(i, r)], delete_body),
    algbox([Restore(i, r)], restore_body),
    algbox([Main()], main_body),
    algbox([DeleteOne / RestoreOne], one_body),
  )
}

// =====================================================================
// 图 12.1（第 12 章）：不涉及共同节点的调度可交换
// =====================================================================
#let fig-flp-commutativity() = canvas(length: 2.0cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  _rbox(0, 0, [$C$], w: 0.62, h: 0.42, fill: rgb("#eaf2fa"))
  _rbox(-0.95, -1.15, [$C_1$], w: 0.62, h: 0.42, fill: rgb("#eaf2fa"))
  _rbox(0.95, -1.15, [$C_2$], w: 0.62, h: 0.42, fill: rgb("#eaf2fa"))
  _rbox(0, -2.30, [$C_3$], w: 0.62, h: 0.42, fill: rgb("#eaf2fa"))
  _arrow((0, 0), (-0.95, -1.15), color: _blue, ra: 0.30, rb: 0.30)
  _arrow((0, 0), (0.95, -1.15), color: _blue, ra: 0.30, rb: 0.30)
  _arrow((-0.95, -1.15), (0, -2.30), color: _blue, dash: "dashed", ra: 0.30, rb: 0.30)
  _arrow((0.95, -1.15), (0, -2.30), color: _blue, dash: "dashed", ra: 0.30, rb: 0.30)
  _lbl(-0.62, -0.48, [$sigma_1$], color: _blue)
  _lbl(0.62, -0.48, [$sigma_2$], color: _blue)
  _lbl(-0.68, -1.86, [$sigma_2$], color: _blue)
  _lbl(0.68, -1.86, [$sigma_1$], color: _blue)
  _lbl(0, -2.78, [交换顺序施加后到达同一配置], color: _soft, size: 7.5pt)
})

// =====================================================================
// 图 12.2（第 12 章）：引理 14 的两种情况
// =====================================================================
#let fig-flp-lemma14() = canvas(length: 1.9cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  let rr = 0.21
  let nlab(x, y, l) = _node(x, y, l, r: rr, size: 8pt)
  // ---------- (a) 情形 1 ----------
  let ax = -1.55
  nlab(ax, 1.05, [$C_0$])
  nlab(ax - 0.95, -0.05, [$D_0$])
  nlab(ax + 0.95, -0.05, [$C_1$])
  nlab(ax, -1.15, [$D_1$])
  _arrow((ax, 1.05), (ax - 0.95, -0.05), ra: rr, rb: rr)
  _arrow((ax, 1.05), (ax + 0.95, -0.05), ra: rr, rb: rr)
  _arrow((ax + 0.95, -0.05), (ax, -1.15), ra: rr, rb: rr, color: _blue)
  _arrow((ax - 0.95, -0.05), (ax, -1.15), ra: rr, rb: rr, color: _red, dash: "dashed")
  _lbl(ax - 0.62, 0.42, [$e$])
  _lbl(ax + 0.62, 0.42, [$e'$])
  _lbl(ax + 0.62, -0.66, [$e$], color: _blue)
  _lbl(ax - 0.62, -0.66, [$e'$], color: _red)
  _lbl(ax, -1.68, [(a) 情形 1：$p' != p$], color: _soft, size: 7.8pt)
  // ---------- (b) 情形 2 ----------
  let bx = 1.55
  nlab(bx, 1.15, [$C_0$])
  nlab(bx - 0.95, 0.22, [$D_0$])
  nlab(bx + 0.95, 0.22, [$C_1$])
  nlab(bx + 0.95, -0.72, [$D_1$])
  nlab(bx - 0.10, -0.42, [$A$])
  nlab(bx - 0.95, -1.35, [$E_0$])
  nlab(bx + 0.95, -1.35, [$E_1$])
  draw.circle((bx + 0.48, -0.92), radius: rr, fill: white, stroke: (paint: luma(55), thickness: 0.8pt))
  _arrow((bx, 1.15), (bx - 0.95, 0.22), ra: rr, rb: rr)
  _arrow((bx, 1.15), (bx + 0.95, 0.22), ra: rr, rb: rr)
  _arrow((bx + 0.95, 0.22), (bx + 0.95, -0.72), ra: rr, rb: rr)
  // 点线 σ
  _wire((bx, 1.15 - rr), (bx, -0.42 + rr), color: luma(70), dash: "dotted", thick: 0.8pt)
  _wire((bx - 0.95, 0.22 - rr), (bx - 0.95, -1.35 + rr), color: luma(70), dash: "dotted", thick: 0.8pt)
  _wire((bx + 0.95, -0.72 - rr), (bx + 0.95, -1.35 + rr), color: luma(70), dash: "dotted", thick: 0.8pt)
  // 虚线 e / e' / e
  _arrow((bx - 0.10, -0.42), (bx - 0.95, -1.35), color: _red, dash: "dashed", ra: rr, rb: rr)
  _arrow((bx - 0.10, -0.42), (bx + 0.48, -0.92), color: _red, dash: "dashed", ra: rr, rb: rr)
  _arrow((bx + 0.48, -0.92), (bx + 0.95, -1.35), color: _red, dash: "dashed", ra: rr, rb: rr)
  _lbl(bx - 0.62, 0.78, [$e$])
  _lbl(bx + 0.62, 0.78, [$e'$])
  _lbl(bx + 1.28, -0.25, [$e$])
  _lbl(bx + 0.22, 0.42, [$sigma$], color: _soft, size: 7.5pt)
  _lbl(bx - 1.24, -0.62, [$sigma$], color: _soft, size: 7.5pt)
  _lbl(bx + 1.24, -1.08, [$sigma$], color: _soft, size: 7.5pt)
  _lbl(bx - 0.62, -0.88, [$e$], color: _red)
  _lbl(bx + 0.28, -0.62, [$e'$], color: _red)
  _lbl(bx + 0.82, -1.10, [$e$], color: _red)
  _lbl(bx, -1.82, [(b) 情形 2：$p' = p$], color: _soft, size: 7.8pt)
  _lbl(0, -2.22, [虚线：从 $A$ 出发的调度；点线：决定性调度 $sigma$], color: _soft, size: 7.2pt)
})

// =====================================================================
// 图 14.1（第 14 章）：敌手企图通过更长的分叉撤销交易 tx
// =====================================================================
#let fig-nakamoto-attack() = canvas(length: 1.85cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  let bw = 0.58
  let bh = 0.34
  let gap = 0.14
  let step = bw + gap
  let mb(x, y, fill: rgb("#8ecfc9"), label: none, col: luma(55)) = {
    draw.rect((x - bw / 2, y - bh / 2), (x + bw / 2, y + bh / 2), fill: fill, stroke: (paint: col, thickness: 0.8pt), radius: 0.035)
    if label != none {
      draw.content((x, y), text(size: 7.5pt, weight: "bold", fill: _ink, label), anchor: "center")
    }
  }
  // 主链（7 个区块），第 3 个区块包含 tx
  for k in range(7) {
    let x = k * step
    mb(x, 0.85, label: if k == 2 { [tx] } else { none })
    if k > 0 {
      draw.line((x - step + bw / 2, 0.85), (x - bw / 2, 0.85), stroke: (paint: luma(100), thickness: 1.2pt))
    }
  }
  // 主链尾部增长方向
  draw.line((6 * step + bw / 2, 0.85), (6 * step + bw / 2 + 0.22, 0.85), stroke: (paint: luma(100), thickness: 1.2pt), mark: (end: "stealth", scale: 0.5))
  _lbl(5.9 * step, 1.22, [主链], color: _teal, size: 8pt, weight: "bold")
  // 攻击分叉（从第 2 个区块分出，比主链更长：6 个红色区块）
  let rx0 = 2 * step
  for k in range(6) {
    let x = rx0 + k * step
    mb(x, 0.0, fill: rgb("#ec8b8b"), label: none, col: _red)
    if k > 0 {
      draw.line((x - step + bw / 2, 0.0), (x - bw / 2, 0.0), stroke: (paint: _red, thickness: 1.2pt))
    }
  }
  // 分叉连接线：主链第 2 个区块底部 -> 红色链起点
  draw.line((1 * step, 0.85 - bh / 2), (rx0, 0.0 + bh / 2), stroke: (paint: luma(90), thickness: 1.0pt))
  draw.line((rx0 + 5 * step + bw / 2, 0.0), (rx0 + 5 * step + bw / 2 + 0.22, 0.0), stroke: (paint: _red, thickness: 1.2pt), mark: (end: "stealth", scale: 0.5))
  _lbl(rx0 + 2.7 * step, -0.44, [攻击链（移除 tx）], color: _red, size: 8pt)
  // K 个区块的深度标注
  let kx0 = 2 * step
  let kx1 = 6 * step
  draw.line((kx0, 1.42), (kx1, 1.42), stroke: (paint: _ink, thickness: 0.7pt))
  draw.line((kx0, 1.35), (kx0, 1.50), stroke: (paint: _ink, thickness: 0.7pt))
  draw.line((kx1, 1.35), (kx1, 1.50), stroke: (paint: _ink, thickness: 0.7pt))
  _lbl((kx0 + kx1) / 2, 1.62, [$K$ 个区块], color: _ink, size: 7.8pt)
  // tx 标注
  _lbl(2 * step, 1.20, [交易 $op("tx")$], color: _ink, size: 7.5pt)
  // 图例
  _lbl(2.6 * step, -1.05, [主链长度 7，攻击链长度 8；只有攻击链更长时敌手才能获胜], color: _soft, size: 7.2pt)
})

// =====================================================================
// 图 15.1（第 15 章）：自私挖矿攻击
// =====================================================================
#let fig-selfish-mining() = canvas(length: 2.1cm, {
  draw.set-style(stroke: 0.8pt + luma(55))
  let bw = 0.5
  let bh = 0.30
  let gap = 0.14
  let step = bw + gap
  let blk(x, y, fill: rgb("#d9d9d9"), label: none, col: luma(60)) = {
    draw.rect((x - bw / 2, y - bh / 2), (x + bw / 2, y + bh / 2), fill: fill, stroke: (paint: col, thickness: 0.8pt), radius: 0.03)
    if label != none {
      draw.content((x, y), text(size: 8pt, weight: "bold", fill: _ink, label), anchor: "center")
    }
  }
  // 小恶魔图标（自私矿工）：红色圆 + 两只角
  let devil(x, y, label) = {
    draw.circle((x, y), radius: 0.16, fill: rgb("#f5b7b1"), stroke: (paint: _red, thickness: 0.8pt))
    draw.line((x - 0.10, y + 0.12), (x - 0.16, y + 0.26), stroke: (paint: _red, thickness: 0.9pt))
    draw.line((x + 0.10, y + 0.12), (x + 0.16, y + 0.26), stroke: (paint: _red, thickness: 0.9pt))
    // 简单的眼睛与嘴
    draw.circle((x - 0.055, y + 0.025), radius: 0.018, fill: _ink, stroke: none)
    draw.circle((x + 0.055, y + 0.025), radius: 0.018, fill: _ink, stroke: none)
    draw.line((x - 0.045, y - 0.055), (x + 0.045, y - 0.055), stroke: (paint: _ink, thickness: 0.7pt))
    _lbl(x, y - 0.36, label, color: _red, size: 7.2pt)
  }
  // 诚实矿工图标：蓝色圆 + 光环
  let angel(x, y, label) = {
    draw.circle((x, y), radius: 0.15, fill: rgb("#d6eaf8"), stroke: (paint: _blue, thickness: 0.8pt))
    draw.circle((x, y + 0.22), radius: (0.12, 0.045), fill: none, stroke: (paint: _blue, thickness: 0.8pt))
    _lbl(x, y - 0.34, label, color: _blue, size: 7.2pt)
  }
  // ---------- (a) 扣留区块 B ----------
  blk(0.25, 0.85)
  blk(0.25 + step, 0.85)
  blk(0.25 + 2 * step, 1.15, fill: rgb("#f4b6c2"), label: [$B$], col: _red)
  draw.line((0.25, 0.85), (0.25 + step, 0.85), stroke: (paint: luma(100), thickness: 1.1pt))
  draw.line((0.25 + step, 0.85), (0.25 + 2 * step, 1.15), stroke: (paint: luma(90), thickness: 1.0pt))
  devil(0.25 + 2 * step + 0.72, 1.15, [扣留 $B$])
  // 被扣留的 B 小图标
  draw.rect((0.25 + 2 * step + 0.90, 1.06), (0.25 + 2 * step + 1.20, 1.26), fill: rgb("#f4b6c2"), stroke: (paint: _red, thickness: 0.8pt), radius: 0.03)
  _lbl(0.25 + 2 * step + 1.05, 1.16, [$B$], color: _red, size: 7pt)
  _lbl(1.15, -0.20, [(a) 自私矿工挖出 $B$ 并将其扣留], color: _soft, size: 8pt)
  // ---------- (b) 发布 B 并与 B' 竞赛 ----------
  let ox = 3.5
  blk(ox, 0.85)
  blk(ox + step, 0.85)
  blk(ox + 2 * step, 1.15, fill: rgb("#f4b6c2"), label: [$B$], col: _red)
  draw.line((ox, 0.85), (ox + step, 0.85), stroke: (paint: luma(100), thickness: 1.1pt))
  draw.line((ox + step, 0.85), (ox + 2 * step, 1.15), stroke: (paint: luma(90), thickness: 1.0pt))
  // 诚实矿工挖出等长区块 B'
  blk(ox + 2 * step, 0.30, fill: rgb("#aed6f1"), label: [$B'$], col: _blue)
  draw.line((ox + step, 0.85), (ox + 2 * step, 0.30), stroke: (paint: luma(90), thickness: 1.0pt))
  angel(ox + 2 * step + 0.70, 0.30, [诚实矿工])
  _lbl(ox + 1.15, 1.48, [发布 $B$，与 $B'$ 竞赛], color: _red, size: 7.4pt)
  _lbl(ox + 1.15, -0.20, [(b) 诚实矿工挖出等长区块 $B'$ 后，自私矿工立即发布 $B$], color: _soft, size: 8pt)
})
