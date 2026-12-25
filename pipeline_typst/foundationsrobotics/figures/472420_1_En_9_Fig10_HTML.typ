// 图 9.10  安装在机器人上的传感器观测第 i 个特征
// 原图 709×684
#import "_kit.typ": *
#fig(709, 684, wcm: 9, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, arc) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.arc)
  let gray = rgb("#c9c9c9")
  // 全局坐标轴
  let o = (232, 540)
  arr(o, (232, 250), col: ink, t: 2.4pt, scale: 0.55)
  arr(o, (620, 540), col: ink, t: 2.4pt, scale: 0.55)
  txt(244, 248, [$Y$], size: 15pt)
  txt(630, 546, [$X$], size: 15pt)
  txt(0, 562, [$(x(k+1), y(k+1))$], size: 13pt, anchor: "west")
  // 传感器视场（灰色平行四边形轮廓）
  let fov = ((102, 392), (600, 208), (702, 600), (360, 692))
  pl(fov, stroke: st(gray, 2.4pt), close: true, fill: none)
  // 黑色朝向射线（原点 -> 视场远角）
  ln(o, (612, 214), stroke: st(ink, 2pt))
  // 传感器菱形
  let s = (468, 386)
  pl(((s.at(0), s.at(1) - 34), (s.at(0) + 34, s.at(1)), (s.at(0), s.at(1) + 34), (s.at(0) - 34, s.at(1))),
    fill: white, stroke: st(ink, 1.6pt), close: true)
  txt(512, 400, [传感器], size: 14pt, anchor: "west")
  // phi(k+1) 弧
  arc(o.at(0), o.at(1), 200, -15, 22, stroke: st(ink, 1.4pt))
  txt(246, 500, [$phi(k+1)$], size: 14pt)
  // 距离 a 的双向箭头（沿垂直于朝向方向）
  ln((300, 608), (490, 450), stroke: st(ink, 1.6pt))
  arr((300, 608), (382, 542), col: ink, t: 1.6pt, scale: 0.45, both: true)
  txt(432, 548, [$a$], size: 14pt)
  // 特征圆与红色虚线
  let feat = (518, 42)
  circle(feat.at(0), feat.at(1), 36, fill: gray, stroke: st(rgb("#555555"), 1.6pt))
  ln((s.at(0) + 8, s.at(1) - 16), (feat.at(0) - 6, feat.at(1) + 38), stroke: st(rgb("#e02020"), 1.6pt, dash: "dashed"))
  txt(434, 152, [$r_i$], size: 14pt)
  txt(feat.at(0) + 44, 44, [第 $i$ 个特征], size: 14pt, anchor: "west")
  txt(feat.at(0) + 44, 116, [$B_i (X_i, Y_i)$], size: 14pt, anchor: "west")
  // 传感器角度 theta_i
  txt(478, 322, [$theta_i$], size: 14pt)
  arc(s.at(0), s.at(1), 82, -104, -66, stroke: st(ink, 1.4pt))
})
