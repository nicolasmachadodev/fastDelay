#Requires AutoHotkey v2.0
#SingleInstance Force

CoordMode "Mouse", "Screen"

; Script para automatizar apostas na Bet365 usando AutoHotkey

; COMO USAR:   
; 1. Abra a Bet365 e vá para a página de apostas que deseja automatizar.
; 2. Pressione F7 para começar a marcar a coordenada dos cliques:
; 3. Primeiro clique no time 1, depois no time 2, depois no campo para alterar o valor da aposta e por último no botão de apostar.
; 4. Após marcar os 4 pontos, aperte F1 para apostar no time 1 ou F2 para apostar no time 2.

; TECLAS DE ATALHO:
; F7 - Marcar os pontos de clique (time 1, time 2, valor, apostar)  
; F1 - Apostar no time 1    
; F2 - Apostar no time 2
; F8 - Resetar os pontos salvos
; F9 - Mostrar os pontos salvos
; ESC - Fechar o script

; VARIÁVEIS GLOBAIS

valor := "0,50"

time1 := ""
time2 := ""
coordenadaValor := ""
apostar := ""

proximoPonto := 1

; =========================
; HOTKEYS
; =========================

; F7 captura as coordenadas do mouse
F7::{
    global time1, time2, coordenadaValor, apostar, proximoPonto

    MouseGetPos &x, &y

    if proximoPonto = 1 {
        time1 := [x, y]
        ToolTip "Time 1 salvo: " x ", " y
        proximoPonto := 2
    }
    else if proximoPonto = 2 {
        time2 := [x, y]
        ToolTip "Time 2 salvo: " x ", " y
        proximoPonto := 3
    }
    else if proximoPonto = 3 {
        coordenadaValor := [x, y]
        ToolTip "Valor salvo: " x ", " y
        proximoPonto := 4 
    }
    else if proximoPonto = 4 {
        apostar := [x, y]
        ToolTip "Apostar salvo: " x ", " y "`nTudo pronto! Aperte F1 ou F2 para executar."
        proximoPonto := 5
    }
    else {
        ToolTip "Os 4 pontos já estão salvos.`nAperte F8 para resetar."
    }

    SetTimer () => ToolTip(), -1500
}

; F1 executa a sequência para apostar no time 1
F1::{
    global time1, time2, coordenadaValor, apostar, valor  

    if !IsObject(time1) || !IsObject(time2) || !IsObject(coordenadaValor) || !IsObject(apostar) {
        MsgBox "Você ainda não salvou os 4 pontos.`nUse F7 para marcar ponto 1, ponto 2, ponto 3 e ponto 4."
        return
    }

    ; 1 Selecione o time 1
    Click time1[1], time1[2]
    Sleep 400

    ; 2 clique para alterar o valor da aposta
    Click coordenadaValor[1], coordenadaValor[2]
    Sleep 50

    ; digita o valor da aposta
    SendText valor
    Sleep 100

    ; 1 faça a aposta
    Click apostar[1], apostar[2]
}

; F2 executa a sequência para apostar no time 2
F2::{
    global time1, time2, valor, apostar, coordenadaValor

    if !IsObject(time1) || !IsObject(time2) || !IsObject(coordenadaValor) || !IsObject(apostar) {
        MsgBox "Você ainda não salvou os 4 pontos.`nUse F7 para marcar ponto 1, ponto 2, ponto 3 e ponto 4."
        return
    }

    ; 1 Selecione o time 2
    Click time2[1], time2[2]
    Sleep 400

    ; 2 clique para alterar o valor da aposta
    Click coordenadaValor[1], coordenadaValor[2]
    Sleep 50

    ; digita o valor da aposta
    SendText valor
    Sleep 100

    ; 1 faça a aposta
    Click apostar[1], apostar[2]
}

; F8 reseta as coordenadas
F8::{
    global time1, time2, coordenadaValor, apostar, proximoPonto

    time1 := ""
    time2 := ""
    coordenadaValor := ""
    apostar := ""
    proximoPonto := 1

    ToolTip "Coordenadas resetadas.`nUse F7 para marcar novamente."
    SetTimer () => ToolTip(), -1500
}

; F9 mostra as coordenadas salvas
F9::{
    global time1, time2, coordenadaValor, apostar

    texto := "Coordenadas salvas:`n`n"
    texto .= "Time 1: " . MostrarPonto(time1) . "`n"
    texto .= "Time 2: " . MostrarPonto(time2) . "`n"
    texto .= "Valor: " . MostrarPonto(coordenadaValor) . "`n"
    texto .= "Apostar: " . MostrarPonto(apostar)

    MsgBox texto
}

; ESC fecha o script
Esc::ExitApp

MostrarPonto(ponto) {
    if IsObject(ponto)
        return ponto[1] ", " ponto[2]
    else
        return "não definido"
}