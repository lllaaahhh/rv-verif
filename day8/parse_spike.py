import re
import sys

# 匹配: core 0: 3 0x<pc> (0x<insn>) [x<N> 0x<val>]
LINE = re.compile(
    r"core\s+\d+:\s+\d+\s+0x([0-9a-f]+)\s+\(0x([0-9a-f]+)\)"
    r"(?:\s+x(\d+)\s+0x([0-9a-f]+))?"
)

BASE = 0x80000000   # 我们程序的起始地址

def parse(path):
    records = []
    with open(path) as f:
        for line in f:
            m = LINE.search(line)
            if not m:
                continue
            pc = int(m.group(1), 16)
            if pc < BASE:          # 过滤 Spike 自带的引导代码
                continue
            insn = int(m.group(2), 16)
            rd = int(m.group(3)) if m.group(3) else 0
            val = int(m.group(4), 16) if m.group(4) else 0
            records.append((pc - BASE, insn, rd, val))
    return records

if __name__ == "__main__":
    for pc, insn, rd, val in parse(sys.argv[1]):
        print(f"pc={pc:08x} insn={insn:08x} rd=x{rd} val={val:08x}")
