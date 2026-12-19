# -*- coding: utf-8 -*-
"""根据 extract_tables.py 输出的 JSON 生成 Typst 表格函数。"""
import json, re, sys

SPECIAL = {'\\': '\\\\', '#': '\\#', '$': '\\$', '[': '\\[', ']': '\\]',
           '*': '\\*', '_': '\\_', '<': '\\<', '@': '\\@', '`': '\\`', '/': '\\/'}

# 表格常用词与短语的人译（按长度优先替换）
PHRASES = {
    'Processor Core Events': '处理器核事件',
    'Transactions for Other Cores': '其他核事务',
    'Transactions for Other Cores’': '其他核事务',
    'Own Transaction': '本事务',
    'Bus Events': '总线事件',
    'Request on Bus': '总线上的请求',
    'Data on Bus': '总线上的数据',
    'Data from Owner': '来自所有者的数据',
    'Data from LLC/mem': '来自 LLC/内存的数据',
    'Data from C1': '来自 C1 的数据',
    'Data from C2': '来自 C2 的数据',
    'Data from C1 (for Y)': '来自 C1 的数据（针对 Y）',
    '(LLC/memory is owner)': '（LLC/内存是所有者）',
    '(LLC/memory is not owner)': '（LLC/内存不是所有者）',
    'States': '状态',
    'State': '状态',
    'Comments': '说明',
    'Time': '时间',
    'Cycle': '周期',
    'Replacement': '替换',
    'Load hit': '加载命中',
    'Store hit': '存储命中',
    'Store Hit': '存储命中',
    'Load or Store': '加载或存储',
    'Evict Block': '逐出块',
    'Stall Evict': '停顿替换',
    'Stall Load': '停顿加载',
    'Stall Store': '停顿存储',
    'Stall load': '停顿加载',
    'Stall store': '停顿存储',
    'Stall': '停顿',
    'Issue GetS': '发出 GetS',
    'Issue GetM': '发出 GetM',
    'Issue PutM': '发出 PutM',
    'Issue GetS/ISAD': '发出 GetS/ISAD',
    'Issue GetM/IMAD': '发出 GetM/IMAD',
    'Issue GetM/SMAD': '发出 GetM/SMAD',
    'Issue GetS/ISD': '发出 GetS/ISD',
    'Issue GetM/IMD': '发出 GetM/IMD',
    'Issue PutM/MIA': '发出 PutM/MIA',
    'load hit': '加载命中',
    'store hit': '存储命中',
    'read hit': '读命中',
    'write hit': '写命中',
    'T read T1': '线程 T1',
    'T read T2': '线程 T2',
    'T read T1 (SC)': '线程 T1（SC）',
    'T read T2 (TSO)': '线程 T2（TSO）',
    'T read T1 (CPU)': '线程 T1（CPU）',
    'T read T2 (GPU)': '线程 T2（GPU）',
    'T read T1 (GPU)': '线程 T1（GPU）',
    'T read T2 (CPU)': '线程 T2（CPU）',
    'Core C1': '核 C1',
    'Core C2': '核 C2',
    'Core C3': '核 C3',
    'Core C4': '核 C4',
    'LLC/memory': 'LLC/内存',
    'LLC/Memory': 'LLC/内存',
    'Initially all variables are 0': '初始时所有变量为 0',
    'Initially data and flag are 0': '初始时 data 与 flag 为 0',
    'Initially data1 and data2 = 0': '初始时 data1 与 data2 = 0',
    'Initially all variables are 0.': '初始时所有变量为 0。',
    'Can r2==0?': 'r2 能为 0 吗？',
    'Can r2 == 0?': 'r2 能为 0 吗？',
    'Can both r1 and r2 read 0?': 'r1 与 r2 都能读到 0 吗？',
    'Can r1 be NEW while r2 is 0?': 'r1 能为 NEW 而 r2 为 0 吗？',
    'Yes!': '是！',
    'No!': '否！',
    'L1 reads SET': 'L1 读到 SET',
    'Can L2 read initial value 0?': 'L2 能读到初值 0 吗？',
    'issues write request': '发出写请求',
    'issues read request': '发出读请求',
    'issues read': '发出读请求',
    'writes data1=NEW and completes': '写入 data1=NEW 并完成',
    'completes': '完成',
    'L1 lease for flag': 'L1 中 flag 的租约',
    'L1 lease for data2': 'L1 中 data2 的租约',
    'has expired': '已到期',
    'stalled until': '停顿直到',
    'Ack sent to SM1': '向 SM1 发送 Ack',
    'written and sent to L1 of SM2': '写入并发送到 SM2 的 L1',
    'read; gets new lease; sent to L1 of SM2': '读取；获得新租约；发送到 SM2 的 L1',
    'Issue': '发出',
    'Copy data': '复制数据',
    'into cache,': '进缓存，',
    'into cache': '进缓存',
    'Send Data': '发送数据',
    'Send data': '发送数据',
    'Hit': '命中',
    'to req and': '给请求者和',
    'to req': '给请求者',
    'to memory': '给内存',
    'to requestor': '给请求者',
    'and to': '并给',
    'memory': '内存',
    'Load': '加载',
    'Store': '存储',
    'Own Response': '本响应',
    'Response': '响应',
    'Other-GetS': 'Other-GetS',
    'Other-GetM': 'Other-GetM',
    'Other-PutM': 'Other-PutM',
    'Own-GetS': 'Own-GetS',
    'Own-GetM': 'Own-GetM',
    'Own-PutM': 'Own-PutM',
    'Send data to requestor': '向请求者发送数据',
    'Send data to Req': '向请求者发送数据',
    'Send data to req': '向请求者发送数据',
    'Send data to C1': '向 C1 发送数据',
    'Send data to C2': '向 C2 发送数据',
    'Send data to requestor and to memory': '向请求者和内存发送数据',
    'Send data to requestor and to memory/S': '向请求者和内存发送数据/S',
    'Send data to Req and Dir/S': '向请求者和目录发送数据/S',
    'Send data block in Data message to requestor': '用 Data 消息向请求者发送数据块',
    'Send data block in DataResp message to requestor': '用 DataResp 消息向请求者发送数据块',
    'Send data from LLC/mem': '从 LLC/内存发送数据',
    'Send response to C1': '向 C1 发送响应',
    'Send response to C2': '向 C2 发送响应',
    'Copy data from C1': '从 C1 复制数据',
    'Copy data from C2': '从 C2 复制数据',
    'Copy data from LLC/mem': '从 LLC/内存复制数据',
    'Copy data to cache': '把数据复制进缓存',
    'Copy data into cache': '把数据复制进缓存',
    'perform load': '执行加载',
    'perform store': '执行存储',
    'Perform store': '执行存储',
    'perform load/S': '执行加载/S',
    'perform store/M': '执行存储/M',
    'Write data to memory': '向内存写入数据',
    'Update data block in memory': '更新内存中的数据块',
    'Remove Req from Sharers, send Put-Ack to Req': '从共享者中移除 Req，向 Req 发送 Put-Ack',
    'Send Put-Ack to Req': '向 Req 发送 Put-Ack',
    'Send Put-Ack to Req': '向 Req 发送 Put-Ack',
    'No action': '无动作',
    'None': '无',
    'Invalid': '无效',
    'Exclusive': '独占',
    'exclusive': '独占',
    'Shared': '共享',
    'Modified': '已修改',
    'Owned': '拥有',
    'Request': '请求',
    'Reply': '应答',
    'Ack': '确认',
}
# 按长度降序
PHRASE_ITEMS = sorted(PHRASES.items(), key=lambda kv: -len(kv[0]))

