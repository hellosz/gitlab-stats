#!/bin/bash

echo "======================================"
echo "  GitLab 统计工具 - 依赖下载脚本"
echo "======================================"
echo ""

# 创建目录
mkdir -p css js

# 下载 Tailwind CSS
echo "[1/6] 下载 Tailwind CSS..."
curl -L "https://cdn.jsdelivr.net/npm/tailwindcss@3.4.0/dist/tailwind.min.css" -o css/tailwind.min.css
if [ -f "css/tailwind.min.css" ]; then
    SIZE=$(ls -lh css/tailwind.min.css | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
else
    echo "✗ 失败"
fi

# 下载 React
echo "[2/6] 下载 React..."
curl -L "https://unpkg.com/react@18.2.0/umd/react.production.min.js" -o js/react.production.min.js
if [ -f "js/react.production.min.js" ]; then
    SIZE=$(ls -lh js/react.production.min.js | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
else
    echo "✗ 失败"
fi

# 下载 React DOM
echo "[3/6] 下载 React DOM..."
curl -L "https://unpkg.com/react-dom@18.2.0/umd/react-dom.production.min.js" -o js/react-dom.production.min.js
if [ -f "js/react-dom.production.min.js" ]; then
    SIZE=$(ls -lh js/react-dom.production.min.js | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
else
    echo "✗ 失败"
fi

# 下载 Babel
echo "[4/6] 下载 Babel..."
curl -L "https://unpkg.com/@babel/standalone@7.23.5/babel.min.js" -o js/babel.min.js
if [ -f "js/babel.min.js" ]; then
    SIZE=$(ls -lh js/babel.min.js | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
else
    echo "✗ 失败"
fi

# 下载 PropTypes
echo "[5/6] 下载 PropTypes..."
curl -L "https://unpkg.com/prop-types@15.8.1/prop-types.min.js" -o js/prop-types.min.js
if [ -f "js/prop-types.min.js" ]; then
    SIZE=$(ls -lh js/prop-types.min.js | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
else
    echo "✗ 失败"
fi

# 下载 Recharts（重点）
echo "[6/6] 下载 Recharts..."
curl -L "https://unpkg.com/recharts@2.5.0/dist/Recharts.js" -o js/recharts.min.js

# 如果第一个链接失败，尝试备用链接
if [ ! -f "js/recharts.min.js" ] || [ ! -s "js/recharts.min.js" ]; then
    echo "  → 尝试备用链接..."
    curl -L "https://cdn.jsdelivr.net/npm/recharts@2.5.0/dist/Recharts.js" -o js/recharts.min.js
fi

if [ -f "js/recharts.min.js" ]; then
    SIZE=$(ls -lh js/recharts.min.js | awk '{print $5}')
    echo "✓ 完成 (大小: $SIZE)"
    
    # 检查文件大小（Recharts 应该大于 500KB）
    FILE_SIZE=$(stat -f%z js/recharts.min.js 2>/dev/null || stat -c%s js/recharts.min.js 2>/dev/null)
    if [ "$FILE_SIZE" -lt 500000 ]; then
        echo "⚠ 警告: recharts.min.js 文件太小，可能下载不完整！"
        echo "  请手动检查文件或重新下载"
    fi
else
    echo "✗ 失败"
fi

echo ""
echo "======================================"
echo "下载完成！文件列表："
echo "======================================"
ls -lh css/
ls -lh js/
echo ""
echo "✓ 现在可以打开 index.html 使用了"
