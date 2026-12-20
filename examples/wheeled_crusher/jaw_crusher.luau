--!strict
-- The wheeled crusher's step script: its shaft, `[[value]] shaft`, which its engine's revs follow, its belt, its jaw's
-- intake, its rock jaw, its hopper's shake and its shaking boards spun up with the engine over `tune.spin_up` and down
-- again with it, a load spinning it up from rest and a peer taking it over going on from the shaft's share as it had it,
-- as the game's `runShare`; and its legs, its pads and its jack by the game's level button's run
-- (`World::stepWheeledCrushers`): up, lowering, levelling, level and raising, `[[value]] level`, which a save, a load and
-- a peer taking it over go on from. Legs latched, the outriggers run out, then each leg lowers until its pad bears or it
-- reaches its travel, then each leg pushes under a corner of the frame standing under where its tyres just touch the
-- ground less `tune.lift`, gives way under one standing over it while its pad bears, and goes on down while its pad
-- hangs, the jack wound up while its foot bears, until nothing moves and the frame has come to rest: level, or `over`
-- raised to a corner something else holds and the run on. Legs let go, the jack is wound down to the ground unless
-- coupled, then the legs come up and then the outriggers in. Every leg and outrigger moves at its ram's rate, a step a
-- tick, as the game's do. The legs' rams move while the engine runs, read as the step before left it as the game's
-- crusher reads it, and a site's own standing loose latches Legs at its start and stands itself on them with the engine
-- off until it is level or Legs is worked, the game's `placedRun`. Each pad swivels toward the ground under it while it
-- stands within 0.1 m of it, whatever runs. The hopper's kick is boosted while the jaw starves, as the game's.

local frame = machine.body("frame")
local main = machine.belt("main")
local jaw = machine.intake("jaw")
local rock = machine.jaw("rock")
local shake = machine.shaker("shake")
-- The running seconds the empty jaw has had rocks in the hopper and taken and broken none.
local starve = 0
local shaft = machine.value("shaft")
local spin = 0
-- Whether the engine ran at the last step's end: the game's crusher steps its shaft and its legs before its engine steps
-- (`World::stepWheeledCrushers`), so it reads the engine as the tick before left it, which this follows to the tick.
local ran = false
local jack = machine.ram("jack_ram")
local jackFoot = machine.body("jack")
local jackBearsValue = machine.value("jack_bears")
local levelValue = machine.value("level")
local UP, LOWERING, LEVELLING, LEVEL, RAISING = 0, 1, 2, 3, 4
-- The jack foot's underside at rest, in the item's frame: [frame] jack_at less jack_half, its half across.
local JACK_SOLE = vector.create(0, 0.70, 3.25)
local JACK_HALF = 0.15
local NAMES = { "rl", "rr", "fl", "fr" }
local X = { 1.2, -1.2, 1.2, -1.2 }
local Z = { -2.55, -2.55, 3.05, 3.05 }
-- [legs] foot_up and foot_half across.
local FOOT_UP, PAD = 0.50, 0.34
-- The tandem's tyres, a walking beam a side, [wheels] track and axle_z, and the beam's 15 degree stop.
local TRACK, AXLE_Z, BEAM_STOP = 2.0, 0.78, math.rad(15)
local outs, legs, pads, turns = {}, {}, {}, {}
for i, k in NAMES do
	outs[i] = machine.ram("out_" .. k .. "_ram")
	legs[i] = machine.ram("leg_" .. k .. "_ram")
	pads[i] = machine.body("pad_" .. k)
	turns[i] = { machine.ram("pad_" .. k .. "_yaw"), machine.ram("pad_" .. k .. "_roll"), machine.ram("pad_" .. k .. "_pitch") }
end
local _, OUT_M = outs[1]:range()
-- How near its stop an outrigger is there: 72 steps of its ram sum to a rounding short of the 0.60 m they make.
local THERE = 0.0001
local _, TRAVEL = legs[1]:range()
local _, JACK_TRAVEL = jack:range()
-- A site's start's run, which stands it set up with the engine off; the latch `start` sets, which the step reads as the
-- site's and not a hand's; and how far over its target the run stands the frame once something else holds a corner
-- higher. Neither is carried by a save or to another peer, as the game's `placedRun` and `over` are not.
local placed, latching, over = false, false, 0

