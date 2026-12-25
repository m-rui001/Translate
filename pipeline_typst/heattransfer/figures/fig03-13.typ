// =====================================================================
// 图 3.13 —— 复杂多壳程/多管程换热器的 LMTD 修正系数 F
// 原图：figures/fig03-13.png（1371×1102 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 1102
#let u = W / 1371
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1371, 1102), fill: white, stroke: none)

  // ---------- 左：说明文字与公式 ----------
  draw.content(
    P(40, 115),
    block(width: 430 * u * 1cm, {
      set text(size: fs(19))
      par(justify: true, leading: 0.8em)[
        对于所示的 2 壳程 6 管程等复杂换热器：
      ]
    }),
    anchor: "north-west",
  )

  // 公式 1
  draw.content(P(60, 320), text(size: fs(22))[$Delta T_"mean" = F ("LMTD")$], anchor: "west")
  // 公式 2
  draw.content(P(40, 400), text(size: fs(21))[$= F ((T_("hin") - T_("cout")) - (T_("hout") - T_("cin"))) / (ln((T_("hin") - T_("cout")) \/ (T_("hout") - T_("cin"))))$], anchor: "west")

  // 底部两行说明
  draw.content(
    P(60, 820),
    block(width: 540 * u * 1cm, {
      set text(size: fs(20))
      par(justify: true, leading: 0.8em)[
        换言之，将对数平均温差按所示单程逆流换热器写出：
      ]
    }),
    anchor: "north-west",
  )

  // ---------- 右上：复杂换热器方框示意 ----------
  let bx0 = 610
  let bx1 = 1010
  let by0 = 210
  let by1 = 760
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 2.2pt)
  // 内部折返通道（6 管程示意）
  let xs = 660
  let xe = 910
  // 竖直蛇形：从上到下 6 个来回
  draw.line(P(xs, 280), P(xe, 280), stroke: 1.6pt)
  draw.line(P(xe, 280), P(xe, 350), stroke: 1.6pt)
  draw.line(P(xe, 350), P(xs, 350), stroke: 1.6pt)
  draw.line(P(xs, 350), P(xs, 430), stroke: 1.6pt)
  draw.line(P(xs, 430), P(xe, 430), stroke: 1.6pt)
  draw.line(P(xe, 430), P(xe, 510), stroke: 1.6pt)
  draw.line(P(xe, 510), P(xs, 510), stroke: 1.6pt)
  draw.line(P(xs, 510), P(xs, 590), stroke: 1.6pt)
  draw.line(P(xs, 590), P(xe, 590), stroke: 1.6pt)
  draw.line(P(xe, 590), P(xe, 670), stroke: 1.6pt)
  draw.line(P(xe, 670), P(xs, 670), stroke: 1.6pt)
  // 中间虚线（壳程分隔）
  draw.line(P(bx0 + 40, 470), P(bx0 + 240, 470), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.rect(P(650, 300), P(890, 440), fill: white, stroke: none)
  draw.content(P(770, 370), text(size: fs(19))[$T_s$ 或 $T_t$ 均可为 $T_h$], anchor: "center")

  // 接管与温度标注
  // Tsin 顶部
  draw.line(P(760, 150), P(760, by0), stroke: 1.8pt)
  draw.line(P(760, 150), P(752, 170), stroke: 1.8pt)
  draw.line(P(760, 150), P(768, 170), stroke: 1.8pt)
  draw.content(P(780, 130), text(size: fs(20))[$T_("sin")$], anchor: "west")
  // Ttin 右侧
  draw.line(P(bx1, 260), P(1120, 260), stroke: 1.8pt)
  draw.line(P(1120, 260), P(1098, 250), stroke: 1.8pt)
  draw.line(P(1120, 260), P(1098, 270), stroke: 1.8pt)
  draw.content(P(1140, 260), text(size: fs(20))[$T_("tin")$], anchor: "west")
  // Ttout 右侧下
  draw.line(P(bx1, 690), P(1120, 690), stroke: 1.8pt)
  draw.line(P(1120, 690), P(1098, 680), stroke: 1.8pt)
  draw.line(P(1120, 690), P(1098, 700), stroke: 1.8pt)
  draw.content(P(1140, 690), text(size: fs(20))[$T_("tout")$], anchor: "west")
  // Tsout 底部
  draw.line(P(760, by1), P(760, 800), stroke: 1.8pt)
  draw.line(P(760, 800), P(752, 780), stroke: 1.8pt)
  draw.line(P(760, 800), P(768, 780), stroke: 1.8pt)
  draw.content(P(780, 810), text(size: fs(20))[$T_("sout")$], anchor: "west")

  // ---------- 右下：等效逆流温度图 ----------
  let gx0 = 620
  let gx1 = 1030
  let gy0 = 760
  let gy1 = 1010
  // 坐标轴（放在下方）
  draw.line(P(gx0, gy1 + 60), P(gx0, gy0 - 130), stroke: 2pt)
  draw.line(P(gx0, gy1 + 60), P(gx1 + 20, gy1 + 60), stroke: 2pt)
  draw.line(P(gx0, gy0 - 130), P(gx0 - 8, gy0 - 108), stroke: 2pt)
  draw.line(P(gx0, gy0 - 130), P(gx0 + 8, gy0 - 108), stroke: 2pt)
  draw.line(P(gx1 + 20, gy1 + 60), P(gx1 - 2, gy1 + 52), stroke: 2pt)
  draw.line(P(gx1 + 20, gy1 + 60), P(gx1 - 2, gy1 + 68), stroke: 2pt)
  draw.content(P(gx0 - 30, gy0 - 140), text(size: fs(20))[$T$], anchor: "center")
  draw.content(P((gx0 + gx1) / 2 + 30, gy1 + 105), text(size: fs(19))[长度或面积], anchor: "center")

  // 两条逆流曲线
  draw.line(..(P(gx0, gy0 - 50), P(gx0 + 150, 850), P(gx0 + 330, 930), P(gx1, 960)), curve: "catmull-rom", stroke: 2pt)
  draw.line(..(P(gx0, gy1 + 20), P(gx0 + 130, 980), P(gx0 + 280, 912), P(gx1, 895)), curve: "catmull-rom", stroke: 2pt)
  // 标注
  draw.content(P(gx0 - 15, gy0 - 50), text(size: fs(19))[$T_("hin")$], anchor: "east")
  draw.content(P(gx0 - 15, gy1 + 20), text(size: fs(19))[$T_("cin")$], anchor: "east")
  draw.content(P(gx0 + 40, 880), text(size: fs(19))[$T_("cout")$], anchor: "east")
  draw.content(P(gx1 + 15, 945), text(size: fs(19))[$T_("hout")$], anchor: "west")
  draw.content(P(gx1 + 15, 900), text(size: fs(19))[$T_("cin")$], anchor: "west")
})
