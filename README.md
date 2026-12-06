# scripts

The bench scripts, taken out of osmo-operator on 2026-12-06 (history kept). The network
scripts (osmo-start, smsc, sms relay, entrypoint, gapk, audio, ttcn...) are in the
`operator` repository: they are copied to `/etc/osmocom` with the configurations.

| script | what |
|---|---|
| `start-phase.sh` | the start by phases (sourced by osmo-operator's `start_core.sh`, `start_ran.sh`, `start_ms.sh`) |
| `ms-flotte.sh` | the extra mobiles of the bench (`start.sh FLOTTE_FAKETRX=N`) |
| `dsp-rom-max.sh` | the DSP ROM profile (`osmo-dsp-rom-max.service`, `/etc/default/osmo-banc`) |
| `egprs-dsp.sh` | the EGPRS cell of the DSP (`osmo-egprs-dsp.service`) |
| `calypso-mode.sh` | voice or data: who owns the Calypso |
| `magnetite-c139.sh` | FreeCalypso Magnetite (c139) in qosmo, with its `c123 --modele c139` window |
| `banc-repro.sh` | a reproducible experiment, from start to verdict |
| `voix-forks.sh` | the voice settings in the qosmo forks |
| `osmo-banc-aliases.sh`, `osmo-gnuarm-profile.sh`, `osmo-wg-profile.sh` | `/etc/profile.d` files: aliases, gnuarm in the PATH, `wg` |
| `build_gnuradio.sh` | gnuradio + gr-osmosdr + gr-gsm in the venv (Dockerfile) |
| `install-kernel-realtime.sh` | the realtime kernel |

Expected at `/opt/GSM/scripts` (`SCRIPTS_ROOT`); osmo-operator's systemd units and the ISO
use that path. Neighbours used: `osmo-operator` (`OSMO_OPERATOR_ROOT`), `operator`
(`OPERATOR_ROOT`: the GPRS templates), `osmo-gtk` (`OSMO_GTK_ROOT`: the C123 window).

    make check
