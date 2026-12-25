// 原图：code/ch15_06.png（779×64px）；重排为两行等宽代码。
#set page(width: 280.44pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "DLT1 <- graph_from_data_frame(d=net_edges, directed =
  TRUE, vertices = net_nodes)")
