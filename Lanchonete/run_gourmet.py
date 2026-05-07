#!/usr/bin/env python
"""Django's command-line utility for administrative tasks. Personalized by Zachary."""
import os
import sys


def main():
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'Lanchonete.settings')
    
    # 终端输出本地化：识别到启动 runserver 时输出带有 Zachary 专属色彩的中文提示
    if len(sys.argv) > 1 and sys.argv[1] == 'runserver':
        print("=" * 60)
        print(" Zachary 的本地服务已启动，一切正常...")
        print(" 美食家枢纽 (Gourmet Hub) 餐饮管理系统正在初始化就绪。")
        print(" 系统管理员: Zachary (1.0.0)")
        print(" 访问本地服务请在浏览器中打开: http://127.0.0.1:8000/")
        print("=" * 60)

    try:
        from django.core.management import execute_from_command_line
    except ImportError as exc:
        raise ImportError(
            "Couldn't import Django. Are you sure it's installed and "
            "available on your PYTHONPATH environment variable? Did you "
            "forget to activate a virtual environment?"
        ) from exc
    execute_from_command_line(sys.argv)


if __name__ == '__main__':
    main()
