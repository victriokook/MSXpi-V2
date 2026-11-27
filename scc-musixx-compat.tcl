# Compatibility for the original file-based Tyfoon SCC-Musixx 1.0.
# It only stores a primary slot number. Its original SCC probe also rejects SCC-I.
# Match the exact unpacking entrypoint; do not alter the user's disk or other apps.
namespace eval msxpi_musixx_compat {
 variable entry [binary decode hex 31d29821e498011c2916f57e827714230b78b120f6c91c0ad92907c2060409ef]
 proc configure {} {
  # msxpi_direct_usb.xml places SCC+ at primary 1, secondary 2.
  # Probe real waveform RAM first: when SCC+ is OFF, writes are not echoed.
  debug write {slotted memory} 0x69000 63
  set old [debug read {slotted memory} 0x69800]
  set probe [expr {$old ^ 90}]
  debug write {slotted memory} 0x69800 $probe
  set present [expr {[debug read {slotted memory} 0x69800] == $probe}]
  debug write {slotted memory} 0x69800 $old
  if {!$present} {return}
  set secondary [expr {[debug read {slotted memory} 0x4ffff] ^ 255}]
  debug write {slotted memory} 0x4ffff [expr {($secondary & 207) | 32}]
  # Use the program's own documented primary-slot override (key 1).
  after time 1 {
   keymatrixdown 0 2
   after time .2 {keymatrixup 0 2}
  }
 }
 debug breakpoint create -address 0x98ce -condition {
  [debug read_block memory 0x98ce 32] eq $::msxpi_musixx_compat::entry
 } -command {msxpi_musixx_compat::configure}
}
