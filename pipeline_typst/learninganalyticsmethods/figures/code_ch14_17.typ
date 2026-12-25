// 原图：code/ch14_17.png（745×133px）；重排为四行等宽代码。
#set page(width: 268.2pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log_trimmed |> process_map(
  type_nodes = frequency(\"absolute\"),
  sec_nodes = frequency(\"relative\"),
  type_edges = performance(mean))")
