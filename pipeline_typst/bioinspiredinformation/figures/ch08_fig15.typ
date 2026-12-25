// =====================================================================
//  图 ch08_fig15 —— 四端口忆阻网络：源单元 N_1–N_4 经 M_12、M_14、M_13、
//  M_23、M_24、M_34 六个忆阻器互连；各端口电压/电流与支路电压/电流标注
//  原图：figures/ch08_fig15.png（685×601），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 601, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 601 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let wc = rgb("#222222")
#let gboxc = rgb("#cfcfcf")

// 水平忆阻器（黑端在左/右）
#let mem-h(x0, x1, y, black-left: false) = {
  draw.rect(P(x0, y - 8), P(x1, y + 8), fill: white, stroke: st(wc, 1.8pt))
  let bw = 10
  if black-left { draw.rect(P(x0, y - 8), P(x0 + bw, y + 8), fill: wc, stroke: none) }
  else { draw.rect(P(x1 - bw, y - 8), P(x1, y + 8), fill: wc, stroke: none) }
  let a = if black-left { x0 + bw + 3 } else { x0 + 4 }
  let b = if black-left { x1 - 4 } else { x1 - bw - 3 }
  let m = (a + b) / 2
  draw.line(P(a, y - 3), P(a, y), P(m - 5, y), P(m - 5, y - 4), P(m + 2, y - 4), P(m + 2, y + 4), P(m + 8, y + 4), P(m + 8, y), P(b, y), P(b, y - 3), stroke: st(wc, 1.4pt))
}
// 竖直忆阻器
#let mem-v(x, y0, y1, black-bottom: false) = {
  draw.rect(P(x - 8, y0), P(x + 8, y1), fill: white, stroke: st(wc, 1.8pt))
  let bh = 10
  if black-bottom { draw.rect(P(x - 8, y1 - bh), P(x + 8, y1), fill: wc, stroke: none) }
  else { draw.rect(P(x - 8, y0), P(x + 8, y0 + bh), fill: wc, stroke: none) }
  let a = if black-bottom { y0 + 4 } else { y0 + bh + 4 }
  let b = if black-bottom { y1 - bh - 4 } else { y1 - 4 }
  let m = (a + b) / 2
  draw.line(P(x - 3, a), P(x, a), P(x, m - 5), P(x - 4, m - 5), P(x - 4, m + 2), P(x + 4, m + 2), P(x + 4, m + 8), P(x, m + 8), P(x, b), P(x - 3, b), stroke: st(wc, 1.4pt))
}
// 斜向忆阻器
#let mem-d(p0, p1, black-at: 1) = {
  let (x0, y0) = p0
  let (x1, y1) = p1
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let w = 8
  pl(((x0 + nx * w, y0 + ny * w), (x1 + nx * w, y1 + ny * w), (x1 - nx * w, y1 - ny * w), (x0 - nx * w, y0 - ny * w)),
    close: true, fill: white, stroke: st(wc, 1.8pt))
  let bl = 10
  let ux = dx / len
  let uy = dy / len
  let bx = if black-at == 1 { x1 } else { x0 }
  let by = if black-at == 1 { y1 } else { y0 }
  let sgn = if black-at == 1 { 1 } else { -1 }
  let c1 = (bx - sgn * ux * bl, by - sgn * uy * bl)
  pl(((bx + nx * w, by + ny * w), (bx - nx * w, by - ny * w), (c1.at(0) - nx * w, c1.at(1) - ny * w), (c1.at(0) + nx * w, c1.at(1) + ny * w)),
    close: true, fill: wc, stroke: none)
}
// 接地
#let gnd-down(x, y) = {
  ln((x, y), (x, y + 7), stroke: st(wc, 1.8pt))
  ln((x - 10, y + 7), (x + 10, y + 7), stroke: st(wc, 1.8pt))
  ln((x - 6, y + 12), (x + 6, y + 12), stroke: st(wc, 1.6pt))
  ln((x - 2, y + 16), (x + 2, y + 16), stroke: st(wc, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 601), fill: white, stroke: none)

  // ================= 四个源单元盒 =================
  rect(0, 24, 162, 190, fill: gboxc, stroke: st(wc, 2.2pt))
  txt(82, 112, [$script(N)_1$], size: 27pt, style: "italic")
  rect(526, 24, 685, 190, fill: gboxc, stroke: st(wc, 2.2pt))
  txt(606, 112, [$script(N)_2$], size: 27pt, style: "italic")
  rect(0, 418, 162, 586, fill: gboxc, stroke: st(wc, 2.2pt))
  txt(82, 508, [$script(N)_4$], size: 27pt, style: "italic")
  rect(526, 418, 685, 586, fill: gboxc, stroke: st(wc, 2.2pt))
  txt(606, 508, [$script(N)_3$], size: 27pt, style: "italic")

  // 角节点
  let n1 = (200, 168)
  let n2 = (472, 168)
  let n4 = (200, 438)
  let n3 = (472, 438)
  // 外接线
  ln((162, 173), (196, 173), stroke: st(wc, 1.8pt))
  ln((526, 173), (476, 173), stroke: st(wc, 1.8pt))
  ln((162, 443), (196, 443), stroke: st(wc, 1.8pt))
  ln((526, 443), (476, 443), stroke: st(wc, 1.8pt))
  // 顶部接地端子
  ln((200, 168), (200, 140), stroke: st(wc, 1.8pt))
  ln((200, 140), (212, 140), stroke: st(wc, 1.8pt))
  circle(212, 138, 4, fill: white, stroke: st(wc, 1.6pt))
  gnd-down(212, 8)
  ln((472, 168), (472, 140), stroke: st(wc, 1.8pt))
  ln((472, 140), (458, 140), stroke: st(wc, 1.8pt))
  circle(458, 138, 4, fill: white, stroke: st(wc, 1.6pt))
  gnd-down(458, 8)
  // 底部接地端子
  ln((200, 438), (200, 570), stroke: st(wc, 1.8pt))
  ln((200, 570), (212, 570), stroke: st(wc, 1.8pt))
  circle(212, 572, 4, fill: white, stroke: st(wc, 1.6pt))
  gnd-down(212, 590)
  ln((472, 438), (472, 570), stroke: st(wc, 1.8pt))
  ln((472, 570), (458, 570), stroke: st(wc, 1.8pt))
  circle(458, 572, 4, fill: white, stroke: st(wc, 1.6pt))
  gnd-down(458, 590)

  // 对角连线（M13、M24 底层）
  ln(n1, n3, stroke: st(wc, 1.8pt))
  ln(n2, n4, stroke: st(wc, 1.8pt))
  // 中间节点
  circle(200, 168, 4.5, fill: wc, stroke: none)
  circle(472, 168, 4.5, fill: wc, stroke: none)
  circle(200, 438, 4.5, fill: wc, stroke: none)
  circle(472, 438, 4.5, fill: wc, stroke: none)

  // 端口电压箭头
  arr((212, 156), (212, 52), col: wc, t: 1.8pt, scale: 0.4)
  txt(232, 108, [$u_1$], size: 17pt, style: "italic")
  arr((458, 52), (458, 156), col: wc, t: 1.8pt, scale: 0.4)
  txt(438, 108, [$u_2$], size: 17pt, style: "italic")
  arr((212, 450), (212, 556), col: wc, t: 1.8pt, scale: 0.4)
  txt(232, 512, [$u_4$], size: 17pt, style: "italic")
  arr((458, 556), (458, 450), col: wc, t: 1.8pt, scale: 0.4)
  txt(438, 512, [$u_3$], size: 17pt, style: "italic")
  // 端口电流箭头
  arr((168, 173), (194, 173), col: wc, t: 1.8pt, scale: 0.35)
  txt(176, 190, [$i_1$], size: 17pt, style: "italic")
  arr((520, 173), (478, 173), col: wc, t: 1.8pt, scale: 0.35)
  txt(482, 190, [$i_2$], size: 17pt, style: "italic")
  arr((168, 443), (194, 443), col: wc, t: 1.8pt, scale: 0.35)
  txt(176, 434, [$i_4$], size: 17pt, style: "italic")
  arr((520, 443), (478, 443), col: wc, t: 1.8pt, scale: 0.35)
  txt(482, 434, [$i_3$], size: 17pt, style: "italic")

  // ================= 六个忆阻器 =================
  // M12（上方水平）
  mem-h(308, 376, 172, black-left: false)
  txt(340, 202, [$M_(12)$], size: 17pt, style: "italic")
  arr((262, 142), (430, 142), col: wc, t: 1.6pt, scale: 0.35)
  txt(330, 128, [$v_(12)$], size: 17pt, style: "italic")
  arr((256, 172), (300, 172), col: wc, t: 1.6pt, scale: 0.32)
  txt(280, 194, [$j_(12)$], size: 16pt, style: "italic")
  // M14（左侧竖直）
  mem-v(200, 258, 326, black-bottom: true)
  txt(236, 292, [$M_(14)$], size: 17pt, style: "italic")
  arr((182, 196), (182, 420), col: wc, t: 1.6pt, scale: 0.35)
  txt(168, 312, [$v_(14)$], size: 17pt, style: "italic")
  arr((200, 190), (200, 248), col: wc, t: 1.6pt, scale: 0.32)
  txt(230, 232, [$j_(14)$], size: 16pt, style: "italic")
  arr((232, 336), (232, 406), col: wc, t: 1.6pt, scale: 0.32)
  txt(220, 336, [$v_(24)$], size: 16pt, style: "italic")
  // M23（右侧竖直）
  mem-v(472, 258, 326, black-bottom: true)
  txt(510, 292, [$M_(23)$], size: 17pt, style: "italic")
  arr((504, 196), (504, 430), col: wc, t: 1.6pt, scale: 0.35)
  txt(520, 312, [$v_(23)$], size: 17pt, style: "italic")
  arr((472, 190), (472, 248), col: wc, t: 1.6pt, scale: 0.32)
  txt(438, 232, [$j_(23)$], size: 16pt, style: "italic")
  arr((456, 336), (456, 406), col: wc, t: 1.6pt, scale: 0.32)
  txt(420, 338, [$v_(13)$], size: 16pt, style: "italic")
  // M24（对角线：左下→右上）
  mem-d((248, 398), (326, 330), black-at: 0)
  txt(292, 420, [$M_(24)$], size: 16pt, style: "italic")
  // M13（对角线：右上→左下，黑端在左下）
  mem-d((386, 344), (432, 424), black-at: 1)
  txt(414, 372, [$M_(13)$], size: 16pt, style: "italic")
  // 对角支路电流
  arr((232, 196), (296, 258), col: wc, t: 1.6pt, scale: 0.32)
  txt(300, 222, [$j_(13)$], size: 15pt, style: "italic")
  arr((446, 196), (372, 260), col: wc, t: 1.6pt, scale: 0.32)
  txt(388, 236, [$j_(24)$], size: 16pt, style: "italic")
  // M34（下方水平）
  mem-h(308, 376, 438, black-left: true)
  txt(340, 416, [$M_(34)$], size: 17pt, style: "italic")
  arr((296, 438), (250, 438), col: wc, t: 1.6pt, scale: 0.32)
  txt(266, 462, [$j_(34)$], size: 15pt, style: "italic")
  arr((430, 464), (250, 464), col: wc, t: 1.6pt, scale: 0.35)
  txt(332, 480, [$v_(34)$], size: 17pt, style: "italic")
})
