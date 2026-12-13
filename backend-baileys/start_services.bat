@echo off
REM Auto-start WhatsApp Backend Server and Cloudflare Tunnel silently on Windows boot
powershell -WindowStyle Hidden -Command "Start-Process node -ArgumentList 'server.js' -WorkingDirectory 'C:\Users\Administrator\Documents\Projetos\Ecossistema Montanha\Montanha Whatsapp\Montanha-WhatsApp-System\backend' -WindowStyle Hidden; Start-Process 'C:\Users\Administrator\Documents\Projetos\External AI MCP\cloudflared.exe' -ArgumentList 'tunnel --url http://localhost:3001' -WorkingDirectory 'C:\Users\Administrator\Documents\Projetos\External AI MCP' -WindowStyle Hidden"
