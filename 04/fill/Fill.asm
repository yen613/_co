// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/04/fill/Fill.asm

// Runs an infinite loop that listens to the keyboard input.
// When a key is pressed (any key), the program blackens the screen
// by writing 'black' in every pixel;
// the screen should remain fully black as long as the key is pressed. 
// When no key is pressed, the program clears the screen
// by writing 'white' in every pixel;
// the screen should remain fully clear as long as no key is pressed.

(CHECK_KEYBOARD)
    // 讀取鍵盤輸入狀態
    @KBD
    D=M

    // 如果沒有按鍵 (D == 0)，跳至填白模式
    @WHITE
    D;JEQ

(BLACK)
    // 按下按鍵：設定填入顏色為黑 (全 1，在二補數中為 -1)
    @color
    M=-1
    @DRAW_INIT
    0;JMP

(WHITE)
    // 未按按鍵：設定填入顏色為白 (全 0)
    @color
    M=0

(DRAW_INIT)
    // 初始化指標：將當前螢幕填寫指標指到 SCREEN 開頭
    @SCREEN
    D=A
    @cur_addr
    M=D

(DRAW_LOOP)
    // 填入設定的顏色 (0 或 -1)
    @color
    D=M
    @cur_addr
    A=M
    M=D

    // 指標往下移一格 (cur_addr = cur_addr + 1)
    @cur_addr
    M=M+1

    // 檢查是否已填完整個螢幕 (螢幕範圍共 8192 個 word，即到 KBD 邊界)
    // 當 cur_addr == KBD 時，代表填圖完畢
    @cur_addr
    D=M
    @KBD
    D=D-A
    @DRAW_LOOP
    D;JNE

    // 重新回到最外層檢查鍵盤
    @CHECK_KEYBOARD
    0;JMP