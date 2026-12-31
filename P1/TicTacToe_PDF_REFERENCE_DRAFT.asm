// Tic Tac Toe for Commodore 64
// Kick Assembler syntax
// Two player game - X and O take turns

.const SCREEN = $0400
.const COLOR_RAM = $d800
.const BORDER = $d020
.const BACKGROUND = $d021

.const WHITE = 1
.const RED = 2
.const CYAN = 3
.const PURPLE = 4
.const GREEN = 5
.const BLUE = 6
.const YELLOW = 7

.const KEY_W = 9
.const KEY_S = 41
.const KEY_A = 10
.const KEY_D = 18
.const KEY_SPACE = 60

* = $0801 "Basic Upstart"
BasicUpstart(start)

* = $0810 "Main Program"

start:
    jsr init_screen
    jsr init_board
    jsr draw_board

game_loop:
    jsr draw_cursor
    jsr get_input
    jsr check_win
    jsr check_draw
    jmp game_loop

//====================================
// Initialize screen
//====================================



init_screen:
    lda #BLUE
    sta BORDER
    lda #BLUE
    sta BACKGROUND

    // Clear screen
    ldx #0
clear_loop:
    lda #32
    sta SCREEN,x
    sta SCREEN+$100,x
    sta SCREEN+$200,x
    sta SCREEN+$300,x
    lda #WHITE
    sta COLOR_RAM,x
    sta COLOR_RAM+$100,x
    sta COLOR_RAM+$200,x
    sta COLOR_RAM+$300,x
    inx
    bne clear_loop

    // Print title
    ldx #0
title_loop:
    lda title_text,x
    beq title_done
    sta SCREEN+3,x
    lda #YELLOW
    sta COLOR_RAM+3,x
    inx
    jmp title_loop
title_done:

    // Print instructions
    ldx #0
instr_loop:
    lda instr_text,x
    beq instr_done
    sta SCREEN+80,x
    lda #CYAN
    sta COLOR_RAM+80,x
    inx
    jmp instr_loop
instr_done:
    rts



//====================================
// Initialize game board
//====================================
init_board:
    lda #0
    sta current_player // 0 = X, 1 = O
    sta cursor_x
    sta cursor_y
    sta game_over

    // Clear board data (9 cells)
    ldx #8
clear_board:
    lda #0
    sta board,x
    dex
    bpl clear_board
    rts

//====================================
// Draw the game board
//====================================
draw_board:
    // Draw grid at row 7
    // Horizontal lines
    ldx #0
hline1:
    lda #67 // horizontal line char
    sta SCREEN+267+14+x
    sta SCREEN+347+14+x
    inx
    cpx #11
    bne hline1

    // Vertical lines
    ldy #0
vline_loop:
    lda #66 // vertical line char
    sta SCREEN+187+17,y
    sta SCREEN+187+21,y
    sta SCREEN+227+17,y
    sta SCREEN+227+21,y
    sta SCREEN+267+17,y
    sta SCREEN+267+21,y
    sta SCREEN+307+17,y



    sta SCREEN+307+21,y
    sta SCREEN+347+17,y
    sta SCREEN+347+21,y
    sta SCREEN+387+17,y
    sta SCREEN+387+21,y
    iny
    cpy #1
    bne vline_loop

    // Draw board cells
    ldx #0
draw_cells:
    txa
    pha
    jsr draw_cell
    pla
    tax
    inx
    cpx #9
    bne draw_cells
    rts

//====================================
// Draw a single cell
// X register = cell index (0-8)
//====================================
draw_cell:
    // Calculate screen position
    txa
    pha

    // Get row (cell / 3)
    lda #0
    sta temp
    pla
    pha
div3_loop:
    sec
    sbc #3
    bcc div3_done
    inc temp
    jmp div3_loop
div3_done:
    lda temp
    sta temp_y // row




    // Get column (cell % 3)
    pla
    pha
    ldx #0
mod3_loop:
    sec
    sbc #3
    bcc mod3_done
    jmp mod3_loop
