math.randomseed(os.time())
local player = {name ="Oyuncu", hp = 100, maxHP = 100, minDamage = 5, maxDamage = 10, critChance = 100 / 5, critMultiplier = 2, dodgeChance = 100 / 4}
local enemy =  {name ="Dusman", hp = 100, maxHP = 100, minDamage = 5, maxDamage = 10, critChance = 100 / 5, critMultiplier = 2, dodgeChance = 100 / 4}

function Attack(attacker, target)
    local damage = math.random(attacker.minDamage, attacker.maxDamage)
    local critNumber = math.random(1,100)
    local dodgeNumber = math.random(1,100)
    if dodgeNumber <= target.dodgeChance then
        damage = 0
        print("\27[35m***MISS***\27[0m")
    else
        if critNumber <= attacker.critChance then
            damage = damage * attacker.critMultiplier
            print("\27[35m***CRIT***\27[0m")
        end
    end
    target.hp = target.hp - damage
    print(attacker.name .. " " .. damage .. " Hasar verdi! " .. target.name .. " HP: " .. target.hp)
end
function PowerStrike(attacker, target)
    print("\27[31mPower Strike kullanildi! Hasar ve Kritik sansi 2 katina cikarildi!\27[0m")
    local damage = math.random(attacker.minDamage, attacker.maxDamage)
    local damBuff = damage * 2
    local critBuff = attacker.critChance * 2
    if critBuff > 100 then 
        critBuff = 100 
    end
    local critNumber = math.random(1,100)
    local dodgeNumber = math.random(1,100)
    if dodgeNumber <= target.dodgeChance then
        damBuff = 0
        print("\27[35m***MISS***\27[0m")
    else
        if critNumber <= critBuff then
            damBuff = damBuff * attacker.critMultiplier
            print("\27[35m***CRIT***\27[0m")
        end
    end
    target.hp = target.hp - damBuff
    print(attacker.name .. " " .. damBuff .. " Hasar verdi! " .. target.name .. " HP: " .. target.hp)

end
function Heal(target)
    local healing = 25
    target.hp = target.hp + healing
    if target.hp > target.maxHP then
        target.hp = target.maxHP        
    end
    print("\27[32mKendinize '+25' Can Bastiniz Yeni Caniniz:" .. target.hp .. "\27[0m")
end
function IsAlive(entity) 
    return entity.hp > 0
end

while IsAlive(player) and IsAlive(enemy) do
    print("\27[33mSkill Seciniz... | Mevcut Skiller: \27[31m'Power Strike' \27[32m'Heal' \27[0m| Normal Saldiri istiyorsaniz \27[30m'Attack' \27[0m")
    while true do
        local input = io.read()
        if input == "Power Strike" then
            PowerStrike(player, enemy)
            break
        elseif input == "Heal" then
            Heal(player)
            break
        elseif input == "Attack" then
            Attack(player,enemy)
            break
        else
            print("\27[34mGecersiz Komut Lutfen Tekrar Deneyiniz...\27[0m")
        end
    end
    if not IsAlive(enemy) then break end 
    Attack(enemy,player)
end

if IsAlive(player) then
    print("\27[32mOyuncu Kazandi!\27[0m")
else 
    print("\27[31mDusman Kazandi!\27[0m")
end