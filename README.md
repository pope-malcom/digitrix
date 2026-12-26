<img src="./misc/digitrix_logo.svg">

[![Built with devenv](https://devenv.sh/assets/devenv-badge.svg)](https://devenv.sh)

A 12-digit display, made to somewhat unreasonable standards.

Digitrix uses 12 7-segment LED displays to show the time down to the millisecond (technically down to 0.1 ms, because I can't count orders of magnitude properly and assigned 4 segments to the 3 digit ms value). Each LED bank is controlled by a shift register to remove any multiplexing that might hide those precious milliseconds.

The entire display is controlled by an RP2354B, with the plan to use PIOs to get it as fast as can be. All sub second digits can updated in parallel - the way God intended
