---
tags:
  - CS320
---
两个相邻的连接的节点之间的通信路径称为链路。任何设备运行一个链路层协议称为一个节点。链路层的主要功能是通过把网络层的数据报封装为链路层的帧（Frame）在链路上传播，从而将网络层数据报从一个节点传输到另一个相邻的节点。链路的信道（Channel）主要有两种类型：点到点通信链路（Point-to-point Link）和广播信道（Broadcast Channel）。常见的点到点通信链路有：以太网链路和广域网链路。


# Link layer services
  
帧和链路访问：
- 帧(Framing)：一个帧包括一个数据字段(data field)，其中插入了网络层数据报，以及若干头部字段。
- 链路访问(Link access)：共享介质中的信道访问。
- “MAC”（媒介访问控制）地址用于帧头部，以识别源和目的地。
- MAC地址是用来识别网络中设备（适配器）的唯一地址。

可靠传输，用于相邻节点之间：
- 在低比特错误链路（如光纤、某些双绞线）上。
- 无线链路：高错误率。

流量控制(flow control)：
- 控制相邻发送和接收节点之间的数据传输。

错误检测(error detection)：
- 由信号衰减、噪声等原因引起的错误。
- 接收方检测到错误存在时，会通知发送方重传或丢弃帧。

错误纠正(error correction)：
- 接收方识别并纠正比特错误，无需重传。

半双工和全双工：
- 半双工模式(half-duplex)下，链路两端的节点可以传输，但不能同时进行。
- 全双工模式(full-duplex)下，链路两端的节点可以同时传输。

# Error detection
EDC= Error Detection and Correction bits (redundancy)
D = Data protected by error checking, may include header fields

## Types of Error
### Single bit error
在一个框架中，在任何位置都只有一点是损坏的
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113164721.png)

### Multiple bit error
帧接收超过一个位的状态
![image.png|438](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113164746.png)

### Burst error
帧包含超过1个连续的损坏位。
![image.png|442](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113164758.png)

## Error Detection Techniques
[[计算题3：错误校验]]
### Parity checking
奇偶校验通过在数据中添加一个额外的比特，称为奇偶校验位，来进行错误检测。 奇偶校验位是一个额外的比特（0或1），附加在原始信号上，用于检测错误。 在创建帧时，发送方会计算其中1的数量，并以以下两种方式添加奇偶校验位：
- 偶校验（even parity）：
    - 如果1的数量是偶数，则奇偶校验位的值为0。
    - 如果1的数量是奇数，则奇偶校验位的值为1。
- 奇校验（odd parity）：
    - 如果1的数量是奇数，则奇偶校验位的值为0。
    - 如果1的数量是偶数，则奇偶校验位的值为1。
接收方在接收到帧后，会计算其中1的数量。
- 在偶校验检查中：
    - 如果1的数量是偶数，则接受帧；
    - 否则，拒绝帧。
- 在奇校验检查中：
    - 如果1的数量是奇数，则接受帧；
    - 否则，拒绝帧。
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113175115.png)

### Checksum
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113175406.png)
goal: detect “ errors ” (e.g., flipped bits) in transmitted packet (note: used at <mark style="background: #FFB8EBA6;">transport layer</mark> only)
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113175630.png)


### Cyclic Redundancy Check (CRC)


# Multiple access links, protocols
1. 点对点链路：
    - 点对点链路由链路一端的单个发送者和另一端的单个接收者组成。
    - 例如：以太网交换机和主机之间的点对点链路。
2. 广播（共享线路或媒体）链路：
    - 广播链路是指多个节点连接到同一个单一的共享信道上。
    - 如实验室中使用的以太网就是一种广播链路。

# MAC protocols
## types
1. 信道分割(channel partitioning)：
    - 将信道划分为更小的“片段”（时间槽、频带）。
    - 回想一下时分多址（TDM）和频分多址（FDM）的概念。
2. 随机访问(random access)：
    - 信道未分割，允许发生碰撞。
    - 从碰撞中“恢复”。
