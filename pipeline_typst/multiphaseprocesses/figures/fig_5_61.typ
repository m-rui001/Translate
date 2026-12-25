// =====================================================================
// 图 5.61 —— TLC 薄层色谱板照片（展示 DMF / Precursor / Ligand 的展开斑点）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_61.png（488×200 px）
//
// 内容：中央为一块灰度 TLC 板(左下角被裁切)，板上有三条水平分界线（对应不同
// 展开/点样区段），白色/灰色硅胶背景上分布黑色样品斑点，并在斑点旁竖排标注
// Rf 值 0.90、0.63、0.48；板左右两侧各有斜排文字标注 Ligand、Precursor、DMF。
// 全部用矢量形状 + 模糊叠圆模拟斑点，不使用原图位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 488
#let H = 200
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.22pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 柔边黑斑：叠层椭圆模拟照片中的扩散边缘（rx/ry 为外缘半轴；x 超过 clp 处裁切）
#let spot(cx, cy, rx, ry, clp: 999) = {
  let cols = (rgb("#C6C6C6"), rgb("#A8A8A8"), rgb("#888888"), rgb("#686868"), rgb("#484848"), rgb("#2A2A2A"), rgb("#141414"), rgb("#080808"))
  for (i, col) in cols.enumerate() {
    let f = calc.max(0.02, 1 - i * 0.12)
    let pts = ()
    for k in range(96) {
      let th = k * 360deg / 96
      let x = calc.min(clp, cx + rx * f * calc.cos(th))
      pts.push(P(x, cy + ry * f * calc.sin(th)))
    }
    draw.line(..pts, close: true, fill: col, stroke: none)
  }
  let pts = ()
  for k in range(96) {
    let th = k * 360deg / 96
    let x = calc.min(clp, cx + rx * 0.55 * calc.cos(th))
    pts.push(P(x, cy + ry * 0.55 * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: rgb("#080808"), stroke: none)
}

// 合并斑带：底层灰色柔边 + 深色合并带 + 不规则深核
#let band(x0, x1, cy, ry, cores) = {
  let ell(w0, w1, r, col) = {
    let pts = ()
    for k in range(96) {
      let th = k * 360deg / 96
      pts.push(P((w0 + w1) / 2 + (w1 - w0) / 2 * calc.cos(th), cy + r * calc.sin(th)))
    }
    draw.line(..pts, close: true, fill: col, stroke: none)
  }
  ell(x0, x1, ry, rgb("#B4B4B4"))
  ell(x0 + 2, x1 - 2, ry * 0.82, rgb("#7C7C7C"))
  ell(x0 + 4, x1 - 4, ry * 0.66, rgb("#3C3C3C"))
  for (cx, rx, dy) in cores {
    let pts = ()
    for k in range(96) {
      let th = k * 360deg / 96
      pts.push(P(cx + rx * calc.cos(th), cy + dy + ry * 0.55 * calc.sin(th)))
    }
    draw.line(..pts, close: true, fill: rgb("#0E0E0E"), stroke: none)
  }
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- TLC 板背景(浅灰硅胶层) ----------------
  draw.rect(P(177, 9), P(356, 200), fill: rgb("#C9C9C9"), stroke: none)
  // 板左侧窄白边与深色左边界线
  draw.rect(P(171, 9), P(177, 200), fill: rgb("#F2F2F2"), stroke: none)
  draw.line(P(177, 9), P(177, 200), stroke: stroke(paint: rgb("#3A3A3A"), thickness: 1.4pt))
  // 上边界与右边界细线
  draw.line(P(177, 9), P(356, 9), stroke: stroke(paint: rgb("#4A4A4A"), thickness: 1.6pt))
  draw.line(P(356, 9), P(356, 200), stroke: stroke(paint: rgb("#6A6A6A"), thickness: 1.0pt))
  // ---------------- 三条水平分界线 ----------------
  for y in (63, 118, 171) {
    draw.line(P(177, y), P(356, y), stroke: stroke(paint: rgb("#2E2E2E"), thickness: 1.6pt))
  }

  // ---------------- 各泳道斑点与 Rf 标注 ----------------
  // 第一区段(顶部)：左侧斑点 + 竖排(倒置) "0.90"
  spot(200, 36, 10, 8.5)
  // 原图三个 Rf 数字均紧贴板左缘（x≈176..200），竖排
  draw.content(
    P(183, 43),
    rotate(-90deg, origin: center, reflow: true, text(size: 5.01pt, weight: "bold")[0.90]),
    anchor: "center",
  )
  // 第二区段：右侧贴边斑点(中心在板外 x≈361，仅左半可见)
  spot(354, 90, 12, 13, clp: 356)
  // 第三区段：中部一排 5 个相连斑点（合并成条带）+ 竖排 "0.63"
  band(237, 293, 145, 8, ((243, 5.5, 0), (252, 5, -0.5), (261, 6, 0.5), (271, 5.5, 0), (281, 5, -0.5), (289, 4.5, 0)))
  draw.content(
    P(183, 142),
    rotate(-90deg, origin: center, reflow: true, text(size: 5.01pt, weight: "bold")[0.63]),
    anchor: "center",
  )
  // 第四区段(底部被裁切)：一排斑点 + 竖排 "0.48"(仅部分可见)
  band(249, 338, 193, 10, ((257, 6, 0), (272, 6.5, -1), (288, 6.5, 0.5), (304, 6.5, -0.5), (320, 6, 0.5), (331, 5.5, 0)))
  draw.content(
    P(183, 198),
    rotate(-90deg, origin: center, reflow: true, text(size: 5.01pt, weight: "bold")[0.48]),
    anchor: "center",
  )

  // ---------------- 两侧斜排文字标注（原图中文字整体呈倒置 180° 旋转） ----------------
  // 左侧（中心取自原图文字包围盒：Ligand (49,72)、Precursor (62,138)、DMF (35,169)）
  // 字号 12.5pt，旋转中心取文字自身中心（原图左右两侧文字朝向相同，均为 -135°）
  draw.content(P(49, 72), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[配体]), anchor: "center")
  draw.content(P(62, 138), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[前体]), anchor: "center")
  draw.content(P(35, 169), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[DMF]), anchor: "center")
  // 右侧（中心：(421,72)、(432,138)、(407,169)）
  draw.content(P(421, 72), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[配体]), anchor: "center")
  draw.content(P(432, 138), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[前体]), anchor: "center")
  draw.content(P(407, 169), rotate(-135deg, origin: center, reflow: true, text(size: 4.47pt)[DMF]), anchor: "center")
})