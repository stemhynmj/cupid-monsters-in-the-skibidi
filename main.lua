local middle ={
  x = love.graphics.getWidth() / 2,
  y = love.graphics.getHeight() / 2,
}
local state = "title"
local wave =0
local wavechange =0
local monsteratio=2
local cannonsize = 2
local lives = 5
local frame = 0
local damage = 100
local mult = 5
local maxhealth =50
local time =5
local maxtime = 4
local timemult = 0.075
local score = 0
local monsternumber = 3
local circle ={
  bigr = 150,
  smallr =25,
  smallestr =10
}
local font = love.graphics.newFont(24)
local font2 = love.graphics.newFont(50)
local monsteroffset =0
local s = math.sin(math.rad(45))*(circle.bigr+circle.smallr)
local extended =circle.bigr + circle.smallr
local sextended =circle.bigr+ circle.smallestr
local current=0
local dir = {  'u',
  'ur',
  'r',
  'dr',
  'd',
  'dl',
  'l',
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
  end
}
local monsterframe = 0
local monsterprint = {
  
 r = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x+extended - monsteroffset, middle.y-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 d = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x - monsteroffset, middle.y+extended-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 l = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x-extended - monsteroffset, middle.y-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 u = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x - monsteroffset, middle.y-extended-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 dl = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x-s - monsteroffset, middle.y+s-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 dr = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x+s - monsteroffset, middle.y+s-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 ur = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x+s- monsteroffset, middle.y-s-monsteroffset, 0, monsteratio, monsteratio)
  end, 
 ul = function() love.graphics.draw(monsterimg.image, monsterimg.quads[monsterframe],  middle.x-s - monsteroffset, middle.y-s-monsteroffset, 0,monsteratio,monsteratio)  
  end
  

}
local keynumber = 0
local keypressed ={
    u=0,
  ur=0,
  r=0,
  dr=0,
  d=0,
  dl=0,
  l=0,
  ul=0
}

 
local monster=
{
  u=0,
  d=0,
  l=0,
  r=0,
  dl=0,
  dr=0,
  ur=0,
  ul=0
 }

function reset()
  for _,x in ipairs(dir) do 
    keypressed[x]= 0
    monster[x]=0
    -- state= "title"
  end
  lives = 5
  state = "title"
wave =0
wavechange =0
monsteratio=2
cannonsize = 2
lives = 5
frame = 0
damage = 100
mult = 5
maxhealth =50
time =5
maxtime = 4
timemult = 0.025
score = 0
monsternumber =3 
end
function love.load()
   cannon = { image = love.graphics.newImage("sprites/cannon.png"), quads = {}, fps = 8, time = 0 }
cannon.image:setFilter("nearest", "nearest")
for i = 0, 1 do
  cannon.quads[i + 1] = love.graphics.newQuad(i * 32, 0, 32, 32, cannon.image)
end
  -- sprites/monster.png: 2 frames of 32×32, 3 fps
 monsterimg = { image = love.graphics.newImage("sprites/monster.png"), quads = {}, fps = 3, time = 0 }
monsterimg.image:setFilter("nearest", "nearest")
for i = 0, 1 do
  monsterimg.quads[i + 1] = love.graphics.newQuad(i * 24, 0, 24, 24, monsterimg.image)
end
 monsteroffset = monsterimg.image:getHeight() * monsteratio /2
  love.graphics.setFont(font)
background = love.graphics.newImage("sprites/bg.png")
  background:setFilter("nearest","nearest")
-- in love.update(dt):
 gameover = love.graphics.newImage("sprites/gameover.png")
gameover:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled

-- in love.draw():
  state = "title"


end
  

function love.draw()
  if (state == "playing")
    then 
  -- sprites/cannon.png: 2 frames of 32×32, 8 fps
  
 
  -- love.graphics.clear(0.55, 0.5, 0.7)
    love.graphics.setColor(1, 1, 1)
   local sx = love.graphics.getWidth() / background:getWidth()
  
    local sy = love.graphics.getHeight() / background:getHeight()
  love.graphics.draw(background, 0,0,0,sx,sy)
  love.graphics.print("Score: " .. score, 450, 20)
   love.graphics.print("lives: " .. lives, 20, 20)
  
  love.graphics.setColor(1, 0.36, 0.6)
  -- love.graphics.love.graphics.setColor(0.1,0.5,0)
     love.graphics.print("Wave: " .. wave, 300, 520)
  love.graphics.setColor(0.16, 0.62, 0.56)

   love.graphics.circle("fill", middle.x, middle.y, circle.bigr, 8)
  love.graphics.setColor(1, 0.36, 0.6)
   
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
         monsterframe = math.floor(monsterimg.time * monsterimg.fps) % #monsterimg.quads + 1
  
    for _,d in ipairs(dir) do
    if (monster[d] > 0) then
            love.graphics.setColor(1,1,1)

      monsterprint[d]()
   
    else 
      love.graphics.setColor(0.5,0.5,1)
         commands[d]()
   
    end
  end
  love.graphics.setColor(1,1,1)
  -- in love.draw():
