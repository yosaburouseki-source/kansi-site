@echo off
chcp 65001 >nul
cd /d "C:\Users\yosab\Desktop\定期業務\漢詩"
start "" "http://localhost:8010/kansi-site/index.html"
python -m http.server 8010