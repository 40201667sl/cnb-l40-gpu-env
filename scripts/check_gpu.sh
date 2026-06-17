#!/usr/bin/env bash
set -e

echo "正在检查 CNB 当前环境里的 NVIDIA 显卡..."

if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "没有找到 nvidia-smi。当前环境可能不是 GPU 环境，或显卡驱动没有挂载成功。"
  exit 1
fi

nvidia-smi

echo "显卡检查完成。上面如果能看到 L40 或其他 NVIDIA 显卡信息，就说明 GPU 已经可用。"
