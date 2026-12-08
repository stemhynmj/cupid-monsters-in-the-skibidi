local middle ={
  x = love.graphics.getWidth() / 2,
  y = love.graphics.getHeight() / 2,
}
local damage = 3
local mult = 5
local maxhealth =100
local time =5
local score = 0
local circle ={
  bigr = 150,
  smallr =25,
  smallestr =10
}
local s = math.sin(math.rad(45))*(circle.bigr+circle.smallr)
local extended =circle.bigr + circle.smallr
local sextended =circle.bigr+ circle.smallestr
local current=0
local dir = {  'r',
  'd',
  'l',
  'u',
  'dl',
  'dr',
  'ur',
  'ul'
}
local commands = {
 r = function() love.graphics.circle("fill", middle.x+extended, middle.y, circle.smallestr)
  end, 
 d = function() love.graphics.circle("fill", middle.x, middle.y+extended,circle.smallestr)
  end, 
 l = function() love.graphics.circle("fill", middle.x-extended, middle.y,circle.smallestr)
  end, 
 u = function() love.graphics.circle("fill", middle.x, middle.y-extended,circle.smallestr)
  end, 
 dl = function() love.graphics.circle("fill", middle.x-s, middle.y+s,circle.smallestr)
  end, 
 dr = function() love.graphics.circle("fill", middle.x+s, middle.y+s,circle.smallestr)
  end, 
 ur = function() love.graphics.circle("fill", middle.x+s, middle.y-s,circle.smallestr)
  end, 
 ul = function() love.graphics.circle("fill", middle.x-s, middle.y-s,circle.smallestr)  
  end,
}
  
 
local monster=
{
  r=0,
  d=0,
  l=0,
  u=0,
  dl=0,
  dr=0,
  ur=0,
  ul=0,
 }

function love.draw()
  love.graphics.clear(0.55, 0.5, 0.7)
    love.graphics.setColor(1, 1, 1)
   love.graphics.print("Score: " .. score, 20, 20)

  love.graphics.setColor(1, 0.36, 0.6)
  -- love.graphics.love.graphics.setColor(0.1,0.5,0)
     love.graphics.print("times: " .. time, 150, 20)

   love.graphics.circle("fill", middle.x, middle.y, circle.bigr, 8)
   love.graphics.circle("fill", middle.x+extended, middle.y, circle.smallr) --r
   love.graphics.circle("fill", middle.x, middle.y+extended,circle.smallr) --d
   love.graphics.circle("fill", middle.x-extended, middle.y,circle.smallr) --l
   love.graphics.circle("fill", middle.x, middle.y-extended,circle.smallr) --u
   love.graphics.circle("fill", middle.x-s, middle.y+s,circle.smallr) --dl
   love.graphics.circle("fill", middle.x+s, middle.y+s,circle.smallr) --dr
   love.graphics.circle("fill", middle.x+s, middle.y-s,circle.smallr) --ur
   love.graphics.circle("fill", middle.x-s, middle.y-s,circle.smallr) --ul

    -- for _, d in ipairs(dir) do
    --   print(d, monster[d])
    -- end
  
    for _,d in ipairs(dir) do
    if (monster[d] > 0) then
      love.graphics.setColor(0.2,0.2,0.2)
      commands[d]()
    else 
      love.graphics.setColor(1,1,1)
      commands[d]()
    end
  end
  
  
end
local last =0


function love.update(dt)
  time= time + dt
  ok = 0
  if (time >=2)then
    time = time - 2
    ok =1
  else ok = 0
  end
  keys= {
    love.keyboard.isDown("right") or love.keyboard.isDown("d") ,
    love.keyboard.isDown("left") or love.keyboard.isDown("z") ,
    love.keyboard.isDown("up") or love.keyboard.isDown("w") ,
    love.keyboard.isDown("down") or love.keyboard.isDown("s") 
  }
 if(keys[1] and not keys[2] and not keys[3] and not keys[4])then
    if (monster.r >0) then
      monster.r= monster.r - damage
      score = score + mult
  end end
 if(keys[1] and not keys[2] and  keys[3] and not keys[4])then
    if (monster.ur >0) then
      monster.ur= monster. ur - damage
      score = score + mult

            
  end end
 if(keys[1] and not keys[2] and not keys[3] and  keys[4])then
    if (monster.dr >0) then
      monster.dr= monster.dr - damage
      score = score + mult
      
      end end
 if(not keys[1] and  keys[2] and not keys[3] and not keys[4])then
    if (monster.l >0) then
      monster.l= monster.l - damage
      score = score + mult
      
      end end
 if(not keys[1] and  keys[2] and  keys[3] and not keys[4])then
    if (monster.ul >0) then
      monster.ul= monster.ul - damage
      score = score + mult

      
      end end
 if(not keys[1] and  keys[2] and not keys[3] and  keys[4])then
    if (monster.dl >0) then
      monster.dl= monster.dl - damage
      score = score + mult
      
      end end
 if(not keys[1] and not keys[2] and  keys[3] and not keys[4])then
    if (monster.u >0) then
      monster.u= monster.u - damage
      score = score + mult
       end end
 if(not keys[1] and not keys[2] and not keys[3] and keys[4])then
    if (monster.d >0) then
      monster.d= monster.d - damage
      score = score + mult
      end end  
current = 0
for _, health in pairs(monster) do 
  if health >0 then current= current +1 end
end

if (ok == 1 and current <3)then
    for i =1,3 do
      local rnd = dir[math.random(#dir)]
      if (monster[rnd] <= 0)then
        current = current +1 
        monster[rnd] = maxhealth
        end
    end
end
end
