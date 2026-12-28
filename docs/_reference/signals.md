# Signals and Their Order

Every output is a slot the machine writes once a tick and every input reads. A slot starts at 0. A row that reads a signal written later in the same tick reads the value that slot had at the end of the last tick. On the game that simulates the machine, each tick runs in this order:

1. The controls' `value`s, then the select's `value` and `position`, then each `[[filter]]` in the file's order.
2. The step script, `step(dt)`.
3. The rams, each on its step script's ask where the script asked it this tick, else on its row's `ask`; then each gimbal's set axes, at the values the step script set. The pump's `ask` and `stall` are written here. Then the steers, then the roll springs.
4. The hydrostatic drive and its outputs, or the wheel drive and its `brake` and `pedal`, or the road drive, its engine's revs and its `brake` and `pedal`; or the drivetrain's rows, each gear's choice, each motor's revs and torque and each brake's ask handed down to the wheels and tracks. Then each `[[exciter]]`'s `run`.
5. The engine, its governor reading the drive's outputs of this tick, and its `rpm` and `running`.
6. The hitch, and its `coupled`.
7. Each asked `[[frame]]` steps toward its `ask`, its `angle` or `travel` written; the tracks' or the wheels' soil contact; each free frame turns, its output written; the physics step; then a wheel or road drive's `speed` and `load` and its engine's `rpm`, and the outputs of each `[[wheel]]`, `[[track]]`, `[[motor]]` and `[[gear]]`.
8. After the physics, on every game that has the machine, the render script, `render(dt)`; then, only on the game whose eye is in this machine's cab, the cab script, `cab(dt, fresh)`; then drawing and sound.

So in the example the drive reads `travel.left` written in step 1 of the same tick, the governor reads `drive.push` written in step 4 of the same tick, and a step script reading `pump.ask` reads last tick's.

A `[[value]]`'s `value` is written when the step script returns, in step 2: the rows of steps 3 to 7 read what it set this tick, and a filter, in step 1, reads last tick's. An engine's `run` is read before step 1, as the seat's taking is, so it starts or stops on last tick's value of whatever signal it names.
