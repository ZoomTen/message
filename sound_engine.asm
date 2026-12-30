include "sound/hardware_constants.inc"
include "sound/wram.asm"
include "sound/constants.inc"
include "sound/macros.inc"

SECTION "sound engine", rom0
include "sound/engine.asm"
include "sound/interfaces.asm"
include "sound/sounds.asm"