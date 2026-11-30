# Timer, Score & Difficulty Controller

## 1. Module Overview

The Timer, Score & Difficulty Controller is responsible
for managing the countdown timer, difficulty settings,
level progression, player score, and high score.

Implemented modules:
- timer.vhd
- score_counter.vhd

Testbench files:
- tb_timer.vhd
- tb_score_counter.vhd

## 2. Timer Configuration

| Level | Normal Mode (s) | Hard Mode (s) |
|-------|-----------------|---------------|
| 1     | 5               | 3             |
| 2     | 6               | 4             |
| 3     | 7               | 5             |
| 4     | 8               | 6             |
| 5     | 9               | 7             |
| 6     | 10              | 8             |
| 7     | 11              | 9             |
| 8     | 12              | 10            |
| 9     | 13              | 11            |
| 10    | 14              | 12            |

Normal Mode:
T = 4 + level

Hard Mode:
T = 4 + level - 2

The countdown starts when enable_timer is active.
When the remaining time reaches zero, the timeout
signal becomes active.

## 3. Timer Interface

| Port | Direction | Description |
|------|-----------|-------------|
| clk | Input | System clock |
| reset | Input | Timer reset |
| load_timer | Input | Load initial time |
| enable_timer | Input | Enable countdown |
| hard_mode | Input | Difficulty selection |
| level | Input | Current game level |
| time_left | Output | Remaining time |
| timeout | Output | Time expiration flag |

Difficulty selection:
- hard_mode = 0: Normal Mode
- hard_mode = 1: Hard Mode

Default clock frequency: 125 MHz.
The frequency can be adjusted using CLK_FREQ.

## 4. Score and Level Configuration

- Initial level: 1
- Maximum level: 10
- Initial score: 0
- Maximum score: 10
- Score increment: 1 point per completed level
- High score updates when the current score exceeds it.
- Restart resets the current level and score.
- High score is retained during reset and restart.
- Completing level 10 activates the win signal.

## 5. Score Counter Interface

| Port | Direction | Description |
|------|-----------|-------------|
| clk | Input | System clock |
| reset | Input | Reset current game |
| restart | Input | Restart current game |
| level_complete | Input | Level completion signal |
| level | Output | Current level |
| score | Output | Current score |
| high_score | Output | Highest recorded score |
| win | Output | Game completion flag |

## 6. Integration Notes

The Game FSM controls load_timer, enable_timer,
restart, and level_complete.

The load_timer signal should be asserted for one
clock cycle before starting the countdown.

The level_complete signal must indicate successful
completion of an entire level.

The timeout and win signals are connected to the
Game FSM for state transitions.

The level, score, high_score, and time_left outputs
can be connected to the display controller.

## 7. Testing

Timer testbench:
- Timer reset
- Normal Mode
- Hard Mode
- Countdown
- Pause and resume
- Timeout
- Maximum level configuration

Score counter testbench:
- Initial reset
- Level progression
- Score increment
- Repeated signal prevention
- High score retention
- High score update
- Win condition
- Restart behavior

## 8. Implementation Status

- Timer Controller: Implemented
- Difficulty Controller: Implemented
- Level Counter: Implemented
- Score Counter: Implemented
- High Score Register: Implemented
- Timer Testbench: Written
- Score Counter Testbench: Written
- Behavioral Simulation: Pending
- System Integration: Pending

Timer durations, scoring rules, port names, and
hardware clock frequency are provisional until
confirmed by the project team.