// ============================================================
//  ch4_fig4_3 —— 图 4.3 不同缺血程度下 A52 导联电位随时间变化
//  原图 1613×565 px。两个子图（左/右），y 轴 −0.01–0.01 mV，x 轴
//  0–2.5 s；三条曲线：Healthy（绿）、Moderately Ischemic（蓝）、
//  Severely Ischemic（橙）；图例置于顶部中央。
//  波形为定性重绘（与原始仿真数据的逐点形状略有差异）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 1613
#let H = 565
#let u = 15.5cm / W
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

#let green = rgb("#2e9a3a")
#let blue = rgb("#2a5ac8")
#let orange = rgb("#e68a1e")

#let gauss(t, tc, w) = calc.exp(-((t - tc) / w) * ((t - tc) / w))

// 单个导联波形：amp 为幅度缩放，base 为基线偏移
#let wave(t, amp, base, qrs_w: 0.010) = {
  let y = base
  for k in range(4) {
    let tc = 0.33 + k * 0.60
    y += amp * (0.0008 * gauss(t, tc - 0.12, 0.032) - 0.0058 * gauss(t, tc, qrs_w) + 0.0014 * gauss(t, tc + 0.20, 0.07))
  }
  y
}

#context canvas({
  p-rect(u, 0, 0, W, H, fill: white)

  let boxes = ((183, 872), (901, 1589))
  let (y0, y1) = (34, 362)

  for (pi, (x0, x1)) in boxes.enumerate() {
    draw.rect(p-pt(x0, y0, u), p-pt(x1, y1, u), fill: white, stroke: 1.0pt + rgb("#222222"))
    let X(t) = x0 + t / 2.55 * (x1 - x0)
    let Y(v) = (y0 + y1) / 2 - v / 0.021 * (y1 - y0)

    // 三条曲线（左图：健康/中度；右图：健康/重度；为清晰均画出三条）
    let curves = if pi == 0 {
      ((green, 1.0, 0.0), (blue, 0.55, 0.0), (orange, 0.2, 0.0))
    } else {
      ((green, 1.0, 0.0), (blue, 0.45, 0.0), (orange, 0.12, 0.0))
    }
    for (ci, (col, amp, base)) in curves.enumerate() {
      let pts = ()
      for i in range(241) {
        let t = 2.55 * i / 240
        pts.push((X(t), Y(wave(t, amp, base))))
      }
      p-line(u, pts, color: col, thickness: 1.3pt)
    }

    // y 刻度（仅左图标数值，右图共享 y 轴）
    if pi == 0 {
      p-yticks(u, (Y(0.01), Y(0.0), Y(-0.01)), ("0.010", "0.000", "−0.010"), x0, fs: 6.4pt, len: 4, lw: 0.9pt, label-dx: 4)
    } else {
      p-yticks(u, (Y(0.01), Y(0.0), Y(-0.01)), ("", "", ""), x0, fs: 7.0pt, len: 4, lw: 0.9pt)
    }
    // x 刻度
    p-xticks(u, (X(0), X(1), X(2)), ("0", "1", "2"), y1, fs: 7.2pt, len: 4, lw: 0.9pt, label-dy: 6)
    // 轴标题
    p-text(u, (x0 + x1) / 2, y1 + 46, [时间 (s)], size: 10pt)
    if pi == 0 {
      p-text(u, x0 - 82, (y0 + y1) / 2, [A52 (mV)], size: 9.6pt, angle: -90deg)
    }
  }

  // ---------------- 右图下方图例（单行横排） ----------------
  let lx = 900
  let ly = 486
  p-line(u, ((lx, ly), (lx + 27, ly)), color: green, thickness: 1.6pt)
  p-text(u, lx + 34, ly, [健康], size: 6.0pt, anchor: "west")
  p-line(u, ((lx + 220, ly), (lx + 247, ly)), color: blue, thickness: 1.6pt)
  p-text(u, lx + 254, ly, [中度缺血], size: 6.0pt, anchor: "west")
  p-line(u, ((lx + 470, ly), (lx + 497, ly)), color: orange, thickness: 1.6pt)
  p-text(u, lx + 504, ly, [重度缺血], size: 6.0pt, anchor: "west")
})
