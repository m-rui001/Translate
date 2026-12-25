// 原图：code/ch14_05.png（643×133px）；重排为四行等宽代码。
#set page(width: 231.48pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")
#raw(block: true, lang: "r", "event_log <- simple_eventlog(sessioned_data,
  case_id = \"session_id\",
  activity_id = \"Action\",
  timestamp = \"timecreated\")")