3. 轮流占用(taking turns)：
    - 节点轮流使用信道，但有更多数据要发送的节点可以使用更长的时间。

## Channel partitioning MAC protocols: TDMA
TDMA：时分多址time division multiple access
- 在单个信道上，传输时间被划分为非重叠的时间槽。
- 来自不同源的信号被划分为相同大小的单位。
- 以“轮次”方式访问信道。
    - 每个节点在每个轮次中获得固定长度的时间槽（长度 = 数据包传输时间）。
- 未使用的时间槽处于空闲状态。
![image.png|475](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115161136.png)

## Channel partitioning MAC protocols: FDMA
FDMA：频分多址frequency division multiple access
- 将总带宽划分为一系列非重叠的频率子带。
- 信道频谱被划分为频率带。
- 未使用的传输频率子带处于空闲状态。
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115161149.png)

## Random access protocols: ALOHA
ALOHA是一种多路访问协议，用于共享介质。
- 任何时候，来自任何节点的数据都可以通过共享的通信网络频道发送。
- 当两个或更多的系统尝试同时在共享通信频道上传输数据时，会导致冲突。
- 在发生冲突的情况下，帧会丢失。
### Categories of ALOHA
ALOHA可以分为两种类型，具体如下：
1. 纯(Pure (unslotted))ALOHA（无时隙ALOHA）:在这种模式下，用户可以在任何时刻发送数据，没有固定的时间框架或时隙。
2. 时隙(Slotted)ALOHA:在此模式中，时间被分成等长的时隙，用户只能在时隙的开始时刻发送数据。这种方法减少了冲突的可能性。
[ALOHA协议（纯ALOHA协议：想发就发；时隙ALOHA协议：控制想发就发的随意性）-CSDN博客](https://blog.csdn.net/gl620321/article/details/105833135)

#### Pure (unslotted) ALOHA
在纯ALOHA中，节点在有数据要发送时即刻传输帧。如果两个或多个节点同时传输帧，就会发生冲突，导致帧被破坏。在纯ALOHA中，任何节点发送帧后，都会期待从接收方收到确认。如果由于冲突导致帧被破坏，节点将等待一个随机的时间段后再次发送。
![image.png|400](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113181858.png)

#### Slotted ALOHA
分时ALOHA（Slotted ALOHA）是为了提高纯ALOHA的效率而发明的，因为在纯ALOHA中碰撞的几率非常高。在分时ALOHA中，共享信道的时间被划分为称为时隙的离散间隔。节点只能在时隙开始时发送数据。
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113182047.png)

## CSMA (carrier sense multiple access)
[计算机网络（28）——多路访问协议-CSDN博客](https://blog.csdn.net/qq_39583450/article/details/113859215)

载波侦听多路访问（CSMA）是一种网络协议，它在发送任何数据之前先侦听或感知载波/媒介上的网络信号。
- 如果信道感测为空闲：传输整个帧。
- 如果信道感测为繁忙：推迟传输。
- 人类类比：不要打断别人！

CSMA的目的是为了减少当两个或更多节点开始在数据链路层上发送信号时发生碰撞的机会。载波侦听多路访问要求每个节点在发送之前先检查媒介的状态。如果信道是空闲的，节点可以向信道发送数据。否则，它必须等到信道变为空闲。因此，它减少了传输介质上碰撞的机会。

CSMA的不同模式包括：
1. 1-持续模式（1-Persistent）：
    - 在1-持续模式下，每个节点先感知共享信道。
    - 如果信道是空闲的，它立即发送数据。
    - 否则，它连续等待，当信道变为空闲时，传输帧。
2. 非持续模式（Non-Persistent）：
    - 在非持续模式下，每个节点必须在传输数据前感知信道。
    - 如果信道是空闲的，它立即发送数据。
    - 否则，它等待一个随机时间（不是连续的），当信道变为空闲时，传输帧。
3. P-持续模式（P-Persistent）：
    - 信道是分时的。
    - 在P-持续模式下，每个节点感知信道，如果信道是空闲的，它以P的概率发送帧。
    - 当信道空闲且到达它的时隙时，可以传输帧。
    - 如果数据未被传输，它等待下一个时隙。

## “Taking turns” MAC protocols
令牌传递协议（token passing protocol）是一种网络通信协议，其中控制令牌按顺序（循环地）从一个节点传递到下一个节点。这种协议属于“轮流使用”介质访问控制（MAC）协议的一种。
- 如果节点有数据要发送，它会持有令牌。
- 节点持有令牌的时间有上限。
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113182600.png)


