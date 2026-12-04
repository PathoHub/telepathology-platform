#!/usr/bin/env python3
"""傻瓜式启动前端：corepack 启用 pnpm 10.34.5 + 首次 install + dev 服务器。"""
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FRONTEND = ROOT / "plus-ui"
PORT = "5173"


def run(cmd, cwd=None, check=True):
    print("[RUN] " + " ".join(cmd))
    rc = subprocess.run(cmd, cwd=cwd).returncode
    if check and rc != 0:
        print(f"[WARN] 命令返回 {rc}")
    return rc


def main():
    if not (FRONTEND / "package.json").exists():
        print("[ERROR] 找不到前端目录 plus-ui")
        return 1

    # 启用 corepack 自带的 pnpm（版本由 package.json packageManager 指定）
    run(["corepack", "enable"], cwd=str(FRONTEND), check=False)
    if not (FRONTEND / "node_modules").exists():
        print("[INFO] 首次运行，安装前端依赖（可能需要几分钟）")
        if run(["pnpm", "install"], cwd=str(FRONTEND)) != 0:
            print("[ERROR] pnpm install 失败")
            return 1
    else:
        print("[OK] node_modules 已存在，跳过安装")

    print("[INFO] 前端地址: http://localhost:" + PORT)
    return run(["pnpm", "dev", "--port", PORT], cwd=str(FRONTEND), check=False)


if __name__ == "__main__":
    sys.exit(main())