-- Whether the jack's foot bears, which its crank's prompt reads: off a pin and its underside within 5 cm of the ground.
local function sayJack()
	jackBearsValue:set(if not machine.coupled() and jackFoot:height(JACK_SOLE) < 0.05 then 1 else 0)
end

-- Begun before anything reads the machine, so the crank's prompt reads the foot from the start and the shaft stands
-- where the game's `runShare` does, from rest after a load, as the game's do.
function start(how: string)
	sayJack()
	ran = machine.running()
	if how == "site" and not machine.coupled() then
		machine.latch("legs")
		levelValue:set(LOWERING)
		placed, latching = true, true
	elseif how == "taken" then
		spin = shaft:get()
	end
	shaft:set(spin)
end

-- A point of the frame, +x its left, in the world.
local function worldAt(p: vector): vector
	return frame:position() - frame:right() * p.x + frame:up() * p.y + frame:forward() * p.z
end

-- The ground's crown under a world point.
local function groundAt(w: vector): number
	local d = w - frame:position()
	return w.y - frame:height(vector.create(-vector.dot(d, frame:right()), vector.dot(d, frame:up()), vector.dot(d, frame:forward())))
end

-- Where the frame level stands its tyres just on the ground, in its own height (`wheeledTouchY`): each side's walking
-- beam turned to stand both its tyres down, or at its stop over the higher one, and the higher of the two sides, each
-- tyre read under its place turned by the frame's heading alone.
local function touchY(): number
	local ahead = frame:forward()
	local yaw = math.atan2(ahead.x, ahead.z)
	local c, s = math.cos(yaw), math.sin(yaw)
	local p = frame:position()
	local function ground(x: number, z: number): number
		return groundAt(p + vector.create(x * c + z * s, 0, -x * s + z * c))
	end
	local y = -math.huge
	for _, x in { -0.5 * TRACK, 0.5 * TRACK } do
		local front, back = ground(x, AXLE_Z), ground(x, -AXLE_Z)
		y = math.max(y, 0.5 * (front + back), math.max(front, back) - AXLE_Z * math.sin(BEAM_STOP))
	end
	return y
end

-- A ram asked a step toward `to`, its stroke landing there: a stop by a whole step its stop clamps, as the game steps its
-- legs and outriggers to theirs (`min(travel, leg + step)`), any other figure by the share of a step left.
local function drive(r: any, to: number, dt: number)
	local lo, hi = r:range()
	local at = r:stroke()
	local share = if to >= hi then (if at < hi then 1 else 0) elseif to <= lo then (if at > lo then -1 else 0) else (to - at) / (r:rate() * dt)
	if share ~= 0 then
		r:ask(math.clamp(share, -1, 1), 1)
	end
end

-- Quaternions as w, x, y, z.
local function qmul(aw: number, ax: number, ay: number, az: number, bw: number, bx: number, by: number, bz: number): (number, number, number, number)
	return aw * bw - ax * bx - ay * by - az * bz, aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw
end

-- A pad's turn in the frame off its three rams' strokes, about y, then z, then x, as its gimbal turns it.
local function padTurn(i: number): (number, number, number, number)
	local c, a, b = math.rad(turns[i][1]:stroke()), math.rad(turns[i][2]:stroke()), math.rad(turns[i][3]:stroke())
	local w, x, y, z = qmul(math.cos(c / 2), 0, math.sin(c / 2), 0, math.cos(a / 2), 0, 0, math.sin(a / 2))
	return qmul(w, x, y, z, math.cos(b / 2), math.sin(b / 2), 0, 0)
end

-- Jolt's `Quat::SLERP`, normalized.
local function slerp(aw: number, ax: number, ay: number, az: number, bw: number, bx: number, by: number, bz: number, t: number): (number, number, number, number)
	local cos = aw * bw + ax * bx + ay * by + az * bz
	local sign = 1
	if cos < 0 then
		cos, sign = -cos, -1
	end
	local s0, s1
	if 1 - cos > 0.0001 then
		local omega = math.acos(cos)
		s0, s1 = math.sin((1 - t) * omega) / math.sin(omega), sign * math.sin(t * omega) / math.sin(omega)
	else
		s0, s1 = 1 - t, sign * t
	end
	local w, x, y, z = s0 * aw + s1 * bw, s0 * ax + s1 * bx, s0 * ay + s1 * by, s0 * az + s1 * bz
	local n = math.sqrt(w * w + x * x + y * y + z * z)
	return w / n, x / n, y / n, z / n
