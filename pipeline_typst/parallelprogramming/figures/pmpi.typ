// =====================================================================
// 图 15.1  MPI 与 PMPI 例程的调用层次
// 原图：pipeline_typst/parallelprogramming/figures/pmpi.png（1939×855 px）
// 用户程序调用 MPI_Send，MPI 库内部再调用 PMPI_Send；
// PMPI_Send 在性能剖析库中被替换，从而在调用前后插入计时/记录。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1939
#let H = 855 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 代码框
#let codebox(x0, y0, x1, y1, lines) = {
  rc(P(x0, y0), P(x1, y1), fill: rgb("#fdfdfd"), stroke: 1.4pt + ink)
  for (i, s) in lines.enumerate() {
    tx(P(x0 + 30, y0 + 42 + i * 42), s, size: 10.5pt, anchor: "west")
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1939, 855), fill: white, stroke: none)

  // 左列：主程序 -> MPI_Send -> PMPI_Send
  codebox(23, 12, 867, 194, ("main() {", "MPI_Send ( buffer, ct, tp, ... );", "}"))
  codebox(23, 351, 867, 533, ("int MPI_Send ( buffer, ct, tp, ... ) {", "PMPI_Send( buffer, ct, tp, ... );", "}"))
  codebox(23, 698, 867, 834, ("int PMPI_Send ( ... ) { }",))

  // 右侧：剖析库替换 PMPI_Send
  codebox(1115, 291, 1929, 591, ("int PMPI_Send ( ... ) {", "  start_timer();", "  MPI_Send ( ... );", "  stop_timer();", "}"))

  // 调用箭头
  ln(P(446, 196), P(446, 349), thick: 1.4pt, arrow: true, scale: 0.7)
  tx(P(520, 270), "调用", size: 10pt, anchor: "west")
  ln(P(446, 535), P(446, 696), thick: 1.4pt, arrow: true, scale: 0.7)
  tx(P(520, 620), "调用", size: 10pt, anchor: "west")
  ln(P(869, 440), P(1113, 440), thick: 1.4pt, arrow: true, scale: 0.7)
  tx(P(985, 415), "替换", size: 10pt)
  tx(P(990, 470), "为", size: 10pt)
})
