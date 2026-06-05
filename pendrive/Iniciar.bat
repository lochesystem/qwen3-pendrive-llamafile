@echo off
cd /d "%~dp0"
echo.
echo  Qwen3-4B Thinking + llamafile
echo  Interface web: http://127.0.0.1:8081
echo  (abra no navegador depois que aparecer "server listening")
echo.
echo  Primeira carga: 2-5 min (modelo no pendrive USB).
echo.
llamafile-0.10.3.exe --server -m qwen3-4b-thinking-2507-q4_k_m.gguf -c 8192 -ngl 99 -t 6 --no-warmup --no-mmap --port 8081 --reasoning auto
if errorlevel 1 pause
