---
layout: post
title: "Java JAR 包管理与 Linux 常用运维指令详解"
date: 2026-02-01 12:00:00 +0800
categories: [DevOps, Linux]
tags: [java, jar, chmod, grep, ps]
description: "一篇纯 HTML 编写的指南，涵盖 JAR 包运行、文件权限管理 (chmod)、进程查看 (ps) 以及文本搜索 (grep) 的核心操作。"
---

<!-- 导语部分 -->
<div class="post-content">
  <p class="lead">
    在后端开发与服务器运维中，部署 Java 应用和排查 Linux 系统问题是两项基本功。本文将介绍如何操作 JAR 文件，以及三个最核心的 Linux 命令：chmod、ps 和 grep。
  </p>

  <hr>

  <!-- 第一部分：JAR 包操作 -->
  <section id="jar-operation">
    <h2>1. Java JAR 包基础操作</h2>
    <p>
      JAR (Java ARchive) 是一种软件包文件格式，通常用于聚合大量的 Java 类文件、相关的元数据和资源（文本、图片等）文件到一个文件。
    </p>

    <h3>启动与运行</h3>
    <p>最常见的启动方式，是在前台直接运行：</p>
    <pre><code class="language-bash">java -jar app.jar</code></pre>

    <p>如果在服务器上运行，通常需要<strong>后台运行</strong>以防止 SSH 断开后服务停止：</p>
    <pre><code class="language-bash">nohup java -jar app.jar > log.txt 2>&1 &</code></pre>
    <ul>
      <li><code>nohup</code>: 不挂断地运行命令。</li>
      <li><code>&</code>: 在后台运行。</li>
      <li><code>> log.txt</code>: 将输出重定向到日志文件。</li>
    </ul>

    <h3>解压与查看</h3>
    <p>查看 JAR 包内部的文件结构而不解压：</p>
    <pre><code class="language-bash">jar tf app.jar</code></pre>
  </section>

  <br>

  <!-- 第二部分：chmod 权限管理 -->
  <section id="linux-chmod">
    <h2>2. 文件权限管理 (chmod)</h2>
    <p>
      <code>chmod</code> (Change Mode) 用于控制用户对文件的权限。Linux 权限分为：读 (r=4)、写 (w=2)、执行 (x=1)。
    </p>

    <div class="alert alert-info" role="alert">
      <strong>常用场景：</strong> 上传脚本后无法执行？通常是因为缺少执行权限。
    </div>

    <h3>常用指令</h3>
    <table class="table table-bordered">
      <thead>
        <tr>
          <th>命令</th>
          <th>作用</th>
          <th>解释</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td><code>chmod +x script.sh</code></td>
          <td>添加执行权限</td>
          <td>让所有用户都可以运行该脚本。</td>
        </tr>
        <tr>
          <td><code>chmod 755 file</code></td>
          <td>标准权限</td>
          <td>所有者可读写执行，其他人只读执行。</td>
        </tr>
        <tr>
          <td><code>chmod 777 file</code></td>
          <td>全开权限 (慎用)</td>
          <td>任何人都有最高权限（通常不安全）。</td>
        </tr>
      </tbody>
    </table>
  </section>

  <br>

  <!-- 第三部分：进程与搜索 -->
  <section id="ps-grep">
    <h2>3. 进程查看 (ps) 与 过滤 (grep)</h2>
    <p>
      当服务器负载过高或需要重启服务时，我们需要找到对应的进程 ID (PID)。通常我们将 <code>ps</code> 和 <code>grep</code> 结合使用。
    </p>

    <h3>ps (Process Status)</h3>
    <p>查看当前系统运行的进程快照：</p>
    <pre><code class="language-bash">ps -ef</code></pre>
    <p>或者使用 BSD 风格的参数（显示 CPU/内存占用率）：</p>
    <pre><code class="language-bash">ps aux</code></pre>

    <h3>grep (Global Regular Expression Print)</h3>
    <p>grep 用于在文本中搜索匹配的字符串。它最强大的用法是作为<strong>管道符 (|)</strong> 的接收端。</p>

    <h3>组合技：查找 Java 进程</h3>
    <p>这是运维中最常用的命令组合，用于查找正在运行的 Java 应用：</p>
    <pre><code class="language-bash">ps -ef | grep java</code></pre>

    <p><strong>输出示例解析：</strong></p>
    <div class="card" style="background-color: #f8f9fa; padding: 15px; border-left: 5px solid #007bff;">
      <code style="color: #333;">
        root  <span style="color: red; font-weight: bold;">12345</span>  1  0 10:00 ?  00:00:15 java -jar app.jar
      </code>
      <p style="margin-top: 10px; margin-bottom: 0; font-size: 0.9em; color: #666;">
        其中 <span style="color: red;">12345</span> 就是 PID (进程ID)，如果你想强制关闭它，可以使用 <code>kill -9 12345</code>。
      </p>
    </div>
  </section>

  <hr>

  <footer>
    <p><em>总结：掌握 <code>nohup</code> 运行 JAR 包，利用 <code>chmod</code> 赋予脚本权限，并通过 <code>ps | grep</code> 定位进程，是 Linux 运维的入门三板斧。</em></p>
  </footer>
</div>

