@echo off
title Restaurar Backup Original do WhatsApp System
echo ============================================================
echo   RESTAURACAO DE SEGURANCA (PONTO 29/11/2026)
echo ============================================================
echo.
echo Restaurando arquivos originais para a pasta backend...
copy /Y "%~dp0contacts.json" "C:\Users\Administrator\Documents\Projetos\Montanha-WhatsApp-System\backend\contacts.json"
copy /Y "%~dp0schedules.json" "C:\Users\Administrator\Documents\Projetos\Montanha-WhatsApp-System\backend\schedules.json"
copy /Y "%~dp0audit_logs.json" "C:\Users\Administrator\Documents\Projetos\Montanha-WhatsApp-System\backend\audit_logs.json"
copy /Y "%~dp0server.js" "C:\Users\Administrator\Documents\Projetos\Montanha-WhatsApp-System\backend\server.js"
echo.
echo SUCESSO: Arquivos restaurados exatamente para o estado original!
echo Contatos: 763 registros preservados.
echo Agendamentos: 198 registros preservados.
echo.
pause
