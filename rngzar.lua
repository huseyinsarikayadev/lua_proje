print("Zar Oyunu Basliyor")

math.randomseed(os.time())

local botScore = 0
local userScore = 0

function RollDice()
    local die = math.random(1,6)
    return die
end

for i = 1,5
do
    print("Lutfen zar atmak icin 'zar' yaziniz")
    local sendMess = io.read()
    local input = "zar"

    while sendMess ~= input do
        print("Girilen parametre gecersiz. Tekrar deneyin")
        sendMess = io.read()
    end

    local userRoll = RollDice()
    local botRoll = RollDice()

    print("Kullanicinin Attigi Zar: " .. userRoll)
    print("Botun Attigi Zar: " .. botRoll)

    if botRoll > userRoll then
        botScore = botScore + 1
    elseif userRoll > botRoll then
        userScore = userScore + 1
    else
        print("Sayilar Esit")
    end
    print("Skor = Kullanici: " .. userScore .. " | Bot: " .. botScore)
end
if userScore > botScore then
    local fark = userScore - botScore
    print("Kullanici Su Kadar Farkla Kazandi: " .. fark)
elseif botScore > userScore then
    local fark = botScore - userScore
    print("Bot Su Kadar Farkla Kazandi: " .. fark)
else
    print("Skorlar esit kazanan yok")
end

