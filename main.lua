---@diagnostic disable: unnecessary-if, assign-type-mismatch
ball = {}
player1 = {}
player2 = {}

debug = {}

scores = {}
largeFont = love.graphics.newFont(32)
middleLine = {}
screenWidth = love.graphics.getWidth()
screenHeight = love.graphics.getHeight()
isGameStarted = false


local lastKey = "None"
function love.load()
    


    initializeBallValues()
    initializePlayer1()
    initializePlayer2()
    initializeDebug()
    initializeMiddleline()
    initializeScores()
    
    
    
        
    
end

function love.update(dt) 
    function love.update(dt) 
    
    if isGameStarted then
        checkForScores()
        constrainPaddles()
        movePlayer1(dt)
        movePlayer2(dt)
        ballMoving(dt)
        constrainBall(dt)
        collosionRightPaddle()
        collosionLeftPaddle()
    end
end
end

    
    



function love.draw()
    
    drawMiddleLine()
    
   
    drawBall()
    drawRightPlayer()
    drawLeftPlayer()

    
    love.graphics.setFont(largeFont)
    love.graphics.print(scores.player1Score, scores.player1x, scores.player1y)
    love.graphics.print(scores.player2Score, scores.player2x, scores.player2y)
    
    --
    if not isGameStarted then
        
        love.graphics.printf("PRESS SPACE TO START", 0, (screenHeight / 2) - 100, screenWidth, "center")
    end

    -- Debugging info
    love.graphics.print("Speed: " .. ball.speed, 300, 300)
end




function printMidlleLineY()
    love.graphics.print(debug.y, 200, 340)
    
end

function drawMiddleLine()
    love.graphics.rectangle("fill", middleLine.x, middleLine.y, middleLine.width, middleLine.height)
    
end

function drawLeftPlayer()
    love.graphics.rectangle("fill", player2.x, player2.y, player2.width, player2.height)
end

function drawBall()
    love.graphics.circle("fill", ball.x, ball.y, ball.radius)
end

function drawRightPlayer()
    love.graphics.rectangle("fill", player1.x, player1.y, player1.width, player1.height)
    
end

function initializeBallValues()
    ball.x = screenWidth / 2
    ball.y = screenHeight / 2
    ball.radius = 20
    ball.speed = 400
    ball.directionY = 1
    ball.directionX = 1
    
end

function initializePlayer1()
    player1.x = screenWidth -100
    player1.y = 300
    player1.width = 10
    player1.height = 200
    player1.speed = 500
end
function initializePlayer2()
    player2.x = 100
    player2.y = 300
    player2.width = 10
    player2.height = 200
    player2.speed = 500
end

function initializeDebug()
    debug.y = 0
    debug.x = 0
    debug.speed = 300
    
end

function initializeMiddleline()
    middleLine.x = screenWidth/2 -20
    middleLine.y = 0
    middleLine.width = 10
    middleLine.height = 2000
    
end


function initializeScores()
    scores.player1x = (screenWidth /2) /2 -50
    scores.player1y = 50
    scores.player1Score = 0

    scores.player2x = screenWidth /2 + (screenWidth /2) /2 -50
    scores.player2y = 50
    scores.player2Score = 0
    
end
function checkForScores()
    ---@diagnostic disable-next-line: unnecessary-if
    if ball.x < 0 then
        scores.player2Score = scores.player2Score + 1
        resetBall() -- You need to move the ball back to the middle!
    elseif ball.x > screenWidth then
        scores.player1Score = scores.player1Score + 1
        resetBall()
    end
end

-- Add this new function to put the ball back in play
function resetBall()
    ball.x = screenWidth / 2
    ball.y = screenHeight / 2
    
    -- Random Horizontal: 1 (Right) or -1 (Left)
    ball.directionX = math.random(0, 1) * 2 - 1
    
    -- Random Vertical: 1 (Down) or -1 (Up)
    ball.directionY = math.random(0, 1) * 2 - 1
    ball.speed = 400 -- Reset speed to original
end

function movePlayer1(dt)
    if love.keyboard.isDown("up") then
        player1.y = player1.y - player1.speed * dt
    elseif love.keyboard.isDown("down") then
        player1.y = player1.y + player1.speed * dt
    end
end

function movePlayer2(dt)
    if love.keyboard.isDown("w") then
        player2.y = player2.y - player2.speed * dt
    elseif love.keyboard.isDown("s") then
        player2.y = player2.y + player2.speed * dt
    end
end

function constrainPaddles()
    -- Player 1 bounds
    if player1.y < 0 then player1.y = 0 end
    if player1.y > screenHeight - player1.height then
        player1.y = screenHeight - player1.height
    end

    -- Player 2 bounds
    if player2.y < 0 then player2.y = 0 end
    if player2.y > screenHeight - player2.height then
        player2.y = screenHeight - player2.height
    end
end

function moveBallDebug(dt)
    if love.keyboard.isDown("w") then
        ball.y = ball.y - ball.speed * dt
    elseif love.keyboard.isDown("s") then
        ball.y = ball.y + ball.speed * dt
    end

    if love.keyboard.isDown("a") then
        ball.x = ball.x - ball.speed * dt
    elseif love.keyboard.isDown("d") then
        ball.x = ball.x + ball.speed * dt
    end
end


function ballMoving(dt)
    -- Multiply by direction so it can go UP (-1) or DOWN (1)
    -- Multiply by direction so it can go LEFT (-1) or RIGHT (1)
    ball.x = math.floor(ball.x + (ball.speed * ball.directionX * dt))
    ball.y = math.floor(ball.y + (ball.speed * ball.directionY * dt))
end
function constrainBall(dt)
    -- 1. Collision with TOP
    if ball.y < 0 then
        ball.y = 0 -- Reset position so it doesn't get stuck
        ball.directionY = 1 -- Tell it to start moving DOWN
    end

    -- 2. Collision with BOTTOM
    -- Subtract ball.radius or ball.height to keep it perfectly on screen
    if ball.y > screenHeight then
        ball.y = screenHeight
        ball.directionY = -1 -- Tell it to start moving UP
    end
end


function love.keypressed(key)
    -- This 'key' variable is a string like "w", "space", or "f11"
    lastKey = key
    if key == "space" then
        resetBall()
        ball.speed = 400 -- Reset speed to original if you want
    end
end

function printLastkey()
    love.graphics.print("Last Key: " .. lastKey, 200, 360)

    
end

function printBallSpeed()
    love.graphics.print("Ball Speed: " .. ball.speed, 200, 380)

    
end


function collosionRightPaddle()
    -- Add the radius so the ball's FRONT edge triggers the bounce
    if ball.x + ball.radius > player1.x and 
       ball.y > player1.y and 
       ball.y < player1.y + player1.height then
        
        ball.directionX = -1 
        -- Snap the ball to the front of the paddle so it doesn't get stuck
        ball.x = player1.x - ball.radius
        ball.speed = math.floor(ball.speed + ball.speed * .1) -- Increase speed after each hit
    end
end

function collosionLeftPaddle()
    -- Subtract the radius so the ball's LEFT edge triggers the bounce
    if ball.x - ball.radius < player2.x + player2.width and 
       ball.y > player2.y and 
       ball.y < player2.y + player2.height then
        
        ball.directionX = 1 
        -- Snap the ball to the front of the paddle
        ball.x = player2.x + player2.width + ball.radius
        ball.speed = math.floor(ball.speed + ball.speed * .1) -- Increase speed after each hit
    end
end

function love.keypressed(key)
    lastKey = key
    
    if key == "space" then
        
        if not isGameStarted then
            isGameStarted = true
        end
        resetBall()
    end
end

