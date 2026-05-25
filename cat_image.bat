@echo off
:: Altera a codificacao do prompt para UTF-8 (evita problemas com acentos)
chcp 65001 > nul

setlocal enabledelayedexpansion

:: --- CONFIGURAÇÕES ---
:: Defina o prefixo desejado aqui (ex: dog_, cat_, foto_)
set "PREFIXO=cat_"
:: ---------------------

echo ===================================================
echo    Iniciando renomeacao sequencial de imagens...
echo ===================================================
echo.

set /a contador=1

:: O loop abaixo procura pelas extensoes mais comuns de imagem.
for %%F in (*.jpg *.jpeg *.png *.gif *.bmp *.webp *.jfif) do (
    :: Captura a extensao original do arquivo (ex: .jpg)
    set "EXTENSAO=%%~xF"
    
    :: Renomeia o arquivo
    ren "%%F" "!PREFIXO!!contador!!EXTENSAO!"
    
    echo [OK] "%%F" -^> "!PREFIXO!!contador!!EXTENSAO!"
    
    :: Incrementa o contador
    set /a contador+=1
)

echo.
echo ===================================================
echo  Processo concluido!
echo ===================================================
pause