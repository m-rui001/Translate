// 图 6.1：矮牵牛中基于 RNA 的基因沉默的发现
// 混合图：a、b 面板为原始照片/凝胶电泳（栅格保留），仅用 CeTZ 覆盖并重写中文标注（紫色扇区/白色扇区、紫色/白色）。
#set page(width: 13cm, height: (13 * 1148 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 1148
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#141414")

// 先铺原图（照片 + 电泳凝胶，保留）
#place(top + left, dx: 0cm, dy: 0cm, image("fig_6_1.png", width: 13cm))

// 再覆盖英文标注并写入中文（与原英文位置一致）
#context canvas({
  // 透明满幅底板：固定画布坐标范围
  draw.rect(P(0, 0), P(W, H), fill: rgb(255, 255, 255, 0), stroke: none)

  // ---- 紫色扇区（光照照片墙面颜色采样填充） ----
  let wall1 = rgb("#d0dee4")
  draw.rect(P(160, 355), P(340, 487), fill: wall1, stroke: none)
  draw.content(P(250, 388), text(size: 14pt, fill: ink, "紫色"), anchor: "center")
  draw.content(P(250, 459), text(size: 14pt, fill: ink, "扇区"), anchor: "center")

  // ---- 白色扇区（墙面） ----
  let wall2 = rgb("#b0bed2")
  draw.rect(P(535, 878), P(712, 1016), fill: wall2, stroke: none)
  draw.content(P(622, 911), text(size: 14pt, fill: ink, "白色"), anchor: "center")
  draw.content(P(622, 986), text(size: 14pt, fill: ink, "扇区"), anchor: "center")

  // ---- 凝胶上方的泳道标注：purple → 紫色、white → 白色 ----
  draw.rect(P(896, 318), P(1064, 386), fill: white, stroke: none)
  draw.content(P(979, 352), text(size: 14pt, fill: ink, "紫色"), anchor: "center")
  draw.rect(P(1116, 318), P(1268, 386), fill: white, stroke: none)
  draw.content(P(1191, 348), text(size: 14pt, fill: ink, "白色"), anchor: "center")
})