def translate_line(line):
    line = re.sub(r'\s+', ' ', line).strip()
    if not line:
        return ''
    # 整词边界替换，避免把 GetS 等标识符改坏
    for en, zh in PHRASE_ITEMS:
        if en in line:
            line = line.replace(en, zh)
    return line

def esc(s):
    s = s.replace('\u00ad', '').replace('\ufb02 ag', 'flag').replace('\ufb02', 'fl').replace('\ufb01', 'fi').replace('\ufb00', 'ff').replace('\ufb03', 'ffi').replace('\ufb04', 'ffl')
    # 行末连字符与下一行合并
    s = re.sub(r'-\s*\n\s*', '-', s)
    lines = [translate_line(l) for l in s.splitlines()]
    if not lines:
        return ''
    out = []
    for l in lines:
        out.append(''.join(SPECIAL.get(ch, ch) for ch in l))
    return ' \\ '.join(out)

def gen_table(entry):
    grid = entry['grid']
    nrow = len(grid); ncol = len(grid[0]) if nrow else 0
    # 根据第一个非空 rowspan=1 行确定列数（防止 grid 长度不一致）
    ncol = max(len(r) for r in grid)
    lines = ['table(', f'  columns: {ncol},', '  align: center,', '  stroke: 0.4pt + luma(130),', '  inset: 2.6pt,']
    for ri in range(nrow):
        items = []
        for ci in range(len(grid[ri])):
            cell = grid[ri][ci]
            if cell is None:
                continue
            rs, cs, txt, sh = cell
            opts = []
            if rs > 1: opts.append(f'rowspan: {rs}')
            if cs > 1: opts.append(f'colspan: {cs}')
            if sh: opts.append('fill: rgb("#d8e8dc")')
            body = esc(txt)
            if body:
                items.append(f'table.cell({", ".join(opts)})[{body}]' if opts else f'[{body}]')
            else:
                items.append(f'table.cell({", ".join(opts)})[]' if opts else '[]')
        lines.append('  ' + ', '.join(items) + ',')
    lines.append(')')
    return '\n'.join(lines)

def main():
    src, outp, prefix = sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else None
    d = json.load(open(src, encoding='utf-8'))
    out = ['// 自动生成的一致性协议与示例表格（由 tools/extract_tables.py + build_tables.py 从原书提取并翻译常用术语）\n']
    for k in sorted(d, key=lambda x: tuple(map(int, x.split('.')))):
        major = int(k.split('.')[0])
        if prefix and k.split('.')[0] != prefix:
            continue
        if major < 7:
            continue
        fn = 'tbl-' + k.replace('.', 'x')
        out.append(f'#let {fn}() = {{\n{gen_table(d[k])}\n}}\n')
    open(outp, 'w', encoding='utf-8').write('\n'.join(out))
    print('wrote', outp, len(out))

if __name__ == '__main__':
    main()
