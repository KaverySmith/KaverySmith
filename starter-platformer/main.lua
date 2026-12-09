-- Sky Steps: AI-assisted learning starter, not original student work.
-- LÖVE 11.x; see README for controls and learning exercises.
local player, stars, won
local platforms = {{0,380,800,70},{130,310,140,18},{320,235,140,18},{520,160,140,18}}
local function reset()
  player = {x=30,y=350,w=24,h=30,vy=0,grounded=false}
  stars = {{x=185,y=280},{x=380,y=205},{x=580,y=130}}
  won=false
end
local function overlap(a,b)
  return a.x < b.x+b.w and a.x+a.w > b.x and a.y < b.y+b.h and a.y+a.h > b.y
end
function love.load()
  love.window.setMode(800,450)
  love.window.setTitle('Sky Steps | Learning Starter')
  reset()
end
function love.keypressed(key)
  if key=='r' then reset() end
  if (key=='space' or key=='up') and player.grounded and not won then
    player.vy=-430; player.grounded=false
  end
end
function love.update(dt)
  if won then return end
  dt=math.min(dt,1/30)
  local dx=0
  if love.keyboard.isDown('left','a') then dx=dx-220 end
  if love.keyboard.isDown('right','d') then dx=dx+220 end
  player.x=math.max(0,math.min(800-player.w,player.x+dx*dt))
  local previousBottom=player.y+player.h
  player.vy=player.vy+900*dt
  player.y=player.y+player.vy*dt
  player.grounded=false
  for _,p in ipairs(platforms) do
    local top=p[2]
    if player.vy>=0 and previousBottom<=top and player.y+player.h>=top and player.x+player.w>p[1] and player.x<p[1]+p[3] then
      player.y=top-player.h; player.vy=0; player.grounded=true
    end
  end
  for i=#stars,1,-1 do
    local s=stars[i]
    if overlap(player,{x=s.x-10,y=s.y-10,w=20,h=20}) then table.remove(stars,i) end
  end
  won=#stars==0
  if player.y>450 then reset() end
end
function love.draw()
  love.graphics.clear(.06,.09,.16)
  love.graphics.setColor(.2,.6,.7)
  for _,p in ipairs(platforms) do love.graphics.rectangle('fill',p[1],p[2],p[3],p[4],4,4) end
  love.graphics.setColor(1,.82,.25)
  for _,s in ipairs(stars) do love.graphics.circle('fill',s.x,s.y,10) end
  love.graphics.setColor(.7,.95,.85)
  love.graphics.rectangle('fill',player.x,player.y,player.w,player.h,5,5)
  love.graphics.setColor(1,1,1)
  love.graphics.print('SKY STEPS   |   Stars: '..(3-#stars)..'/3   |   Arrows/A/D + Space   |   R: Restart',18,18)
  if won then love.graphics.printf('All stars collected! Press R to play again.',0,85,800,'center') end
end
