;COMBINED1
.MODEL SMALL
PRINT_MSG MACRO MSG
MOV AH, 9
LEA DX, MSG
INT 21H
ENDM
NEXT_LINE MACRO
MOV AH, 2
MOV DL, 13
INT 21H
MOV DL, 10
INT 21H
ENDM
INPUT_1DIGIT MACRO NUM
MOV AH, 1
INT 21H
SUB AL, 48
ENDM
INPUT_2DIGIT MACRO NUM
MOV AH, 1
INT 21H
SUB AL, 48
MOV AH, 0
MOV BL, 10
MUL BL
MOV BL, AL
MOV AH, 1
INT 21H
SUB AL, 48
ADD BL, AL
MOV NUM, BL
ENDM
INPUT_4DIGIT MACRO NUM
MOV AH, 1
INT 21H
SUB AL, 48
MOV AH, 0
MOV Bx, 1000
MUL Bx
mov BX,AX
MOV AH, 1
INT 21H
SUB AL, 48
MOV AH, 0
MOV cx, 100
MUL cx
add bx,AX
MOV AH, 1
INT 21H
SUB AL, 48
MOV AH, 0
MOV cx, 10
MUL cx
add bx,AX
MOV AH, 1
INT 21H
SUB AL, 48
MOV AH, 0
add bx,AX
ENDM
PRINT_DIGIT1 MACRO NUM ;USED REGISTER AH, DL
MOV AH, 2
MOV DL, NUM
66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 91 92 93 94 95 96 97 98 99 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 ADD DL, 48
INT 21H
ENDM
PRINT_DIGIT2 MACRO NUM
MOV AH, 0
MOV AL, NUM
MOV BL, 10
DIV BL
MOV BL, AH
MOV AH, 2
MOV DL, AL
ADD DL, 48
INT 21H
MOV NUM, BL
ENDM
PRINT_DIGIT3 MACRO NUM
MOV DX, 0
MOV AX, NUM
MOV BX, 100
DIV BX
MOV BX, DX
MOV AH, 2
MOV DL, AL
ADD DL, 48
INT 21H
MOV NUM, BX
ENDM
PRINT_DIGIT4 MACRO NUM
MOV DX, 0
MOV AX, NUM
MOV BX, 1000
DIV BX
MOV BX, DX
MOV AH, 2
MOV DL, AL
ADD DL, 48
INT 21H
MOV NUM, BX
ENDM
;moriom print 4
PRINT_DIGIT_4 MACRO NUM
mov ax,num
mov bl,100
div bl
mov ch,ah
mov ah,0
mov bl,10
div bl
mov cl,ah
mov dl,al
add dl,48
mov ah,2
int 21h
mov dl,cl
add dl,48
mov ah,2
int 21h
mov ax,0
mov al,ch
mov bl,10
div bl
mov cl,ah
mov dl,al
add dl,48
mov ah,2
int 21h
mov dl,cl
add dl,48
mov ah,2
int 21h
ENDM
.STACK 100H
.DATA
; declare variables here
;ACC_ID DB 00,01,02,03,04
;ACC_PASS DB 00,11,22,33,44
;ACC_BALANCE DW 2000, 3000, 1000,400,600
;ACC_TYPE DB 0,0,1,0,1
;ACCOUNT CREATION and deposite VARIABLE
acc_crt_msgTitle db "==== BANK SYSTEM ====$"
acc_crt_mas1 db "1. Create New Account$"
acc_crt_mas2 db "2. Login$"
acc_crt_mas3 db "Enter your choice:$"
acc_crt_account_type db "--Please select account type--$"
acc_crt_mas4 db "1. Savings Account$"
acc_crt_mas5 db "2. Current Account$"
acc_crt_mas6 db "Enter your choice:$."
acc_crt_pass db "Enter a 2-digit password (01 to 99):$"
acc_crt_mas7 db "Account successfully created.$"
;acc_crt_mas8 db "Your Account Number is: $"
acc_crt_mas9 db "Please remember your account number and password.$"
acc_crt_mas10 db "Your Savings Account Number is $"
acc_crt_mas11 db "Your Current Account Number is $"
acc_crt_mas12 db "Initial Deposit (Minimum required amount is 50 Taka): $"
acc_crt_mas13 db "Initial amount is insufficient$"
acc_crt_mas14 db "Congratulations! Your account balance is :$"
acc_crt_mas15 db "Deposit amount: $"
acc_crt_mas16 db "Do you want to deposit money$"
acc_crt_mas17 db "1. Yes$"
acc_crt_mas18 db "2.No $"
acc_crt_mas19 db "Your money limit has been exceeded.$"
acc_crt_mas20 db "Your account balance is :$"
DIPO_SUCC DB 'DEPOSIT Successfull. $'
ACC_ID db 99 dup(00)
ACC_PASS db 99 dup(00)
ACC_BALANCE dw 99 dup(00)
acc_crt_password db 00
acc_crt_account dw 00
acc_crt_var dw 1
; LOG IN FEATURE VARIABLE
INT_ACCOUNT DB 0
INT_PIN DB 0
LOG_MSG DB '----- Login System -----$'
LOG_ID DB 'Enter Account ID (2 digits): $'
LOG_PIN DB 'Enter PIN: $'
LOG_OK DB 'Login Successful!!!$'
LOG_FAIL DB 'Wrong ID or PIN. Please try again.$'
LOG_LOCK DB 'Account Locked. $'
LOG_MSG2 DB "--- Account Information ---$"
LOG_MSG3 DB "Account ID: $"
LOG_ATYPE DB "Account Type: $"
LOG_ATYPE1 DB "Savings$"
LOG_ATYPE2 DB "Current$"
LOG_B DB "Balance: $"
LOG_D DB " DOLLER$"
FEATURE1 DB '1) Deposit$'
FEATURE2 DB '2) Withdraw$'
FEATURE3 DB '3) Transaction History$'
194 195 196 197 198 199 200 201 202 203 204 205 206 207 208 209 211 212 213 214 215 216 217 218 219 220 221 222 223 224 225 226 227 228 229 230 231 232 233 234 235 236 237 238 239 240 241 242 243 244 245 246 247 248 249 250 251 252 253 254 255 256 FEATURE4 DB '4) Logout$'
FEATURE5 DB 'Select one (1-4): $'
;Transiction history feature variable
hist_count dw 1
hist_amount dw 500 dup(?)
hist_name db 500 dup(?)
trans_msg1 db "<------Transection History------>$"
trans_msg2 db "Name------->amount$"
trans_msg3 db "Deposite---> +$"
trans_msg4 db "Withdraw---> -$"
;withdraw variable
WITH_LIMIT DW 5000
WITH_MSG1 DB "Withdraw amount: $"
WITH_MSG2 DB 'Insufficient Balance.$'
WITH_SUCC DB 'Withdrawal Successfull. $'
WITH_LIMIT_MSG DB "Withdrawal failed. Daily limit exceeded.$"
WITH_AMOUNT DW 0
.CODE
MAIN PROC
; initialize DS
MOV AX,@DATA
MOV DS,AX
; enter your code here
;ACCOUNT CREATION START
start:
PRINT_MSG acc_crt_msgTitle
NEXT_LINE
PRINT_MSG acc_crt_mas1
NEXT_LINE
PRINT_MSG acc_crt_mas2
NEXT_LINE
PRINT_MSG acc_crt_mas3
INPUT_1DIGIT al
CMP al, 1
je creat_acc
jne FEA_LOGIN
creat_acc:
NEXT_LINE
PRINT_MSG acc_crt_account_type
NEXT_LINE
PRINT_MSG acc_crt_mas4
NEXT_LINE
PRINT_MSG acc_crt_mas5
NEXT_LINE
PRINT_MSG acc_crt_mas6
INPUT_1DIGIT al
cmp al,1
je sav
jne curr
sav:
NEXT_LINE
PRINT_MSG acc_crt_pass
INPUT_2DIGIT al
mov acc_crt_password,al
mov si, acc_crt_var
mov ACC_PASS[si],al
mov bx, si
mov bh,0
mov ACC_ID[si] ,bl
NEXT_LINE
PRINT_MSG acc_crt_mas7
NEXT_LINE
PRINT_MSG acc_crt_mas10
jmp acc_num
258 259 260 261 262 263 264 265 266 267 268 269 270 271 272 273 274 275 276 277 278 279 280 281 282 283 284 285 286 287 288 289 290 291 292 293 294 295 296 297 298 299 300 301 302 303 304 305 306 307 308 309 310 311 312 313 314 315 316 317 318 319 320 curr:
NEXT_LINE
PRINT_MSG acc_crt_pass
INPUT_2DIGIT al
mov acc_crt_password,al
mov si, acc_crt_var
mov ACC_PASS[si],al
mov bx, si
mov bh,0
mov ACC_ID[si] ,bl
NEXT_LINE
PRINT_MSG acc_crt_mas7
NEXT_LINE
PRINT_MSG acc_crt_mas11
jmp acc_num
acc_num:
;PRINT_DIGIT1 cl
PRINT_DIGIT2 bl
PRINT_DIGIT1 bl
NEXT_LINE
PRINT_MSG acc_crt_mas9
NEXT_LINE
;jmp start
;ACCOUNT CREATION END
;intial deposite start
initial:
NEXT_LINE
PRINT_MSG acc_crt_mas12
INPUT_2DIGIT al
mov bl,al
cmp bl,50
jl insuf
mov bh,0
mov ax,si
mov cl,2
mul cl
mov si,ax
mov ACC_BALANCE[si],bx
NEXT_LINE
PRINT_MSG acc_crt_mas14
mov bx,ACC_BALANCE[si]
mov bh,0
PRINT_DIGIT2 bl
PRINT_DIGIT1 bl
inc acc_crt_var
NEXT_LINE
jmp start
insuf:
NEXT_LINE
PRINT_MSG acc_crt_mas13
;inc acc_crt_var kora lagbe na
NEXT_LINE
jmp initial:
;jmp LOG_SUCESS
;intial deposite end
;LOG IN FEATURE START
FEA_LOGIN:
NEXT_LINE
PRINT_MSG LOG_MSG
MOV CX, 3
LOG_WHILE:
NEXT_LINE
PRINT_MSG LOG_ID
INPUT_2DIGIT AL
322 323 324 325 326 327 328 329 330 331 332 333 334 335 336 337 338 339 340 341 342 343 344 345 346 347 348 349 350 351 352 353 354 355 356 357 358 359 360 361 362 363 364 365 366 367 368 369 370 371 372 373 374 375 376 377 378 379 380 381 382 383 384 MOV INT_ACCOUNT, AL
MOV AH, 0
MOV SI, AX
NEXT_LINE
PRINT_MSG LOG_PIN
INPUT_2DIGIT AL
MOV INT_PIN, AL
MOV BL, ACC_PASS[SI]
CMP AL, BL
JNE INFO_WRONG
MOV AL, INT_ACCOUNT
MOV BL, ACC_ID[SI]
CMP AL, BL
JNE INFO_WRONG
JMP INFO_CORRECT
INFO_WRONG:
MOV BL, 1
CMP CL, BL
JE LOG_END
NEXT_LINE
PRINT_MSG LOG_FAIL
LOOP LOG_WHILE
INFO_CORRECT:
NEXT_LINE
PRINT_MSG LOG_OK
JMP LOG_SUCESS
LOG_END:
NEXT_LINE
PRINT_MSG LOG_LOCK
JMP END
LOG_SUCESS:
NEXT_LINE
PRINT_MSG LOG_MSG2
NEXT_LINE
PRINT_MSG LOG_MSG3
MOV AL, INT_ACCOUNT
PRINT_DIGIT2 AL
PRINT_DIGIT1 AL
NEXT_LINE
;PRINT_MSG LOG_ATYPE
PRINT_MSG LOG_B
MOV AL, INT_ACCOUNT
MOV AH, 0
MOV BL, 2
MUL BL
MOV si, AX
MOV AX, ACC_BALANCE[si]
PRINT_DIGIT4 AX
PRINT_DIGIT3 AX
PRINT_DIGIT2 AL
PRINT_DIGIT1 AL
PRINT_MSG LOG_D
NEXT_LINE
PRINT_MSG FEATURE1
NEXT_LINE
PRINT_MSG FEATURE2
NEXT_LINE
PRINT_MSG FEATURE3
NEXT_LINE
PRINT_MSG FEATURE4
NEXT_LINE
PRINT_MSG FEATURE5
INPUT_1DIGIT AL
;SUB AL, 48
386 387 388 389 390 391 392 393 394 395 396 397 398 399 400 401 402 403 404 405 406 407 408 409 410 411 412 413 414 415 416 417 418 419 420 421 422 423 424 425 426 427 428 429 430 431 432 433 434 435 436 437 438 439 440 441 442 443 444 445 446 447 448 MOV BL, 1
CMP AL, BL
JE FEA_DEPOSITE
MOV BL, 2
CMP AL, BL
JE FEA_WITHDRAW
MOV BL, 3
CMP AL, BL
JE FEA_TRAN_HIST
MOV BL, 4
CMP AL, BL
JE END
;LOG IN FEATURE END
;intial deposite start
;intial deposite end
;DEPOSITE FEATURE SYART
FEA_DEPOSITE:
NEXT_LINE
PRINT_MSG acc_crt_mas15
INPUT_4DIGIT bx
NEXT_LINE
add ACC_BALANCE[si],bx
cmp ACC_BALANCE[si],9999
jg excess
;transiction history kichu part start
mov di,hist_count
mov hist_name[di],0
mov ax,hist_count
mov cx,2
mul cx
mov di,ax
mov hist_amount[di],bx
inc hist_count
;transiction history kichu part end
PRINT_MSG DIPO_SUCC
NEXT_LINE
PRINT_MSG acc_crt_mas20
PRINT_DIGIT_4 ACC_BALANCE[si]
jmp LOG_SUCESS
excess:
sub ACC_BALANCE[si],bx
PRINT_MSG acc_crt_mas19
jmp LOG_SUCESS
;DEPOSITE FEATURE END
FEA_WITHDRAW:
NEXT_LINE
PRINT_MSG WITH_MSG1
INPUT_4DIGIT BX
MOV AL, INT_ACCOUNT
MOV CL, 2
MUL CL
MOV SI, AX
MOV CX, ACC_BALANCE[SI]
CMP BX, CX
JG FEA_WITH_INFF
MOV AX, WITH_AMOUNT
ADD AX, BX
MOV DX, WITH_LIMIT
CMP AX, DX
JG FEA_WITH_LIMIT
ADD WITH_AMOUNT, BX
SUB CX, BX
MOV ACC_BALANCE[SI], CX
NEXT_LINE
450 451 452 453 454 455 456 457 458 459 460 461 462 463 464 465 466 467 468 469 470 471 472 473 474 475 476 477 478 479 480 481 482 483 484 485 486 487 488 489 490 491 492 493 494 495 496 497 498 499 500 501 502 503 504 505 506 507 PRINT_MSG WITH_SUCC
;TRANSACTION HISTORY START
MOV SI, hist_count
MOV hist_name[SI], 1
MOV AX, hist_count
MOV CX, 2
MUL CX
MOV SI, AX
MOV hist_amount[SI], BX
INC hist_count
JMP LOG_SUCESS
;TRANSACTION HISTORY END
FEA_WITH_INFF:
NEXT_LINE
PRINT_MSG WITH_MSG2
JMP LOG_SUCESS
FEA_WITH_LIMIT:
NEXT_LINE
PRINT_MSG WITH_LIMIT_MSG
jmp LOG_SUCESS
FEA_TRAN_HIST:
NEXT_LINE
PRINT_MSG trans_msg1
NEXT_LINE
PRINT_MSG trans_msg2
NEXT_LINE
MOV CX, hist_count
DEC CX
HIST_WHILE:
CMP CX, 0
JE LOG_SUCESS
MOV SI, CX
CMP hist_name[SI],0
JNE HIST_WITH
PRINT_MSG trans_msg3
JMP HIST_END
HIST_WITH:
PRINT_MSG trans_msg4
HIST_END:
MOV AX, CX
MOV BX, 2
MUL BX
MOV SI, AX
MOV BX,hist_amount[SI]
PRINT_DIGIT4 BX
PRINT_DIGIT3 BX
PRINT_DIGIT2 BL
PRINT_DIGIT1 BL
NEXT_LINE
DEC CX
JNE HIST_WHILE
JMP LOG_SUCESS
exit:
;exit to DOS
END:
MOV AX,4C00H
INT 21H
MAIN ENDP
END MAIN