end

-- Pad i swivelled a step toward the ground under its foot, `leg` down, as `World::stepWheeledCrushers` turns the game's.
local function swivel(i: number, out: number, leg: number, dt: number)
	local foot = worldAt(vector.create(X[i] + math.sign(X[i]) * out, FOOT_UP - leg, Z[i]))
	local ww, wx, wy, wz = 1, 0, 0, 0
	if foot.y <= groundAt(foot) + 0.1 then
		local sx = (groundAt(foot + vector.create(PAD, 0, 0)) - groundAt(foot - vector.create(PAD, 0, 0))) / (2 * PAD)
		local sz = (groundAt(foot + vector.create(0, 0, PAD)) - groundAt(foot - vector.create(0, 0, PAD))) / (2 * PAD)
		local n = vector.normalize(vector.create(-sx, 1, -sz))
		local nx, ny, nz = -vector.dot(n, frame:right()), vector.dot(n, frame:up()), vector.dot(n, frame:forward())
		ww, wx, wy, wz = 1 + ny, nz, 0, -nx
		local len = math.sqrt(ww * ww + wx * wx + wz * wz)
		ww, wx, wz = ww / len, wx / len, wz / len
		local tilt = 2 * math.acos(math.min(1, math.abs(ww)))
		local most = math.rad(tune.pad_max)
		if tilt > most then
			ww, wx, wy, wz = slerp(1, 0, 0, 0, ww, wx, wy, wz, most / tilt)
		end
	end
	local pw, px, py, pz = padTurn(i)
	local off, step = 2 * math.acos(math.min(1, math.abs(pw * ww + px * wx + py * wy + pz * wz))), math.rad(tune.pad_rate) * dt
	if off > step then
		ww, wx, wy, wz = slerp(pw, px, py, pz, ww, wx, wy, wz, step / off)
	end
	-- Its turns about y, z and x, the gimbal's order: the turn's matrix's row y, x and its column x read back.
	local r10 = 2 * (wx * wy + ww * wz)
	local r00, r20 = 1 - 2 * (wy * wy + wz * wz), 2 * (wx * wz - ww * wy)
	local r11, r12 = 1 - 2 * (wx * wx + wz * wz), 2 * (wy * wz - ww * wx)
	drive(turns[i][1], math.deg(math.atan2(-r20, r00)), dt)
	drive(turns[i][2], math.deg(math.asin(math.clamp(r10, -1, 1))), dt)
	drive(turns[i][3], math.deg(math.atan2(-r12, r11)), dt)
end

-- The run's change of state in the log, as the game's crusher logs its own.
local SAID = { [UP] = "its legs raised and its outriggers in", [LEVELLING] = "its feet down, levelling it over its wheels", [LEVEL] = "standing level on its legs" }
-- Whether the run's last levelling tick found every corner within `tune.tolerance` of its target.
local even = false
local function tell(level: number)
	local touch, corners = touchY(), ""
	for i in NAMES do
		corners ..= string.format(" %.3f", worldAt(vector.create(X[i] + math.sign(X[i]) * outs[i]:stroke(), 0, Z[i])).y - touch)
	end
	print(string.format("%s, legs %.3f %.3f %.3f %.3f m, pitch %.2f roll %.2f deg, corners%s m over its tyres' touch, jack %.3f m", if level == LEVEL and not even then "standing on its legs as near level as they reach" else SAID[level], legs[1]:stroke(), legs[2]:stroke(), legs[3]:stroke(), legs[4]:stroke(), math.deg(math.asin(frame:forward().y)), math.deg(math.asin(-frame:right().y)), corners, jack:stroke()))
end

