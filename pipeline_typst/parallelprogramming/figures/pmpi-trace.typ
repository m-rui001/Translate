// =====================================================================
// 图 15.2  一个栈回溯，显示 PMPI 调用
// 原图：pipeline_typst/parallelprogramming/figures/pmpi-trace.png（753×613 px）
// 调试器“Current Stack”窗口截图：栈帧 #6 main 到 #0 MPIDI_CH3I_SMP_Process_header。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 753
#let H = 613 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(753, 613), fill: white, stroke: none)

  // 窗口外框
  rc(P(2, 2), P(751, 611), fill: rgb("#eeeeee"), stroke: 1.4pt + rgb("#666666"))
  // 顶部标签页
  rc(P(8, 4), P(110, 36), fill: white, stroke: 1pt + rgb("#888888"))
  tx(P(59, 20), "局部变量", size: 8.5pt)
  rc(P(112, 4), P(338, 36), fill: white, stroke: 1pt + rgb("#888888"))
  tx(P(225, 20), "当前行", size: 8.5pt)
  rc(P(340, 4), P(600, 36), fill: rgb("#f4f4f4"), stroke: 1pt + rgb("#888888"))
  tx(P(470, 20), "当前调用栈", size: 8.5pt)

  // 标题条
  rc(P(8, 44), P(745, 82), fill: rgb("#dddddd"), stroke: 1pt + rgb("#888888"))
  tx(P(32, 63), "当前调用栈", size: 9pt, anchor: "west")
  tx(P(690, 63), "⠿", size: 10pt)
  tx(P(720, 63), "✕", size: 9pt)

  // 子标题
  rc(P(10, 92), P(742, 128), fill: rgb("#d0d0d0"), stroke: 1pt + rgb("#888888"))
  tx(P(36, 110), "栈参数", size: 9pt, anchor: "west")

  // 栈帧列表
  let rows = (
    ("#6 main (argc=1, argv=0x7fffffff7fa8) at /hom", true),
    ("#5 function_end (comm=1140850688, reque", false),
    ("#4 PMPI_Waitall (count=-1265515680, array_", false),
    ("#3 MPIR_Waitall_impl (count=-1265515680, a", false),
    ("#2 MPIDI_CH3I_Progress (is_blocking=-12655", false),
    ("#1 MPIDI_CH3I_SMP_read_progress (pg=0x2a", false),
    ("#0 MPIDI_CH3I_SMP_Process_header (pg=0x2", false),
  )
  for (i, (s, sel)) in rows.enumerate() {
    let y = 156 + i * 38
    rc(P(10, y - 17), P(742, y + 19), fill: if sel { rgb("#1f4fa8") } else { rgb("#f4f4f4") }, stroke: none)
    tx(P(28, y), s, size: 8.8pt, fill: if sel { white } else { ink }, anchor: "west")
  }

  // 底部滚动条
  rc(P(10, 540), P(742, 598), fill: rgb("#d9d9d9"), stroke: 1pt + rgb("#888888"))
  rc(P(10, 540), P(50, 598), fill: rgb("#c4c4c4"), stroke: 1pt + rgb("#888888"))
  tx(P(30, 569), "◀", size: 9pt)
  rc(P(52, 548), P(178, 590), fill: rgb("#f0f0f0"), stroke: 1pt + rgb("#888888"))
  rc(P(702, 540), P(742, 598), fill: rgb("#c4c4c4"), stroke: 1pt + rgb("#888888"))
  tx(P(722, 569), "▶", size: 9pt)
})
