local stageThings = 'stages/dateWeek/'

function onCreate()
    makeLuaSprite('sky', stageThings.. 'sky', -1000, -1400)
    scaleObject('sky', 1.3, 1.3)
    addLuaSprite('sky', false)

    makeLuaSprite('park', stageThings.. 'park', -1000, -1400)
    scaleObject('park', 1.3, 1.3)
    addLuaSprite('park', false)

    makeLuaSprite('light', stageThings.. 'light', -1000, -1400)
    scaleObject('light', 1.3, 1.3)
    addLuaSprite('light', true)
end