-- The legs' run a tick (`World::stepWheeledCrushers`), where it moves.
local function run(level: number, coupled: boolean, cranked: boolean, dt: number): number
	local out = outs[1]:stroke()
	if level == LOWERING and out < OUT_M - THERE then
		for i in NAMES do
			drive(outs[i], OUT_M, dt)
		end
		return level
	end
	local ground, corner = {}, {}
	for i in NAMES do
		ground[i] = pads[i]:bears(vector.create(X[i], FOOT_UP, Z[i]), PAD, PAD)
		corner[i] = worldAt(vector.create(X[i] + math.sign(X[i]) * out, 0, Z[i])).y
	end
	if level == LOWERING then
		local down = true
		for i in NAMES do
			if not ground[i] and legs[i]:stroke() < TRAVEL then
				drive(legs[i], TRAVEL, dt)
				down = false
			end
		end
		if down then
			over = 0
			return LEVELLING
		end
		return level
	end
	if level == LEVELLING then
		local jackBears = not coupled and jack:stroke() > 0 and jackFoot:bears(JACK_SOLE, JACK_HALF, JACK_HALF)
		local to, tol = touchY() + tune.lift + over, tune.tolerance
		local moved = false
		even = true
		for i in NAMES do
			local leg = legs[i]:stroke()
			even = even and math.abs(corner[i] - to) <= tol
			if corner[i] < to - tol then
				if leg < TRAVEL then
					drive(legs[i], TRAVEL, dt)
					moved = true
				end
			elseif corner[i] > to + tol then
				if ground[i] and leg > 0 then
					drive(legs[i], 0, dt)
					moved = true
				end
			elseif not ground[i] and leg < TRAVEL then
				drive(legs[i], TRAVEL, dt)
				moved = true
			end
		end
		if jackBears then
			if not cranked then
				drive(jack, 0, dt)
			end
			moved = true
		end
		local v, w = frame:velocity(), frame:spin()
		if not moved and vector.dot(v, v) < 0.02 * 0.02 and vector.dot(w, w) < 0.02 * 0.02 then
			local held = 0
			for i in NAMES do
				if corner[i] > to + tol and (not ground[i] or legs[i]:stroke() <= 0) then
					held = math.max(held, corner[i] - tol - to)
				end
			end
			if held <= 0 then
				return LEVEL
			end
			over += held
		end
		return level
	end
	if not coupled and jack:stroke() < JACK_TRAVEL and not jackFoot:bears(JACK_SOLE, JACK_HALF, JACK_HALF) then
		if not cranked then
			drive(jack, JACK_TRAVEL, dt)
		end
		return level
	end
	local up = true
	for i in NAMES do
		if legs[i]:stroke() > 0 then
			drive(legs[i], 0, dt)
		end
		up = up and legs[i]:command() <= 0
	end
	if not up then
		return level
	end
	for i in NAMES do
		drive(outs[i], 0, dt)
	end
	return if outs[1]:command() <= THERE then UP else level
end

function step(dt: number)
	spin = math.clamp(spin + (if ran then dt else -dt) / tune.spin_up, 0, 1)
	main:run(spin)
	jaw:run(spin)
	rock:run(spin)
	-- The hopper's kick boosted once the jaw is starved, the game crusher's starved kick (`crushWheeled`), off what the
	-- jaw and the shaker did at their last tick.
	if spin <= 0 or shake:rocks() == 0 or rock:chewing() or rock:took() or rock:broke() then
		starve = 0
	else
		starve += dt * spin
	end
	shake:run(spin, if starve >= tune.starved_s then tune.hop_starved else 1)
	shaft:set(spin)
	frame:carry(spin)
	local coupled = machine.coupled()
	sayJack()
	local cranked = machine.lever("jack") ~= 0
	if coupled and not cranked then
		jack:ask(-1)
	end
	-- Legs latched or let go as the game's level button is pressed: lowering from up or raising, raising from the rest.
	local level = levelValue:get()
	local latched = machine.lever("legs") > 0.5
	if latching then
		level, latching = if level == UP then LOWERING else level, not latched
	elseif latched and (level == UP or level == RAISING) then
		level, placed = LOWERING, false
	elseif not latched and level ~= UP and level ~= RAISING then
		level, placed = RAISING, false
	end
	if level == UP or level == LEVEL then
		placed = false
	end
	if level ~= UP and level ~= LEVEL and (placed or ran) then
		local was = level
		level = run(level, coupled, cranked, dt)
		if level ~= was then
			tell(level)
		end
	end
	levelValue:set(level)
	ran = machine.running()
	local stowed = true
	for i in NAMES do
		local c = turns[i]
		stowed = stowed and legs[i]:command() <= 0 and c[1]:stroke() == 0 and c[2]:stroke() == 0 and c[3]:stroke() == 0
	end
	if stowed or frame:asleep() then
		return
	end
	for i in NAMES do
		swivel(i, outs[i]:command(), legs[i]:command(), dt)
	end
end