## Sliding Window Protocol
滑动窗口协议（Sliding Window Protocol）是一种在计算机网络中常用于控制数据包传输的方法。在这种方法中，发送方可以在接收到确认（ACK）之前发送多个帧（数据包）。这样做可以提高网络传输的效率，因为它允许连续发送多个帧而不需要每发送一个帧就停下来等待确认。

在滑动窗口协议中，每个帧都带有一个序列号。接收方使用这些序列号来识别缺失的数据。如果接收方发现某个帧丢失了（例如，序列号不连续），它可以请求发送方重新发送该帧。
此外，接收方可以使用单个确认帧（ACK）来确认收到了多个连续的帧。这种方式减少了确认帧的数量，从而减少了网络上的通信负担。
总的来说，滑动窗口协议通过允许发送方在等待确认的同时发送多个帧，以及通过减少必要的确认消息数量，来提高数据传输的效率和可靠性。

# ARP & LAN
## ARP: address resolution protocol
ARP（地址解析协议）是计算机网络中使用的一种协议，用于将网络层的IP地址映射到链路层的MAC地址。在局域网（LAN）环境中，ARP是确保IP数据包正确传递给目标设备的关键组成部分。
ARP表是网络设备（如主机或路由器）上的一个数据结构，它存储了局域网内部分或全部设备的IP地址和对应的MAC地址。这个表使设备能够将网络层的IP地址转换为链路层的MAC地址，从而正确地在局域网内传输数据。
ARP表中的每个条目通常包括以下信息：
- IP地址：网络层的地址，用于在整个网络中标识设备。
- MAC地址：链路层的物理地址，用于在同一个局域网内标识设备。
- TTL（Time To Live，生存时间）：这是一个计时值，指明了该地址映射在ARP表中保留的时间。通常设置为20分钟，超过这个时间后，如果没有更新，该映射将从ARP表中删除。
简而言之，ARP和ARP表是实现IP网络通信中地址转换的重要机制，确保数据能够在局域网内准确地传送到正确的设备。

## ARP protocol: same LAN
当计算机A想要向计算机B发送数据报，但A的ARP表中没有B的MAC地址时，会发生以下过程：
1. **广播ARP查询数据包**：A会创建一个ARP查询数据包，里面包含了B的IP地址，并将这个数据包广播到整个局域网。这个数据包的目的MAC地址设置为FF-FF-FF-FF-FF-FF，这是一个特殊的广播地址，意味着局域网内的所有设备都会接收到这个数据包。
2. **局域网内所有节点接收ARP查询**：由于使用了广播地址，因此局域网内的所有设备都会接收到这个ARP查询数据包。
3. **B接收到ARP数据包并回复**：当B接收到这个ARP查询数据包，它会检查数据包中的IP地址。如果这个IP地址与自己的IP地址匹配，B会向A回复一个ARP响应数据包，包含了B的MAC地址。这次回复是单播的，直接发送给A的MAC地址。
4. **A接收B的MAC地址并发送数据**：一旦A接收到B的MAC地址，它就会更新自己的ARP表，并使用这个新获取的MAC地址来向B发送数据。
简而言之，这个过程允许A在不知道B的MAC地址的情况下发现它，从而能够在局域网内准确地向B发送数据。这种方法确保了即使在动态网络环境中，设备之间也能有效通信。

## Addressing: routing to another LAN
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113184611.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113184615.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113184619.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113184623.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240113184629.png)
