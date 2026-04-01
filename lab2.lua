math.randomseed(os.time())  -- инициализация генератора случайных чисел

-- проверка палиндрома
function is_palindrome(s)
    local len = #s
    for i = 1, math.floor(len/2) do
        if s:sub(i,i) ~= s:sub(len-i+1,len-i+1) then
            return false
        end
    end
    return true
end

-- случайный палиндром
function generate_palindrome(length)
    local half = math.floor((length + 1)/2)
    local s = ""
    local letters = "abcdefghijklmnopqrstuvwxyz"

    -- генерируем первую половину
    for i = 1, half do
        local idx = math.random(1, #letters)
        s = s .. letters:sub(idx, idx)
    end

    -- создаём отражённую вторую половину
    local second_half = s:sub(1, math.floor(length/2))
    second_half = second_half:reverse()
    return s .. second_half
end

-- консольное приложение
print("=== Консольное приложение: Палиндромы ===")

while true do
    print("\nВыберите действие:")
    print("1 - Сгенерировать палиндром случайной длины")
    print("2 - Проверить строку на палиндром")
    print("0 - Выйти")
    io.write("Ваш выбор: ")
    local choice = io.read()

    if choice == "1" then
        io.write("Введите длину палиндрома: ")
        local len = tonumber(io.read())
        if len and len > 0 then
            local p = generate_palindrome(len)
            print("Сгенерированный палиндром:", p)
            print("Проверка функции is_palindrome:", is_palindrome(p))
        else
            print("Ошибка: введите положительное число")
        end
    elseif choice == "2" then
        io.write("Введите строку для проверки: ")
        local s = io.read()
        print("Строка:", s, "является палиндромом?", is_palindrome(s))
    elseif choice == "0" then
        print("Выход")
        break
    else
        print("Некорректный выбор, попробуйте снова")
    end
end