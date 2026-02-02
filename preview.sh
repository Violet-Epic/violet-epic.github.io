#!/bin/bash

LOG_FILE="jekyll_pewview.log"

PID=$(lsof -t -i:4000)

BUNDLE="/home/elian/gems/bin/bundle"

# 如果存在旧 PID 文件，尝试终止
if [[ -f .jekyll.pid ]]; then
    OLD_PID=$(cat .jekyll.pid)
    if kill -0 $OLD_PID 2>/dev/null; then
        echo " 检测到旧进程 $OLD_PID，正在终止..."
        kill $OLD_PID
        rm -f .jekyll.pid
        sleep 2
    fi
fi

if [ -n "$PID" ]; then
	echo " 发现旧的服务正在运行 (PID: $PID), 正在停止..."
	kill -9 $PID
	echo " 旧服务已经停止。"
else 
	echo " 端口4000空闲，准备启动..."
fi

echo " 正在启动jekyll 服务器"
nohup bundle exec jekyll serve --host 127.0.0.1 > $LOG_FILE 2>&1 &

echo "-----------------------------------------------------------"
echo " 博客已在后台启动"
echo " 访问地址：http://127.0.0.1:4000"
echo " 查看日志: tail -f $LOG_FILE"
echo " 停止服务: 再次运行此脚本，或者执行 'kill \$(isof -t -i:4000)'"
echo "-----------------------------------------------------------"

exec bash
