---
tags:
  - CS320
url: https://www.taogenjia.com/2019/08/21/computer-network-2-application-layer/
---
# TCP/IP
There are mainly 4 different layers in the TCP/IP model. These layers are mentioned below.
- Application Layer
- Transport Layer [[CS320Lec3_Transport Layer]]
- Network Layer[[CS320Lec4_Network Layer]]
- Link Layer[[CS320Lec5_Link Layer]]
## Application layer
The application layer in the TCP/IP model is the <mark style="background: #FFB8EBA6;">closest</mark> layer to the end user
The application layer programs are based on client and servers.

# Network application architectures
Two different architectures are used in modern network applications
## client-server architecture
In a client server architecture, there is an <mark style="background: #FFB8EBA6;">always-on host</mark>, called the server, which services requests from many other hosts, called clients.
### Server:
- Servers are always on
- It has a permanent and fixed IP address
### Clients:
- Clients communicate with server
- may have dynamic IP addresses
- Communicate with each other via IP address
![image.png|261](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112194707.png)

## peer-to-peer (P2P) architecture
A peer-to-peer network allows to <mark style="background: #FFB8EBA6;">communicate between peers</mark> without the need for a server
 Unlike client-server architecture, there is<mark style="background: #FFB8EBA6;"> no central server</mark> for processing requests in a P2P architecture.
 Peer is a host

![image.png|259](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112194717.png)

# Processes communicating
Process: When a program is in running state is called process.
Communicate with each other by exchanging messages
- Processes on two different end systems communicate with each other by <mark style="background: #FFB8EBA6;">exchanging messages</mark> across the computer network.
- A<mark style="background: #FFB8EBA6;"> sending process </mark>creates and sends messages into the network
- A <mark style="background: #FFB8EBA6;">receiving process</mark> receives these messages and possibly responds by sending messages back.

A network application consists of pairs of processes that send messages to each other over a network

For example, in the Web application a client browser process exchanges messages with a Web server process

For P2P
- With P2P file sharing, the peer that is downloading the file is labeled as the client, and the peer that is uploading the file is labeled as the server.
- client process: process that initiates communication
- server process: process that waits to be contacted

# Sockets
process sends/receives messages to/from its socket
A process sends messages into, and receives messages from, the network through a software <mark style="background: #FFB8EBA6;">interface called a socket</mark>

# Addressing processes
to receive messages, process must have <mark style="background: #FFB8EBA6;">identifier</mark>
identifier includes both<mark style="background: #FFB8EBA6;"> IP address and port numbers</mark> associated with process on host.
host device has unique 32-bit IP address

## Ip address
Ip address has <mark style="background: #FFB8EBA6;">4 different parts</mark> separated by period(.)
For exam: 128.119.245.12

IP address consisting of
- i. Network id and
- ii. Host id
If IP address is 192.168.1.32,
Network id is 192.168.1
and the host ID will be 32

# Web and **HTTP**
There are 3 components of web:
1. Uniform Resource Locator (URL): serves as system for resources on web.
2. Hyper Text Transfer Protocol (HTTP): specifies communication of browser and server.
3. Hyper Text Markup Language (HTML) : defines structure, organisation and content of webpage.

# HTTP
## Non-persistent HTTP
<mark style="background: #FFB8EBA6;">At most one</mark> object is sent over a TCP connection, and the connection is then closed. 
Downloading multiple objects requires multiple connections.

### RTT(round-trip time)
time for a small packet to travel from client to server and back
### HTTP response time:
- one RTT to initiate TCP connection
- one RTT for HTTP request(request Web pages from Webservers ) and first few bytes of HTTP response to return
- file transmission time
non-persistent HTTP response time = 2RTT+ file transmission time
## Persistent HTTP
multiple objects can be sent over single TCP connection between client, server

# HTTP response status codes
![image.png|450](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112201519.png)

# User-server state: cookies
A webserver transmits certain messages to a web browser so that the web server can monitor the user’s activity on a particular website, the messages are known as cookies.
## Types of Cookies
- Session Cookies - These are mainly used by online shops and allow you to keep items in your basket when shopping online. These cookies expire after a specific time or when the browser is closed.
- Permanent Cookies - These remain in operation, even when we have closed the browser. They remember your login details and password so you don't have to type them in every time you use the site. It is recommended that you delete these types of cookies after a specific time.
- Third-Party Cookies - These are installed by third parties for collecting certain information. For example, Google Maps uses these types of cookies.