mod3_done:
    adc #3
    sta temp_x // column

    // Calculate screen offset
    // base = 187 + 14 + (row * 80) + (col * 4)
    lda #<(SCREEN+187+14)
    sta screen_ptr
    lda #>(SCREEN+187+14)
    sta screen_ptr+1

    // Add row offset (row * 80)
    lda temp_y
    beq skip_row
    tax
row_offset:
    lda screen_ptr
    clc
    adc #80
    sta screen_ptr
    lda screen_ptr+1
    adc #0
    sta screen_ptr+1
    dex
    bne row_offset
skip_row:

    // Add column offset (col * 4)
    lda temp_x
    asl
    asl
    clc
    adc screen_ptr
    sta screen_ptr
    lda screen_ptr+1
    adc #0
    sta screen_ptr+1



    // Get cell value
    pla
    tax
    lda board,x

    cmp #1 // X
    beq draw_x
    cmp #2 // O
    beq draw_o
    rts // Empty cell

draw_x:
    ldy #0
    lda #88 // 'X'
    sta (screen_ptr),y

    // Calculate color address
    lda screen_ptr
    sec
    sbc #<SCREEN
    clc
    adc #<COLOR_RAM
    sta color_ptr
    lda screen_ptr+1
    sbc #>SCREEN
    adc #>COLOR_RAM
    sta color_ptr+1

    lda #RED
    sta (color_ptr),y
    rts

draw_o:
    ldy #0
    lda #79 // 'O'
    sta (screen_ptr),y

    // Calculate color address
    lda screen_ptr
    sec
    sbc #<SCREEN
    clc
    adc #<COLOR_RAM
    sta color_ptr
    lda screen_ptr+1



    sbc #>SCREEN
    adc #>COLOR_RAM
    sta color_ptr+1

    lda #GREEN
    sta (color_ptr),y
    rts

//====================================
// Draw cursor
//====================================
draw_cursor:
    lda game_over
    bne no_cursor

    // Calculate screen position for cursor
    lda #<(SCREEN+187+14)
    sta screen_ptr
    lda #>(SCREEN+187+14)
    sta screen_ptr+1

    // Add row offset
    lda cursor_y
    beq skip_cur_row
    tax
cur_row_offset:
    lda screen_ptr
    clc
    adc #80
    sta screen_ptr
    lda screen_ptr+1
    adc #0
    sta screen_ptr+1
    dex
    bne cur_row_offset
skip_cur_row:

    // Add column offset
    lda cursor_x
    asl
    asl
    clc
    adc screen_ptr
    sta screen_ptr
    lda screen_ptr+1
    adc #0



    sta screen_ptr+1

    // Calculate color address
    lda screen_ptr
    sec
    sbc #<SCREEN
    clc
    adc #<COLOR_RAM
    sta color_ptr
    lda screen_ptr+1
    sbc #>SCREEN
    adc #>COLOR_RAM
    sta color_ptr+1

    // Blink cursor
    lda $d012
    and #$20
    beq cursor_dim

    ldy #0
    lda #YELLOW
    sta (color_ptr),y
    rts

cursor_dim:
    ldy #0
    lda #WHITE
    sta (color_ptr),y
no_cursor:
    rts

//====================================
// Get keyboard input
//====================================
get_input:
    lda game_over
    bne wait_restart

    jsr $ffe4 // GETIN
    beq no_key

    cmp #KEY_W
    beq move_up
    cmp #KEY_S
    beq move_down
    cmp #KEY_A



    beq move_left
    cmp #KEY_D
    beq move_right
    cmp #KEY_SPACE
    beq place_mark

no_key:
    rts

wait_restart:
    jsr $ffe4
    beq no_key
    cmp #KEY_SPACE
    beq restart_game
    rts

restart_game:
    jsr init_board
    jsr draw_board
    rts

move_up:
    lda cursor_y
    beq no_key
    dec cursor_y
    jsr wait_key_release
    rts

move_down:
    lda cursor_y
    cmp #2
    beq no_key
    inc cursor_y
    jsr wait_key_release
    rts

