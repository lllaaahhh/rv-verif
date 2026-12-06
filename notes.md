# 开发日志

## Day 1
- 装好 WSL2 + iverilog + gtkwave + verilator，并把 Ubuntu 迁到 D 盘
- 写了 counter + testbench，看懂时钟、复位、溢出回绕
- 预测错的地方：cnt+2 溢出后是 0，不是 15
- HDLBits：Getting Started + Basics 全部完成
- 报错经验：assign 左边是被驱动的线（输出），右边是来源（输入）；写反会报 cannot be assigned to input

## Day 2
- 学了 Vectors：[7:0]、x[3]、x[3:0]、{a,b} 拼接，手算全对
- HDLBits 向量题完成
- 报错经验：
  - `|` 是按位或，`||` 是逻辑或，位宽不同（3 位 vs 1 位）
  - 拼接 {a, b} 必须花括号成对、项间用逗号、分号写在最后
  - 输出波形是一条平线 → 检查这个输出有没有被 assign
- 待办：半加器、全加器、mux

## Day 3
- 半加器、全加器、4 位和 8 位行波进位加法器
- 补码运算、溢出判断(cin ^ cout)、if 语句与 reg
- 把展开式写法改成 c1~c8 命名进位
- 待办:mux 题;明天学时序电路

## Day 3
- 半加器、全加器、4 位和 8 位行波进位加法器
- 补码运算、溢出判断(cin ^ cout)、if 语句与 reg
- 把展开式写法改成 c1~c8 命名进位
- 待办:mux 题;明天学时序电路

## Day 4
- 时序电路:D 触发器、同步/异步复位、移位寄存器、4 位计数器
- 理解:同步复位看敏感列表里有没有复位信号;时序逻辑里不写 else = 保持
- 常数带位宽:cnt + 4'd1(也可写 1'b1,靠自动扩展,但不推荐)
- 做完:Latches and Flip-Flops、Shift4、Four-bit binary counter

## Day 5
- 默写 DFF、计数器；装好 RISC-V GCC 工具链，能编出 RV32I 并反汇编
- 克隆 PicoRV32，跑通 testbench_ez，看懂 ifetch/read/write 输出和握手波形
- 初始化 Git 仓库，分支改为 main，清理编译产物

## Day 5 补充
- HDLBits Sequential Logic：Decade counter、Rotate、Dualedge、Slow decade counter
- 典型错误：条件用 & 而非 ||；同一信号多处驱动；使能优先级；双沿触发的搭法

## Day 6
- 自动判断 testbench：参考模型 + 逐拍比对 + 错误统计
- 理解：PASS 不等于无 bug，测得不够多 bug 就藏得住；比较用 !==
- 配置 GitHub，推送成功：github.com/lllaaahhh/rv-verif

## Day 6
- 自动判断 testbench：参考模型 + 逐拍比对 + 错误统计
- 理解：PASS 不等于无 bug，测得不够多 bug 就藏得住；比较用 !==
- 配置 GitHub，推送成功：github.com/lllaaahhh/rv-verif

## Day 7
- 手工拆解 RV32I 机器码：R(add/sub)、I(addi)、S(sw)、B(beq)
- 理解：寄存器字段是 5 位编号；S/B 型立即数被拆分存放；B 型最低位恒 0
- 小偏移测不出立即数高位拼接错误，随机测试要覆盖大偏移和负偏移

## Day 7 补充
- 用 RISCV_FORMAL 编译 PicoRV32，接 rvfi_* 信号，每条指令退休打印一行
- 自编 6 条指令程序，日志与手算一致（x3=12，beq 跳回 0）
- 约定：不写寄存器的指令 rd_addr=0、rd_wdata=0

## Day 7 补充 2
- 编译安装 Spike 1.1.1-dev（装在 ~/spike）
- 遇到的问题：浅克隆不带子模块（git submodule update 单独拉）；
  编译警告被当错误（configure 加 CXXFLAGS="-Wno-error"）

## Day 8
- Spike 跑通，读懂 --log-commits 格式（引导代码、写寄存器、写内存、伪指令展开）
- 写出 parse_spike.py，把 Spike 日志转成 pc / insn / rd / val
- 问题：tohost 退出没生效，改用"遇到自跳转 0x0000006f 即结束"的规则
- 注意：la/auipc 结果依赖基址，比对用的程序要避开

## Day 8
- Spike 跑通，读懂 --log-commits 格式（引导代码、写寄存器、写内存、伪指令展开）
- 写出 parse_spike.py，把 Spike 日志转成 pc / insn / rd / val
- 问题：tohost 退出没生效，改用"遇到自跳转 0x0000006f 即结束"的规则
- 注意：la/auipc 结果依赖基址，比对用的程序要避开

## Day 8
- Spike 跑通，读懂 --log-commits 格式（引导代码、写寄存器、写内存、伪指令展开）
- 写出 parse_spike.py，把 Spike 日志转成 pc / insn / rd / val
- 问题：tohost 退出没生效，改用"遇到自跳转 0x0000006f 即结束"的规则
- 注意：la/auipc 结果依赖基址，比对用的程序要避开

## Day 8
- Spike 跑通，读懂 --log-commits 格式（引导代码、写寄存器、写内存、伪指令展开）
- 写出 parse_spike.py，把 Spike 日志转成 pc / insn / rd / val
- 问题：tohost 退出没生效，改用"遇到自跳转 0x0000006f 即结束"的规则
- 注意：la/auipc 结果依赖基址，比对用的程序要避开
