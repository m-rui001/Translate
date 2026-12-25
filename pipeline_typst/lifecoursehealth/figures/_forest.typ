// ============================================================
//  森林图公用绘图器（用于第 8 章图 1–4）
//  行数据为记录：
//   - 分组标题：(kind: "group", label: "...")
//   - 研究条目：(kind: "row", label: "Author, Year", rr: 1.23, lo: 0.97,
//                hi: 1.57, rrtext: "1.23 (0.97, 1.57)", fu: "15", notes: "a, h")
//  横轴为线性刻度（0.5–4.0/4.5），1.0 处画竖直参考线；
//  CI 超过右侧刻度时以箭头截断（与原图一致）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let forest-page(
  W, H, wcm,
  rows,
  wcm-title: "第一作者，年份（参考文献号）",
  header-y: 85,
  first-y: 160,
  dy: 48,
  x1: 360,
  scale: 182.5,
  ticks: (0.5, 1.0, 2.0, 3.0, 4.0),
  ytop: 95,
  ybot: 760,
  rr-c: 950,
  fu-c: 1130,
  nt-c: 1210,
  header-small: false,
) = {
  let u = wcm / W
  let K = make-kit(u)
  let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K
  let x(v) = x1 + (v - 1.0) * scale
  let maxv = ticks.at(ticks.len() - 1)

  figpage(W, H, wcm, context canvas({
    draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

    // ---------- 表头 ----------
    let hy = header-y
    if header-small {
      // 两行标题（图 3、4 的风格）
      txt(12, hy - 28, [第一作者，年份], size: 9.4pt, anchor: "west")
      txt(12, hy - 3, [（参考文献号）], size: 9.4pt, anchor: "west")
      ln((12, hy + 10), (300, hy + 10), stroke: st(c-ink, 1.0pt))
    } else {
      txt(12, hy, wcm-title, size: 10.4pt, anchor: "west")
      ln((12, hy + 10), (360, hy + 10), stroke: st(c-ink, 1.0pt))
    }
    // 相对风险（95% CI）
    txt(rr-c, hy - 24, [相对风险], size: 10.0pt)
    txt(rr-c, hy, [（95% CI）], size: 10.0pt)
    ln((rr-c - 88, hy + 10), (rr-c + 88, hy + 10), stroke: st(c-ink, 1.0pt))
    // 随访年数
    let fu-y = if header-small { hy - 40 } else { hy - 52 }
    txt(fu-c, fu-y, [平均或], size: 8.8pt)
    txt(fu-c, fu-y + 20, [中位], size: 8.8pt)
    txt(fu-c, fu-y + 40, [随访年数], size: 8.8pt)
    ln((fu-c - 48, hy + 10), (fu-c + 48, hy + 10), stroke: st(c-ink, 1.0pt))
    // 图注笔记
    txt(nt-c, hy - 24, [图注], size: 8.8pt)
    txt(nt-c, hy, [笔记], size: 8.8pt)
    ln((nt-c - 24, hy + 10), (nt-c + 24, hy + 10), stroke: st(c-ink, 1.0pt))

    // ---------- 坐标轴（1.0 竖线与底部横轴）----------
    ln((x1, ytop), (x1, ybot), stroke: st(c-ink, 1.3pt))
    ln((x(ticks.first()), ybot), (x(maxv), ybot), stroke: st(c-ink, 1.3pt))
    for v in ticks {
      ln((x(v), ybot - 7), (x(v), ybot + 7), stroke: st(c-ink, 1.2pt))
      txt(x(v), ybot + 24, if v == 0.5 { "0.5" } else if v == 1.0 { "1.0" } else { str(v) }, size: 9.4pt)
    }
    txt((x(ticks.first()) + x(maxv)) / 2, ybot + 50, [相对风险], size: 10.0pt)

    // ---------- 数据行 ----------
    for (i, r) in rows.enumerate() {
      let yy = first-y + i * dy
      if r.at("kind") == "group" {
        txt(18, yy, r.at("label"), size: 9.6pt, anchor: "west")
      } else {
        // 研究名
        txt(38, yy, r.at("label"), size: 9.2pt, anchor: "west")
        // 置信区间横线
        let xa = x(r.at("lo"))
        let hi = r.at("hi")
        let clipped = hi > maxv
        let xb = if clipped { x(maxv) + 12 } else { x(hi) }
        if clipped {
          arr((xa, yy), (xb, yy), ink: c-ink, t: 2.0pt, scale: 0.62)
        } else {
          ln((xa, yy), (xb, yy), stroke: st(c-ink, 2.0pt))
        }
        // 点估计（实心菱形）
        let xr = x(r.at("rr"))
        pl(((xr, yy - 6.5), (xr + 8.5, yy), (xr, yy + 6.5), (xr - 8.5, yy)),
           fill: c-ink, stroke: none, close: true)
        // 右侧三列
        txt(rr-c, yy, r.at("rrtext"), size: 9.0pt)
        txt(fu-c, yy, r.at("fu"), size: 9.0pt)
        txt(nt-c, yy, r.at("notes"), size: 9.0pt)
      }
    }
  }, length: 1cm))
}
