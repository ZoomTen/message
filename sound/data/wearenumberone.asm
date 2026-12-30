Mus_WeAreNumberOne:
	dw .ch1
	dw .ch2
	dw .ch3
  dw .ch4

.ch1
  setEnvelope 0,0
  kickstartSound
.ch1_
  setDuty 0
  setEnvelope 8,2
  m_note C_, 5, 2
  m_note C_, 5, 2
  setDuty 2
  setEnvelope 8,4
  m_note C_, 3, 4
  setDuty 0
  setEnvelope 8,2
  m_note C_, 5, 2
  m_note C_, 5, 2
  setDuty 2
  setEnvelope 8,4
  m_note C_, 3, 4
  setDuty 0
  setEnvelope 8,2
  m_note C_, 5, 2
  m_note C_, 5, 2
  setDuty 2
  setEnvelope 8,4
  m_note D#, 3, 4
  setDuty 0
  setEnvelope 8,2
  m_note C_, 5, 2
  m_note C_, 5, 2
  setDuty 2
  setEnvelope 8,4
  m_note D_, 3, 2
  m_note C_, 3, 2
  setDuty 0
  setEnvelope 8,2
  m_note B_, 4, 2
  m_note B_, 4, 2
  setDuty 2
  setEnvelope 8,4
  m_note B_, 2, 4
  setDuty 0
  setEnvelope 8,2
  m_note B_, 4, 2
  m_note B_, 4, 2
  setDuty 2
  setEnvelope 8,4
  m_note B_, 2, 4
  setDuty 0
  setEnvelope 8,2
  m_note C_, 5, 2
  m_note C_, 5, 2
  setDuty 2
  setEnvelope 8,4
  m_note C_, 3, 4
  setDuty 0
  setEnvelope 8,2
  m_note G_, 4, 2
  m_note G_, 4, 2
  setDuty 2
  setEnvelope 8,4
  m_note D_, 3, 2
  m_note D#, 3, 2
  goJump .ch1_

.ch4
  setOutput %11111111
  kickstartSound
.ch4_
  setLength 2
  drum 3
  drum 3
  drum 3
  drum 3
  drum 1
  drum 3
  drum 3
  drum 3
  goJump .ch4_

.ch2
  setEnvelope 10,4
  setDuty 3
  kickstartSound
.ch2_
  m_rest 4
  m_note D#, 4, 4
  m_note D#, 4, 4
  setEnvelope 10,1
  m_note D#, 4, 2
  setEnvelope 10,4
  m_note D_, 4, 4
  m_note C_, 4, 4
  m_note C_, 4, 6
  m_note C_, 4, 2
  m_note C_, 4, 2
  m_note B_, 3, 4
  setEnvelope 10,1
  m_note G_, 3, 2
  setEnvelope 10,4
  m_note D_, 4, 4
  m_note D#, 4, 6
  m_note D_, 4, 2
  m_note C_, 4, 2
  m_note A#, 3, 2
  m_note C_, 4, 10
  m_rest 4
  m_note D#, 4, 4
  m_note F_, 4, 4
  setEnvelope 10,1
  m_note D#, 4, 2
  setEnvelope 10,4
  m_note D#, 4, 4
  m_note D_, 4, 4
  m_note D_, 4, 6
  m_note C_, 4, 2
  m_note C_, 4, 2
  m_note B_, 3, 4
  setEnvelope 10,1
  m_note G_, 3, 2
  setEnvelope 10,4
  m_note D_, 4, 4
  m_note D#, 4, 6
  m_note D_, 4, 2
  m_note C_, 4, 2
  m_note A#, 3, 2
  m_note C_, 4, 10
  goJump .ch2_

.ch3
  setEnvelope 0, 1
  setWave 8
  kickstartSound
.ch3_
  m_note G#, 2, 4
  m_note D#, 2, 2
  m_rest 4
  m_note D#, 2, 2
  m_note G#, 2, 2
  m_note C_, 3, 2
  m_note A#, 2, 4
  m_note D#, 2, 2
  m_rest 2
  m_note G#, 2, 4
  m_note D#, 2, 2
  m_note G#, 2, 2
  m_note G_, 2, 3
  m_rest 1
  m_note G_, 2, 3
  m_rest 1
  m_note G_, 2, 2
  m_note C_, 2, 2
  m_note G_, 2, 2
  m_note C_, 3, 2
  m_note D#, 3, 4
  setVibrato 1
  m_notetie 4
  setVibrato 0
  m_note D_, 3, 4
  m_note C_, 3, 4
  goJump .ch3_
