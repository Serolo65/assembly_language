INCLUDE Irvine32.inc

.data

menu byte 0Dh, 0Ah,"Welcome to G10 Main MENU ", 0Dh, 0Ah
         byte "1. Hotel Booking", 0Dh, 0Ah
         byte "2. Restaurant Booking", 0Dh, 0Ah
         byte "3. Exit", 0Dh, 0Ah
         byte "4. Remove Booking Data", 0Dh, 0Ah
         byte "Enter your choice: ", 0

Hotel byte 0Dh, 0Ah, "Hotel Room Types", 0Dh, 0Ah
          byte "1. Single Room - 500", 0Dh, 0Ah
          byte "2. Double Room - 900", 0Dh, 0Ah
          byte "3. Suite - 1500", 0Dh, 0Ah
          byte "Enter your room choice: ", 0

meal byte 0Dh, 0Ah, "Meal Options", 0Dh, 0Ah
         byte "1. Breakfast - 150", 0Dh, 0Ah
         byte "2. Lunch - 250", 0Dh, 0Ah
         byte "3. Dinner - 400", 0Dh, 0Ah
         byte "Enter your meal choice: ", 0
removeMenu byte 0Dh,0Ah,"Remove Booking Menu", 0Dh,0Ah
           byte "1. Remove Hotel Booking Data", 0Dh,0Ah
           byte "2. Remove Meal Booking Data", 0Dh,0Ah
           byte "3. Remove All Booking Data", 0Dh,0Ah
           byte "Enter your choice to remove: ", 0

removedMsg byte 0Dh,0Ah,"Booking data removed successfully.", 0Dh,0Ah,0
discountMsg     byte 0Dh,0Ah, "Discount Applied (10%): Rs. ", 0
finalTotalMsg   byte 0Dh,0Ah, "Final Total after Discount: Rs. ", 0



askNights byte "Enter number of nights (1-30): ", 0
askMeals  byte "Enter number of meals (1-20): ", 0
askMore   byte "Do you want to book more? (y/n): ", 0

summaryHeader byte 0Dh, 0Ah, "----- Booking Summary for G10-----", 0
hotelMsg      byte 0Dh, 0Ah, "Total Hotel Booking: Rs. ", 0
mealMsg       byte 0Dh, 0Ah, "Total Meal Booking: Rs. ", 0
grandMsg      byte 0Dh, 0Ah, "Grand Total: Rs. ", 0

invalidInputMsg byte "Invalid input.please follow instructions ", 0Dh, 0Ah, 0


roomPrices dword 500, 900, 1500
mealPrices dword 150, 250, 400


hotelTotal dword 0
mealTotal  dword 0

.code

main PROC
    call Clrscr

mainLoop:
    mov edx, OFFSET menu
    call WriteString
    call ReadInt

    cmp eax, 1
    je callHotel
    cmp eax, 2
    je callMeal
    cmp eax, 3
    je callSummary
    cmp eax, 4
    je callRemove
    jmp mainLoop


callHotel:
    call HotelBooking
    jmp mainLoop

callMeal:
    call MealBooking
    jmp mainLoop
callRemove:
    call RemoveBooking
    jmp mainLoop

callSummary:
    call ShowSummary
    exit
main ENDP

HotelBooking PROC
    call Clrscr
    mov edx, OFFSET Hotel
    call WriteString

getRoomType:
    call ReadInt
    cmp eax, 1
    jb invalidHotel
    cmp eax, 3
    ja invalidHotel

    mov ebx, eax       ; room type index
    dec ebx
    mov eax, dword PTR roomPrices[ebx * 4]
    push eax           ; save room price

getNights:
    mov edx, OFFSET askNights
    call WriteString
    call ReadInt
    cmp eax, 1
    jb getNights
    cmp eax, 30
    ja getNights
    mov ecx, eax       ; nights

    pop ebx            ; room price
    mul ebx            ; eax = nights * price
    add hotelTotal, eax

askHotelMore:
    mov edx, OFFSET askMore
    call WriteString
    call ReadChar
    call Crlf
    cmp al, 'y'
    cmp al, 'Y'         ;just incase the user is unaware of CAPS LOCK
    je HotelBooking
    cmp al, 'n'
    cmp al,'N'           ;just incase the user is unaware of CAPS LOCK
    je retFromHotel
    jmp askHotelMore


invalidHotel:
    mov edx, OFFSET invalidInputMsg
    call WriteString
    jmp getRoomType

retFromHotel:
    ret
HotelBooking ENDP

MealBooking PROC
    call Clrscr
    mov edx, OFFSET meal
    call WriteString

getMealType:
    call ReadInt
    cmp eax, 1
    jb invalidMeal
    cmp eax, 3
    ja invalidMeal

    mov ebx, eax
    dec ebx
    mov eax, dword PTR mealPrices[ebx * 4]
    push eax

getMeals:
    mov edx, OFFSET askMeals
    call WriteString
    call ReadInt
    cmp eax, 1
    jb getMeals
    cmp eax, 20
    ja getMeals
    mov ecx, eax

    pop ebx
    mul ebx
    add mealTotal, eax

askMealMore:
    mov edx, OFFSET askMore
    call WriteString
    call ReadChar
    call Crlf
    cmp al, 'y'
    cmp al, 'Y'         ;just incase the user is unaware of CAPS LOCK
    je MealBooking
    cmp al, 'n'
    cmp al, 'N'         ;just incase the user is unaware of CAPS LOCK
    je retFromMeal
    jmp askMealMore

invalidMeal:
    mov edx, OFFSET invalidInputMsg
    call WriteString
    jmp getMealType

retFromMeal:
    ret
MealBooking ENDP

ShowSummary PROC
    call Clrscr
    mov edx, OFFSET summaryHeader
    call WriteString

    mov edx, OFFSET hotelMsg
    call WriteString
    mov eax, hotelTotal
    call WriteInt
    call Crlf

    mov edx, OFFSET mealMsg
    call WriteString
    mov eax, mealTotal
    call WriteInt
    call Crlf

     mov eax, hotelTotal
    add eax, mealTotal
    mov ebx, eax           
    cmp ebx, 5000
    jg applyDiscount
    
    mov edx, OFFSET grandMsg
    call WriteString
    mov eax, ebx
    call WriteInt
    call Crlf
    ret

    applyDiscount:
    
    mov eax, ebx
    mov edx, 0
    mov ecx, 10
    div ecx               

    mov edx, OFFSET discountMsg
    call WriteString
    call WriteInt
    call Crlf

    
    mov ecx, eax          
    mov eax, ebx         
    sub eax, ecx         

    mov edx, OFFSET finalTotalMsg
    call WriteString
    call WriteInt
    call Crlf
    ret
ShowSummary ENDP
RemoveBooking PROC
    call Clrscr
    mov edx, OFFSET removeMenu
    call WriteString
    call ReadInt

    cmp eax, 1
    je removeHotel

    cmp eax, 2
    je removeMeal

    cmp eax, 3
    je removeAll

    jmp RemoveBooking  ; invalid input, re-show menu

removeHotel:
    mov hotelTotal, 0
    jmp showRemoved

removeMeal:
    mov mealTotal, 0
    jmp showRemoved

removeAll:
    mov hotelTotal, 0
    mov mealTotal, 0

showRemoved:
    mov edx, OFFSET removedMsg
    call WriteString
    call Crlf
    ret
RemoveBooking ENDP


END main