local cannonframe = math.floor(cannon.time * cannon.fps) % #cannon.quads + 1
    -- local scaleX = box.w / cannon:getWidth()
  -- local scaleY = box.h / cannon:getHeight()
  local cannonoffset = cannon.image:getHeight() /2

  local j = 0
  for _,d in ipairs(dir)do 
    if (keypressed[d]==1)then
      love.graphics.draw(cannon.image, cannon.quads[cannonframe], middle.x-cannonoffset +16, middle.y-cannonoffset+16,math.rad(45*j) , cannonsize, cannonsize, 16, 16)
    end
    j=j+1
  end
  
 

  
elseif state == "title" then
    love.graphics.setColor(1, 1, 1)
   local sx = love.graphics.getWidth() / background:getWidth()
  
    local sy = love.graphics.getHeight() / background:getHeight()
  love.graphics.draw(background, 0,0,0,sx,sy)
      love.graphics.setFont(font2)
        love.graphics.setColor(1, 1, 1)

      love.graphics.print("->Welcome to the game,\nPress R key to start\n->Hold arrow keys \nor awsd to fire cannon", middle.x-250, middle.y-100 )
    -- love.graphics.print

elseif state == "gameover" then
    love.graphics.setColor(1, 1, 1)
   local sx = love.graphics.getWidth() / background:getWidth()
  
    local sy = love.graphics.getHeight() / background:getHeight()
  love.graphics.draw(background, 0,0,0,sx,sy)
      love.graphics.setFont(font2)
    love.graphics.draw(gameover, 200, 100, 0, 4, 4) -- x, y, rotation, scale x, scale y

      love.graphics.print("GAME OVER, \nYour Score: " .. score .. "\nPress R key to restart", 100, middle.y )
    -- love.graphics.print
-- sprites/gameover.png: 71×9

-- in love.draw():


end
end
local last =0


function love.update(dt)
  if state == "playing" then
cannon.time = cannon.time + dt
  monsterimg.time = monsterimg.time + dt
  for _,i in pairs(keypressed) do
    keypressed[_]=0
  end

  time= time + dt
  ok = 0
  local tk = maxhealth / damage
  local lb = monsternumber * tk
  -- timemult = math.sqrt()
  if (time >= maxtime)then
    
    time = time - maxtime
            maxhealth= math.max(maxhealth-2, 2)
    maxtime= math.max( maxtime - timemult,1.2)
      ok =1
  else ok = 0
  end
  if (ok==1) then 
    wave = wave+1
    wavechange =1
  else 
    wavechage=0
  end
  if ( ok == 1 and wave %10 ==0 and monsternumber< 5) then monsternumber = monsternumber+1 end

  keys= {
    love.keyboard.isDown("right") or love.keyboard.isDown("d") ,
    love.keyboard.isDown("left") or love.keyboard.isDown("a") ,
    love.keyboard.isDown("up") or love.keyboard.isDown("w") ,
    love.keyboard.isDown("down") or love.keyboard.isDown("s") 
  }
 if(keys[1] and not keys[2] and not keys[3] and not keys[4])then
      keypressed.r=1
    
    if (monster.r >0) then
      monster.r= monster.r - damage *dt
      score = score + mult
  end end
 if(keys[1] and not keys[2] and  keys[3] and not keys[4])then
      keypressed.ur=1

    if (monster.ur >0) then
      monster.ur= monster. ur - damage *dt
      score = score + mult
  end end
 if(keys[1] and not keys[2] and not keys[3] and  keys[4])then
      keypressed.dr = 1

    if (monster.dr >0) then
      monster.dr= monster.dr - damage *dt
      score = score + mult
      end end
 if(not keys[1] and  keys[2] and not keys[3] and not keys[4])then
      keypressed.l = 1

    if (monster.l >0) then
      monster.l= monster.l - damage *dt
      score = score + mult
      end end
 if(not keys[1] and  keys[2] and  keys[3] and not keys[4])then
  keypressed.ul = 1

    if (monster.ul >0) then
      monster.ul= monster.ul - damage *dt
      score = score + mult
      
      end end
 if(not keys[1] and  keys[2] and not keys[3] and  keys[4])then
      keypressed.dl = 1

    if (monster.dl >0) then
      monster.dl= monster.dl - damage *dt
      score = score + mult
      end end
 if(not keys[1] and not keys[2] and  keys[3] and not keys[4])then
      keypressed.u =1 

    if (monster.u >0) then
      monster.u= monster.u - damage *dt
      score = score + mult
       end end
 if(not keys[1] and not keys[2] and not keys[3] and keys[4])then
          keypressed.d = 1
    if (monster.d >0) then
      monster.d= monster.d - damage *dt
      score = score + mult
      end end  
current = 0
  
if (ok == 1)then
for _, health in pairs(monster) do 
  if health > 0 then 
        monster[_] = 0
      lives = lives - 1
      end
end end
    if lives <=0 then state = "gameover" end
for _, health in pairs(monster) do 
  if health >0 then current= current +1 end
end

while (ok == 1 and current < monsternumber) do
      local rnd = dir[math.random(#dir)]
      if (monster[rnd] <= 0)then
        current = current +1 
        monster[rnd] = maxhealth
        end
    end


elseif state == "title" and love.keyboard.isDown("r") then
      state = "playing"
  elseif state == "gameover" and love.keyboard.isDown("r") then
      state = "playing"
      reset()
  end
end
  