# Electronic mail
Three major components:
- user agents
- mail servers
- SMTP(simple mail transfer protocol)
![image.png|307](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112202308.png)
## User Agent
User agents allow users to read, reply to, forward, save, and compose, edit messages.
## Mail servers
Outgoing and incoming messages are stored on server
mailbox contains incoming messages for user
message queue of outgoing (to be sent) mail messages
## SMTP
SMTP transfers messages from senders’ mail servers to the recipients’ mail servers
SMTP has two sides:
- i. a client side, which executes on the sender’s mail server, and
- ii. a server side, which executes on the recipient’s mail server.
Both the client and server sides of SMTP run on every mail server.
- When a mail server sends mail to other mail servers, it acts as an SMTP client.
- When a mail server receives mail from other mail servers, it acts as an SMTP server.
## 例子
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112202934.png)
1. Alice 使用用户代理（User Agent, UA）来撰写消息，地址为 bob@someschool.edu。
2. Alice 的用户代理将消息发送到她的邮件服务器；该消息被放置在消息队列中。
3. 简单邮件传输协议（SMTP）客户端的一部分在客户端打开，并与 Bob 的邮件服务器建立 TCP 连接。
4. SMTP 客户端通过这个 TCP 连接发送 Alice 的消息。
5. Bob 的邮件服务器接收到消息，并将其放置在 Bob 的邮箱中。
6. Bob 使用他的用户代理来阅读这条消息。
---
在A发送邮件给B的过程中，User Agent、Mail Server和SMTP的作用如下：
1. **User Agent (用户代理)**:
    - A使用的邮件客户端（如Outlook、Gmail网页版、手机邮件应用等）是User Agent。A通过这个邮件客户端撰写并发送邮件。
    - 同样，当B收到邮件时，B也会使用User Agent来查看和回复邮件。
2. **Mail Server (邮件服务器)**:
    - 当A发送邮件时，邮件首先被发送到A的邮件服务提供商的Mail Server。这个服务器负责存储邮件并准备将邮件发送到B的Mail Server。
    - B的邮件服务提供商也有一个Mail Server，用于接收、存储和向B的User Agent提供邮件。
3. **SMTP (简单邮件传输协议)**:
    - 当A的Mail Server准备将邮件发送给B时，它使用SMTP作为协议来发送邮件。在这个阶段，A的Mail Server充当SMTP客户端。
    - B的Mail Server接收邮件时，它作为SMTP服务器接收来自A的Mail Server的邮件。
总结：在A向B发送邮件的过程中，User Agent是用户与邮件互动的界面，Mail Server负责存储和转发邮件，而SMTP是在两个邮件服务器之间传输邮件的协议。

# Mail access protocols
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112203231.png)

# DNS
Two ways to identify a host
- i. by a hostname
  Host name in not enough for identification.
- ii. by an IP address.
  ![image.png|350](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112204357.png)

<mark style="background: #FFB8EBA6;">DNS is a directory service that provides a mapping between the name of a host on the network and its IP address</mark>

DNS（域名系统）的主要服务包括将主机名转换为IP地址。以下是获取网址如www.someschool.edu对应的 IP 地址的过程的中文解释：
- 浏览器从URL中提取出主机名（hostname），例如www.someschool.edu，并将这个主机名传递给客户端的 DNS 应用程序。
- DNS 客户端向 DNS 服务器发送包含该主机名的查询请求。
- DNS 客户端最终收到一个回复，其中包括该主机名对应的 IP 地址。
- 一旦浏览器从 DNS 收到 IP 地址，它就可以发起一个到 HTTP 服务器的 TCP 连接。
总的来说，DNS 服务的核心功能是将用户易于理解和记忆的域名（如www.someschool.edu）转换为机器能够识别的 IP 地址，这样浏览器就能够访问对应的网站。

## DNS: name space
The domain name space is divided into three different sections:
- i. generic domains,
  com(commercial) .edu(educational) .mil(military) .org(non profit organization) .net(similar to commercial) all these are generic domain.
- ii. country domains,
  Country domain .ie for Ireland, .cn for China .in for India, .us .uk
- iii. and inverse domain
  Inverse domain if we want to know what is the domain name of the website. Ip to domain name mapping.

# CDN(Content distribution networks)
CDN – Content Distribution Network or Content Delivery Network <mark style="background: #FFB8EBA6;">is a solution that provides faster delivery of content</mark> to the users distributed worldwide.

A CDN is essentially <mark style="background: #FFB8EBA6;">a group of servers </mark>that are strategically placed across the globe with the purpose of accelerating the delivery of web content.

# UDP
有空再看
![image.png|377](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115131852.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240115131857.png)
