#!/usr/bin/env python3
"""傻瓜式编译后端：自动选 JDK21 + Maven Wrapper，产出 ruoyi-admin.jar。

支持 Windows / Linux / macOS，仅依赖 Python 3 标准库。
"""
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BACKEND = ROOT / "RuoYi-Vue-Plus"


def find_jdk21() -> str | None:
    """优先 JAVA_HOME（若指向 21），否则扫描常见安装路径。"""
    candidates = []
    jhome = os.environ.get("JAVA_HOME")
    if jhome:
        candidates.append(jhome)
    candidates += [
        "C:/Program Files/Microsoft/jdk-21.0.12.101-hotspot",
        "C:/Program Files/Eclipse Adoptium/jdk-21",
        "C:/Program Files/Java/jdk-21",
        "/usr/lib/jvm/java-21-openjdk-amd64",
        "/opt/homebrew/opt/openjdk@21",
    ]
    for c in candidates:
        java = Path(c) / "bin" / ("java.exe" if os.name == "nt" else "java")
        if java.exists():
            ver = subprocess.run([str(java), "-version"], capture_output=True, text=True)
            if "21" in (ver.stderr or ver.stdout).splitlines()[0]:
                return c
    return None


def main():
    if not BACKEND.exists():
        print("[ERROR] 找不到后端目录 RuoYi-Vue-Plus")
        return 1

    jhome = find_jdk21()
    if not jhome:
        print("[ERROR] 未找到 JDK 21。请安装 JDK 21 后设置 JAVA_HOME 指向它。")
        print("        推荐: https://learn.microsoft.com/java/openjdk/download")
        return 1
    print(f"[OK] 使用 JDK 21: {jhome}")

    env = os.environ.copy()
    env["JAVA_HOME"] = jhome

    if os.name == "nt":
        # Windows 下 .cmd 批处理必须经 cmd.exe 解析，且后端路径可能含空格，
        # 因此用带引号的完整路径 + shell=True，否则 CreateProcess 报 WinError 2。
        mvnw = str(BACKEND / "mvnw.cmd")
        cmd = f'"{mvnw}" -pl ruoyi-admin -am package -DskipTests'
    else:
        cmd = ["./mvnw", "-pl", "ruoyi-admin", "-am", "package", "-DskipTests"]
    print("[RUN] " + (cmd if isinstance(cmd, str) else " ".join(cmd)))
    rc = subprocess.run(cmd, cwd=str(BACKEND), env=env, shell=(os.name == "nt")).returncode
    if rc != 0:
        print(f"[ERROR] 编译失败（exit {rc}）")
        return rc

    jar = BACKEND / "ruoyi-admin" / "target" / "ruoyi-admin.jar"
    if jar.exists():
        print(f"[OK] 编译成功: {jar} ({jar.stat().st_size // 1024 // 1024} MB)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
