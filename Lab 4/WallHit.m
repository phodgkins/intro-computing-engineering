function isWallHit = WallHit (ballPosition, wallPosition,velocity)
    if (ballPosition >= wallPosition) || ballPosition <= (-1 * wallPosition)
        velocity = velocity * -1
    else
        velocity = velocity
    end
end
    