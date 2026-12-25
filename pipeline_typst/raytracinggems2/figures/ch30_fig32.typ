// ============================================================
// 图 30-32：分层网格/四叉树结构（849×448 像素）
// 3×3 绿色圆点大格，中心格嵌套更细网格；右侧图例 Level 0..3。
// ============================================================
#set page(width: 849pt, height: 448pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(40, 180, 90)
#let lgreen = rgb(210, 240, 200)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 448), fill: white, stroke: none)

  // 3×3 大网格
  let x0 = 80; let y0 = 34; let cs = 126
  for r in range(3) {
    for c in range(3) {
      let x = x0 + c * cs; let y = y0 + r * cs
      draw.rect(P(x, y), P(x + cs, y + cs), fill: white, stroke: 1.3pt + black)
      // 中心格外围为 3×3 细分
      if r == 1 and c == 1 {
        for rr in range(3) {
          for cc in range(3) {
            let sx = x + 14 + cc * 32; let sy = y + 14 + rr * 32
            draw.rect(P(sx, sy), P(sx + 32, sy + 32), fill: lgreen.transparentize(30%), stroke: 1pt + black)
            // 中心组再细分
            if rr == 1 and cc == 1 {
              for r3 in range(3) {
                for c3 in range(3) {
                  let tx = sx + 4 + c3 * 8; let ty = sy + 4 + r3 * 8
                  draw.rect(P(tx, ty), P(tx + 8, ty + 8), fill: rgb(180, 225, 180), stroke: 0.8pt + black)
                }
              }
            } else {
              draw.circle(P(sx + 16, sy + 16), radius: 4, fill: green, stroke: none)
            }
          }
        }
      } else {
        draw.circle(P(x + cs / 2, y + cs / 2), radius: 30, fill: green, stroke: none)
      }
    }
  }

  // 图例
  let lx = 530; let ly = 80
  for k in range(4) {
    let yy = ly + k * 34
    let col = if k == 0 { rgb(180, 180, 180) } else if k == 1 { rgb(210, 230, 200) } else if k == 2 { lgreen } else { white }
    draw.rect(P(lx, yy), P(lx + 34, yy + 22), fill: col, stroke: 1.2pt + black)
    draw.content(P(lx + 44, yy + 11), anchor: "west", text(size: 13pt)[Level #k])
  }

  draw.line(P(14, 430), P(836, 430), stroke: 4pt + rgb(0, 71, 49))
})
