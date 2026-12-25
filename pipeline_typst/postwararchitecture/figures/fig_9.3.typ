// ============================================================
// 图 9.3 科莱塔迪卡斯特尔比亚科城市更新：立面与剖面（印度墨水描图纸，1994）
// 原图：postwararchitecture/figures/fig_9.3.png（462×732）
// 说明：原图为 7 行 × 2 列共 14 幅山坡小镇剖面的演化草图。
//       按原图版式重绘：米色描图纸底、棕色墨线、由简到繁的 14 幅山坡聚落剖面、
//       右下角红色印章与签名（建筑形体为程序化示意近似）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10.0
#let H = W * 732 / 462
#let u = W / 462
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  import draw: *
  // 满幅描图纸底色（左侧略暗）
  draw.rect(P(0, 0), P(462, 732), fill: rgb("#f0ecc6"), stroke: none)
  draw.rect(P(0, 0), P(18, 732), fill: rgb("#ddd8b4"), stroke: none)

  let ink = rgb("#3a3226")
  // 红线（贯穿每行的小镇剖面基线）
  let base-ink = rgb("#b89a72")

  // 单幅剖面：x0,y0 为面板左上角，row 为演化阶段（0..6），col 为左右列
  let panel(x0, y0, row, col) = {
    let w = 162
    let h = 88
    // 基线（贯穿面板，略作水平线）
    draw.line(P(x0 - 8, y0 + 76), P(x0 + w, y0 + 76), stroke: 0.8pt + base-ink)
    // 山脊轮廓（阶梯折线，左低—中高—右低）
    let steps = 10 + row
    let pts = ()
    for k in range(steps + 1) {
      let t = k / steps
      // 山形：中央拱起，两侧低
      let yv = 74 - 44 * calc.sin(t * calc.pi) + 2.0 * calc.sin((k + row * 3 + col * 5) * 1.7)
      let xv = x0 + t * w * 0.92
      pts.push(P(xv, y0 + yv))
    }
    // 阶梯化：用折线连接各点并竖向落地
    draw.line(..pts, stroke: 0.9pt + ink)
    // 左右两端的踏步式地基
    draw.line(P(x0 + 6, y0 + 76), P(x0 + 6, y0 + 62), P(x0 + 16, y0 + 62), P(x0 + 16, y0 + 54), P(x0 + 26, y0 + 54), stroke: 0.8pt + ink)
    draw.line(P(x0 + w * 0.90, y0 + 76), P(x0 + w * 0.90, y0 + 58), P(x0 + w * 0.98, y0 + 58), P(x0 + w * 0.98, y0 + 86), stroke: 0.8pt + ink)

    // 房屋数量随演化阶段增加
    let nh = 4 + row * 2
    for k in range(nh) {
      let t = (k + 0.6) / (nh + 0.2)
      // 取山脊高度作为屋顶基底
      let gy = 74 - 44 * calc.sin(t * calc.pi)
      let hx = x0 + 18 + t * (w * 0.78)
      let hw = 14 + 3 * calc.sin((k * 2.3 + row + col) * 1.0)
      let hh = 9 + 6 * calc.sin((k * 1.7 + row * 2) * 1.0) + row * 1.6
      let hy = y0 + gy - hh * 1.1
      // 墙体与屋顶
      draw.rect(P(hx, hy), P(hx + hw, y0 + gy + 2), fill: if (k + row + col) / 2 == 0 { rgb("#f0ecc6") } else { rgb("#ece7c0") }, stroke: 0.7pt + ink)
      draw.line(P(hx - 2, hy), P(hx + hw / 2, hy - hh * 0.45), P(hx + hw + 2, hy), stroke: 0.8pt + ink)
      // 拱窗/方窗（细节随行数增加）
      if row >= 1 {
        let nw = 1 + calc.rem(k + row, 2)
        for j in range(nw) {
          let wx = hx + hw * (0.22 + j * (0.5 / calc.max(nw, 1)))
          let wy = hy + hh * 0.30
          let ww = calc.min(4.2, hw * 0.26)
          if row >= 3 {
            // 拱形窗
            draw.line(P(wx, wy + 5), P(wx, wy + 1.8), P(wx + ww / 2, wy), P(wx + ww, wy + 1.8), P(wx + ww, wy + 5), stroke: 0.55pt + ink)
          } else {
            draw.rect(P(wx, wy), P(wx + ww, wy + 4.5), fill: none, stroke: 0.55pt + ink)
          }
        }
      }
      // 后排体块（从第 3 行起增加，表现密集街区）
      if row >= 2 and calc.even(k) {
        let bx = hx + hw * 0.25
        let by = hy - 7
        draw.rect(P(bx, by), P(bx + hw * 0.9, hy + 1), fill: rgb("#f0ecc6"), stroke: 0.55pt + ink)
        draw.line(P(bx - 1, by + 0.5), P(bx + hw * 0.45, by - 5), P(bx + hw * 0.9 + 1, by + 0.5), stroke: 0.6pt + ink)
        if row >= 4 {
          draw.rect(P(bx + 2, by + 2.5), P(bx + 4.5, by + 5), fill: ink, stroke: none)
        }
      }
      // 底层拱廊（后几行）
      if row >= 4 {
        let ay = y0 + gy + 2
        for j in range(2) {
          draw.line(P(hx + 2 + j * hw * 0.42, ay + 8), P(hx + 2 + j * hw * 0.42, ay + 3), P(hx + 2 + j * hw * 0.42 + 3, ay + 1.5), P(hx + 5.5 + j * hw * 0.42, ay + 3), P(hx + 5.5 + j * hw * 0.42, ay + 8), stroke: 0.5pt + ink)
        }
      }
    }
    // 右侧小教堂/钟楼（较后阶段）
    if row >= 3 {
      let tx = x0 + w * 0.68 + col * 2
      let ty = y0 + 22
      draw.rect(P(tx, ty), P(tx + 12, ty + 26), fill: rgb("#f0ecc6"), stroke: 0.65pt + ink)
      draw.line(P(tx - 1.5, ty), P(tx + 6, ty - 8), P(tx + 13.5, ty), stroke: 0.7pt + ink)
      draw.rect(P(tx + 4, ty + 4), P(tx + 7.5, ty + 11), fill: ink, stroke: none)
      draw.line(P(tx + 5.8, ty - 13), P(tx + 5.8, ty - 8), stroke: 0.6pt + ink)
    }
    // 树木/杂线（早期草图）
    if row <= 1 {
      draw.line(P(x0 + 30, y0 + 34), P(x0 + 38, y0 + 26), P(x0 + 44, y0 + 35), stroke: 0.6pt + ink)
    }
    // 山坡上的碎石杂线（后几行）
    if row >= 5 {
      for j in range(10) {
        let dx = x0 + 24 + j * 12
        draw.line(P(dx, y0 + 68), P(dx + 5, y0 + 64 + calc.rem(j, 3) * 2), stroke: 0.4pt + ink)
      }
    }
  }

  // 排布 7 行 × 2 列
  for row in range(7) {
    let y0 = 16 + row * 100
    panel(50, y0, row, 0)
    panel(268, y0, row, 1)
  }

  // 右下角红色印章与签名
  draw.rect(P(410, 688), P(426, 704), fill: none, stroke: 0.8pt + rgb("#b84838"))
  draw.line(P(413, 692), P(423, 698), stroke: 0.6pt + rgb("#b84838"))
  draw.line(P(413, 698), P(423, 692), stroke: 0.6pt + rgb("#b84838"))
  draw.line(P(352, 690), P(390, 686), P(398, 692), stroke: 0.8pt + ink)
  draw.line(P(356, 696), P(386, 694), stroke: 0.5pt + ink)
  draw.line(P(362, 704), P(384, 702), P(392, 707), stroke: 0.5pt + ink)
})
