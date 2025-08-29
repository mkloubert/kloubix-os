; KloubiX OS - A self developed non-Linux operating system (https://github.com/mkloubert/kloubix-os)
; Copyright (C) 2025  Marcel Joachim Kloubert
; 
; This program is free software: you can redistribute it and/or modify
; it under the terms of the GNU General Public License as published by
; the Free Software Foundation, either version 3 of the License, or
; (at your option) any later version.
; 
; This program is distributed in the hope that it will be useful,
; but WITHOUT ANY WARRANTY; without even the implied warranty of
; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
; GNU General Public License for more details.
; 
; You should have received a copy of the GNU General Public License
; along with this program.  If not, see <https://www.gnu.org/licenses/>.


; boot/boot.asm
; Minimaler BIOS-Bootsektor, der "Hallo, Welt!" ausgibt und dann hängt.

BITS 16
ORG 0x7C00

start:
    ; Segmente & Stack minimal initialisieren
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    mov si, msg

.print_loop:
    lodsb               ; AL = [DS:SI], SI++
    test al, al
    jz .done
    mov ah, 0x0E        ; BIOS TTY teletype
    mov bh, 0x00
    mov bl, 0x07        ; Hellgrau auf Schwarz
    int 0x10
    jmp .print_loop

.done:
.hang:
    jmp .hang           ; Endlosschleife

msg db "Hello, World!", 0

times 510-($-$$) db 0  ; mit Nullen auffüllen bis 510 Bytes
dw 0xAA55              ; Boot-Signatur
