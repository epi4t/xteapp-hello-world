-- Square Calculator for Xteink X4 Pro
-- XTOS Licorice API 2.0

local input_str = ""
local result_msg = ""
local active_button = nil

local buttons = {
    {label="1", x=60,  y=250, w=110, h=100},
    {label="2", x=185, y=250, w=110, h=100},
    {label="3", x=310, y=250, w=110, h=100},
    {label="4", x=60,  y=365, w=110, h=100},
    {label="5", x=185, y=365, w=110, h=100},
    {label="6", x=310, y=365, w=110, h=100},
    {label="7", x=60,  y=480, w=110, h=100},
    {label="8", x=185, y=480, w=110, h=100},
    {label="9", x=310, y=480, w=110, h=100},
    {label="C", x=60,  y=595, w=110, h=100},
    {label="0", x=185, y=595, w=110, h=100},
    {label="=", x=310, y=595, w=110, h=100}
}

local function find_button(x, y)
    if type(x) ~= "number" or type(y) ~= "number" then
        return nil
    end

    for _, btn in ipairs(buttons) do
        if x >= btn.x and x < btn.x + btn.w
        and y >= btn.y and y < btn.y + btn.h then
            return btn.label
        end
    end

    return nil
end

function on_load(ctx)
    input_str = ""
    result_msg = ""
    active_button = nil
end

function on_draw(ctx, g)
    g:clear(0)

    g:text(70, 40, "SQUARE CALCULATOR (x^2)")

    local disp = (input_str == "") and "0" or input_str
    g:text(35, 110, "Input Number : " .. disp)

    local sub_text = (result_msg ~= "")
        and result_msg
        or "Tap numbers below, then tap [=]"

    g:text(35, 170, sub_text)

    for _, btn in ipairs(buttons) do
        g:rect(btn.x, btn.y, btn.w, btn.h)
        g:text(btn.x + 42, btn.y + 38, "[" .. btn.label .. "]")
    end

    g:text(95, 730, "[C] Clear    [=] Calculate")
end

local function on_button_press(k)
    if k == "C" then
        input_str = ""
        result_msg = ""

    elseif k == "=" then
        local num = tonumber(input_str)

        if not num then
            result_msg = "Please enter a number first!"

        elseif num > 31622 then
            result_msg = "Too many values! (Max 31622)"

        else
            result_msg = "Your squared result is: " .. tostring(num * num)
        end

    else
        if result_msg ~= "" then
            input_str = ""
            result_msg = ""
        end

        if #input_str < 5 then
            input_str = (input_str == "0")
                and k
                or (input_str .. k)
        end
    end
end

function on_input(ctx, event)
    if type(event) ~= "table" then
        return false
    end

    -- Only handle touchscreen pointer events
    -- Let system keys and other events pass through
    if event.type ~= "pointer" then
        return false
    end

    if event.phase == "down" then
        active_button = find_button(event.x, event.y)

        -- Capture only touches on calculator buttons
        return active_button ~= nil
    end

    if event.phase == "move" then
        -- Capture movement only if a calculator button was touched
        return active_button ~= nil
    end

    if event.phase == "up" then
        local pressed = active_button
        active_button = nil

        if pressed == nil then
            -- Pass Home and outside touches to the system
            return false
        end

        local released = find_button(event.x, event.y)

        if released == pressed then
            on_button_press(pressed)
            ctx:invalidate()
        end

        return true
    end

    return false
end

function on_leave()
    active_button = nil
end
