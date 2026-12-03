---
tags:
  - CS320
url: https://www.taogenjia.com/2019/08/28/computer-network-3-transport-layer/
---
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115135610.png)
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115142842.png)

- 客户端发送一个特殊的 TCP 报文段（SYN segment），请求建立连接。这个特殊的报文段没有应用层数据。报文段头部设置为：SYN bit 设为1；随机设置一个initial sequence number（client_isn）。
- 服务端收到 TCP SYN 报文段。响应给客户端一个 TCP 报文段，这个响应的报文段也没有应用层数据，报文段头部设置为：SYN bit 设为1；acknowledgement number 设为 client_isn + 1；设置一个initial sequence number（server_isn）。
- 客户端收到 SYNACK 报文段。分配连接的缓存和变量。然后发送一个 TCP 报文段给服务端，表示收到服务端的响应。这个报文段同样没有应用层数据，报文段头部设置为：SYN bit 设置为0；acknowledgement number 设置为 server_isn + 1；设置 sequence number 为 client_isn + 1。

![image.png|454](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115135628.png)
- 客户端请求关闭 TCP 连接。发送一个特殊的报文段，报文段头部设置为： FIN bit 设为1。
- 服务端响应客户端请求。
- 服务端确认可以关闭TCP请求后，发送关闭 TCP 请求。发送一个特殊的报文段，报文头部设置为：FIN bit 设为1.
- 客户端响应服务端请求。

通过四次通信后，客户端和服务端可以关闭 TCP 连接，释放 TCP 连接资源，如缓存和变量。