move_left:
    lda cursor_x
    beq no_key
    dec cursor_x
    jsr wait_key_release
    rts

move_right:
    lda cursor_x
    cmp #2



    beq no_key
    inc cursor_x
    jsr wait_key_release
    rts

place_mark:
    // Calculate cell index
    lda cursor_y
    sta temp
    asl
    clc
    adc temp // y * 3
    clc
    adc cursor_x
    tax

    // Check if cell is empty
    lda board,x
    bne occupied

    // Place mark
    lda current_player
    clc
    adc #1
    sta board,x

    // Draw the mark
    txa
    pha
    jsr draw_cell
    pla

    // Switch player
    lda current_player
    eor #1
    sta current_player

    jsr wait_key_release

occupied:
    rts

wait_key_release:
    jsr $ffe4
    bne wait_key_release
    rts



//====================================
// Check for winner
//====================================
check_win:
    lda game_over
    bne skip_check

    ldx #0
check_loop:
    lda win_patterns,x
    cmp #$ff
    beq skip_check

    tay
    lda board,y
    beq next_pattern   // Empty cell
    sta temp

    inx
    lda win_patterns,x
    tay
    lda board,y
    cmp temp
    bne next_pattern

    inx
    lda win_patterns,x
    tay
    lda board,y
    cmp temp
    bne next_pattern

    // Winner found!
    jsr display_winner
    lda #1
    sta game_over
    rts

next_pattern:
    inx
    inx
    inx
    jmp check_loop

skip_check:



    rts

//====================================
// Check for draw
//====================================
check_draw:
    lda game_over
    bne skip_draw

    ldx #8
check_draw_loop:
    lda board,x
    beq skip_draw // Found empty cell
    dex
    bpl check_draw_loop

    // Board is full - draw
    jsr display_draw
    lda #1
    sta game_over

skip_draw:
    rts

//====================================
// Display winner message
//====================================
display_winner:
    ldx #0
win_msg_loop:
    lda win_msg,x
    beq win_msg_done
    sta SCREEN+560,x
    lda #YELLOW
    sta COLOR_RAM+560,x
    inx
    jmp win_msg_loop
win_msg_done:

    // Display which player won
    lda current_player
    eor #1 // Get previous player
    clc
    adc #1
    cmp #1
    beq winner_x



    lda #79 // 'O'
    sta SCREEN+567
    lda #GREEN
    sta COLOR_RAM+567
    rts

winner_x:
    lda #88 // 'X'
    sta SCREEN+567
    lda #RED
    sta COLOR_RAM+567
    rts

//====================================
// Display draw message
//====================================
display_draw:
    ldx #0
draw_msg_loop:
    lda draw_msg,x
    beq draw_msg_done
    sta SCREEN+560,x
    lda #YELLOW
    sta COLOR_RAM+560,x
    inx
    jmp draw_msg_loop
draw_msg_done:
    rts

//====================================
// Data
//====================================
title_text:
    .text "tic tac toe"
    .byte 0

instr_text:
    .text "wasd-move space-place"
    .byte 0

win_msg:
    .text "player   wins! space-restart"
    .byte 0

draw_msg:



    .text "draw! space to restart"
    .byte 0

// Win patterns (8 possible winning lines)
win_patterns:
    .byte 0,1,2 // Top row
    .byte 3,4,5 // Middle row
    .byte 6,7,8 // Bottom row
    .byte 0,3,6 // Left column
    .byte 1,4,7 // Middle column
    .byte 2,5,8 // Right column
    .byte 0,4,8 // Diagonal \
    .byte 2,4,6 // Diagonal /
    .byte $ff    // End marker

// Variables
board:
    .byte 0,0,0,0,0,0,0,0,0

current_player:
    .byte 0

cursor_x:
    .byte 0

cursor_y:
    .byte 0

game_over:
    .byte 0

temp:
    .byte 0

temp_x:
    .byte 0

temp_y:
    .byte 0

screen_ptr:
    .word 0

color_ptr:
    .word 0
