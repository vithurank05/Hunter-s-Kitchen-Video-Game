# Checkpoint 4: live AI demo — Campus Café (Student & Raccoon Edition)

## 1. Show the real game

From the folder containing `src` and `assets`, run `odin run src` and press **D**. Point out that the UI has three visible student portraits, readable order bubbles, and real coffee/sandwich/muffin PNGs. The raccoon wearing a white chef hat and dark outfit patrols along the back of the café, **behind** the students. It is not a static image on the HUD: its screen position is updated continuously by the AI.

## 2. Show AI states and transitions

- **PATROL:** the raccoon moves from side to side while its scan timer counts down.
- **STALKING:** it chooses the active student with the least patience and moves toward that student.
- **SABOTAGING:** on arrival, it tries to snatch the student's food (floating food icon) and drains that customer's remaining patience faster.
- **STUNNED:** click the raccoon, or select the student under attack and press **F** while the raccoon is nearby. The raccoon stops; `Defended` increments.
- **RETREATING:** after its stun/raid or if a target leaves/is served, it moves off toward the right before returning to patrol.

The visible bandit HUD shows its state, `Defended` and `Raids`. Serving and price checking still work normally: `1/2/3`, Up/Down, Space. The **P** pause key freezes the AI and customer timers. The `Results` screen includes the final AI counters.

## 3. Code the TA can point at

- `src/types.odin`: `Bandit_State` and `Bandit` fields; the `Game` holds both customers and bandit.
- `src/cp4_ai.odin`: `update_bandit()` for each state and transition; `bandit_choose_target()` for urgency; `bandit_move_toward()` for movement.
- `src/update.odin`: `update_bandit()` called only during `.Playing`; `bandit_mouse_hit()` prevents a shoo-click from also changing the selected customer.
- `src/render.odin`: three passes draw the **scenery first**, **moving raccoon second**, and **student sprites and order cards last**, providing the 'behind the students' look without changing game simulation.
- `src/main.odin`: load all seven textures once at boot, then draw cached textures; cleanup on exit.
- `data/ai.txt`: adjust patrol speed or damage without editing the source.

## 4. Movement choice / justification

> I used 1D seek/arrive steering instead of A* because the raccoon moves horizontally behind fixed student positions along a clear café aisle. It needs to approach targets and stop smoothly; no path graph or obstacle avoidance is necessary. The movement caps each frame's displacement so it never overshoots, and it slows near the destination.

## 5. Rubric (5 points)

| Checkpoint requirement | What to show |
|---|---|
| 2: State machine | Five named states, condition-based transitions, state HUD and real customer sabotage |
| 2: Movement | Patrol, seek/arrive stalking, retreat animation, moving target coordinates |
| 1: Justification | Explain why simple steering fits an obstacle-free horizontal lane |

## Run/check before lab

- [ ] `odin run src` compiles and the window shows all three student characters and the raccoon.
- [ ] `odin test src` passes.
- [ ] F and raccoon-click both stun and trigger retreat (when valid).
- [ ] Raccoon sabotage drains the right student's patience.
- [ ] All three menu choices, pricing, serving and pause continue to work.
- [ ] Console logs startup-loaded sprites. `ATTRIBUTION.md` documents art/AI.

**Local verification required:** Odin was not available during packaging. Test on Windows before presenting.
