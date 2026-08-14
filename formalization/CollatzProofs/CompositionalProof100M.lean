/-
Compositional proof for [1, 10^8].
Combines collatz_verified_1M + Blocks 02-100.
Generated automatically by tests/generate_composition.py
-/
import CollatzProofs.VerifiedRange1M
import CollatzProofs.Blocks.Block02
import CollatzProofs.Blocks.Block03
import CollatzProofs.Blocks.Block04
import CollatzProofs.Blocks.Block05
import CollatzProofs.Blocks.Block06
import CollatzProofs.Blocks.Block07
import CollatzProofs.Blocks.Block08
import CollatzProofs.Blocks.Block09
import CollatzProofs.Blocks.Block10
import CollatzProofs.Blocks.Block11
import CollatzProofs.Blocks.Block12
import CollatzProofs.Blocks.Block13
import CollatzProofs.Blocks.Block14
import CollatzProofs.Blocks.Block15
import CollatzProofs.Blocks.Block16
import CollatzProofs.Blocks.Block17
import CollatzProofs.Blocks.Block18
import CollatzProofs.Blocks.Block19
import CollatzProofs.Blocks.Block20
import CollatzProofs.Blocks.Block21
import CollatzProofs.Blocks.Block22
import CollatzProofs.Blocks.Block23
import CollatzProofs.Blocks.Block24
import CollatzProofs.Blocks.Block25
import CollatzProofs.Blocks.Block26
import CollatzProofs.Blocks.Block27
import CollatzProofs.Blocks.Block28
import CollatzProofs.Blocks.Block29
import CollatzProofs.Blocks.Block30
import CollatzProofs.Blocks.Block31
import CollatzProofs.Blocks.Block32
import CollatzProofs.Blocks.Block33
import CollatzProofs.Blocks.Block34
import CollatzProofs.Blocks.Block35
import CollatzProofs.Blocks.Block36
import CollatzProofs.Blocks.Block37
import CollatzProofs.Blocks.Block38
import CollatzProofs.Blocks.Block39
import CollatzProofs.Blocks.Block40
import CollatzProofs.Blocks.Block41
import CollatzProofs.Blocks.Block42
import CollatzProofs.Blocks.Block43
import CollatzProofs.Blocks.Block44
import CollatzProofs.Blocks.Block45
import CollatzProofs.Blocks.Block46
import CollatzProofs.Blocks.Block47
import CollatzProofs.Blocks.Block48
import CollatzProofs.Blocks.Block49
import CollatzProofs.Blocks.Block50
import CollatzProofs.Blocks.Block51
import CollatzProofs.Blocks.Block52
import CollatzProofs.Blocks.Block53
import CollatzProofs.Blocks.Block54
import CollatzProofs.Blocks.Block55
import CollatzProofs.Blocks.Block56
import CollatzProofs.Blocks.Block57
import CollatzProofs.Blocks.Block58
import CollatzProofs.Blocks.Block59
import CollatzProofs.Blocks.Block60
import CollatzProofs.Blocks.Block61
import CollatzProofs.Blocks.Block62
import CollatzProofs.Blocks.Block63
import CollatzProofs.Blocks.Block64
import CollatzProofs.Blocks.Block65
import CollatzProofs.Blocks.Block66
import CollatzProofs.Blocks.Block67
import CollatzProofs.Blocks.Block68
import CollatzProofs.Blocks.Block69
import CollatzProofs.Blocks.Block70
import CollatzProofs.Blocks.Block71
import CollatzProofs.Blocks.Block72
import CollatzProofs.Blocks.Block73
import CollatzProofs.Blocks.Block74
import CollatzProofs.Blocks.Block75
import CollatzProofs.Blocks.Block76
import CollatzProofs.Blocks.Block77
import CollatzProofs.Blocks.Block78
import CollatzProofs.Blocks.Block79
import CollatzProofs.Blocks.Block80
import CollatzProofs.Blocks.Block81
import CollatzProofs.Blocks.Block82
import CollatzProofs.Blocks.Block83
import CollatzProofs.Blocks.Block84
import CollatzProofs.Blocks.Block85
import CollatzProofs.Blocks.Block86
import CollatzProofs.Blocks.Block87
import CollatzProofs.Blocks.Block88
import CollatzProofs.Blocks.Block89
import CollatzProofs.Blocks.Block90
import CollatzProofs.Blocks.Block91
import CollatzProofs.Blocks.Block92
import CollatzProofs.Blocks.Block93
import CollatzProofs.Blocks.Block94
import CollatzProofs.Blocks.Block95
import CollatzProofs.Blocks.Block96
import CollatzProofs.Blocks.Block97
import CollatzProofs.Blocks.Block98
import CollatzProofs.Blocks.Block99
import CollatzProofs.Blocks.Block100
import Mathlib.Tactic

namespace Collatz

/-- Composition: Collatz for [1, 10^8]. -/
theorem collatz_verified_100M :
    ∀ n ∈ Finset.range 100000001, n ≥ 1 → reachesOneIn n 2000 = true := by
  intro n hn hn_pos
  rcases Nat.lt_or_ge n 1000001 with h | h
  · exact collatz_verified_1M n (Finset.mem_range.mpr h) hn_pos
  rcases Nat.lt_or_ge n 2000001 with h2 | h2
  · exact block_02_verified n (Finset.mem_range.mpr h2) h
  rcases Nat.lt_or_ge n 3000001 with h3 | h3
  · exact block_03_verified n (Finset.mem_range.mpr h3) h2
  rcases Nat.lt_or_ge n 4000001 with h4 | h4
  · exact block_04_verified n (Finset.mem_range.mpr h4) h3
  rcases Nat.lt_or_ge n 5000001 with h5 | h5
  · exact block_05_verified n (Finset.mem_range.mpr h5) h4
  rcases Nat.lt_or_ge n 6000001 with h6 | h6
  · exact block_06_verified n (Finset.mem_range.mpr h6) h5
  rcases Nat.lt_or_ge n 7000001 with h7 | h7
  · exact block_07_verified n (Finset.mem_range.mpr h7) h6
  rcases Nat.lt_or_ge n 8000001 with h8 | h8
  · exact block_08_verified n (Finset.mem_range.mpr h8) h7
  rcases Nat.lt_or_ge n 9000001 with h9 | h9
  · exact block_09_verified n (Finset.mem_range.mpr h9) h8
  rcases Nat.lt_or_ge n 10000001 with h10 | h10
  · exact block_10_verified n (Finset.mem_range.mpr h10) h9
  rcases Nat.lt_or_ge n 11000001 with h11 | h11
  · exact block_11_verified n (Finset.mem_range.mpr h11) h10
  rcases Nat.lt_or_ge n 12000001 with h12 | h12
  · exact block_12_verified n (Finset.mem_range.mpr h12) h11
  rcases Nat.lt_or_ge n 13000001 with h13 | h13
  · exact block_13_verified n (Finset.mem_range.mpr h13) h12
  rcases Nat.lt_or_ge n 14000001 with h14 | h14
  · exact block_14_verified n (Finset.mem_range.mpr h14) h13
  rcases Nat.lt_or_ge n 15000001 with h15 | h15
  · exact block_15_verified n (Finset.mem_range.mpr h15) h14
  rcases Nat.lt_or_ge n 16000001 with h16 | h16
  · exact block_16_verified n (Finset.mem_range.mpr h16) h15
  rcases Nat.lt_or_ge n 17000001 with h17 | h17
  · exact block_17_verified n (Finset.mem_range.mpr h17) h16
  rcases Nat.lt_or_ge n 18000001 with h18 | h18
  · exact block_18_verified n (Finset.mem_range.mpr h18) h17
  rcases Nat.lt_or_ge n 19000001 with h19 | h19
  · exact block_19_verified n (Finset.mem_range.mpr h19) h18
  rcases Nat.lt_or_ge n 20000001 with h20 | h20
  · exact block_20_verified n (Finset.mem_range.mpr h20) h19
  rcases Nat.lt_or_ge n 21000001 with h21 | h21
  · exact block_21_verified n (Finset.mem_range.mpr h21) h20
  rcases Nat.lt_or_ge n 22000001 with h22 | h22
  · exact block_22_verified n (Finset.mem_range.mpr h22) h21
  rcases Nat.lt_or_ge n 23000001 with h23 | h23
  · exact block_23_verified n (Finset.mem_range.mpr h23) h22
  rcases Nat.lt_or_ge n 24000001 with h24 | h24
  · exact block_24_verified n (Finset.mem_range.mpr h24) h23
  rcases Nat.lt_or_ge n 25000001 with h25 | h25
  · exact block_25_verified n (Finset.mem_range.mpr h25) h24
  rcases Nat.lt_or_ge n 26000001 with h26 | h26
  · exact block_26_verified n (Finset.mem_range.mpr h26) h25
  rcases Nat.lt_or_ge n 27000001 with h27 | h27
  · exact block_27_verified n (Finset.mem_range.mpr h27) h26
  rcases Nat.lt_or_ge n 28000001 with h28 | h28
  · exact block_28_verified n (Finset.mem_range.mpr h28) h27
  rcases Nat.lt_or_ge n 29000001 with h29 | h29
  · exact block_29_verified n (Finset.mem_range.mpr h29) h28
  rcases Nat.lt_or_ge n 30000001 with h30 | h30
  · exact block_30_verified n (Finset.mem_range.mpr h30) h29
  rcases Nat.lt_or_ge n 31000001 with h31 | h31
  · exact block_31_verified n (Finset.mem_range.mpr h31) h30
  rcases Nat.lt_or_ge n 32000001 with h32 | h32
  · exact block_32_verified n (Finset.mem_range.mpr h32) h31
  rcases Nat.lt_or_ge n 33000001 with h33 | h33
  · exact block_33_verified n (Finset.mem_range.mpr h33) h32
  rcases Nat.lt_or_ge n 34000001 with h34 | h34
  · exact block_34_verified n (Finset.mem_range.mpr h34) h33
  rcases Nat.lt_or_ge n 35000001 with h35 | h35
  · exact block_35_verified n (Finset.mem_range.mpr h35) h34
  rcases Nat.lt_or_ge n 36000001 with h36 | h36
  · exact block_36_verified n (Finset.mem_range.mpr h36) h35
  rcases Nat.lt_or_ge n 37000001 with h37 | h37
  · exact block_37_verified n (Finset.mem_range.mpr h37) h36
  rcases Nat.lt_or_ge n 38000001 with h38 | h38
  · exact block_38_verified n (Finset.mem_range.mpr h38) h37
  rcases Nat.lt_or_ge n 39000001 with h39 | h39
  · exact block_39_verified n (Finset.mem_range.mpr h39) h38
  rcases Nat.lt_or_ge n 40000001 with h40 | h40
  · exact block_40_verified n (Finset.mem_range.mpr h40) h39
  rcases Nat.lt_or_ge n 41000001 with h41 | h41
  · exact block_41_verified n (Finset.mem_range.mpr h41) h40
  rcases Nat.lt_or_ge n 42000001 with h42 | h42
  · exact block_42_verified n (Finset.mem_range.mpr h42) h41
  rcases Nat.lt_or_ge n 43000001 with h43 | h43
  · exact block_43_verified n (Finset.mem_range.mpr h43) h42
  rcases Nat.lt_or_ge n 44000001 with h44 | h44
  · exact block_44_verified n (Finset.mem_range.mpr h44) h43
  rcases Nat.lt_or_ge n 45000001 with h45 | h45
  · exact block_45_verified n (Finset.mem_range.mpr h45) h44
  rcases Nat.lt_or_ge n 46000001 with h46 | h46
  · exact block_46_verified n (Finset.mem_range.mpr h46) h45
  rcases Nat.lt_or_ge n 47000001 with h47 | h47
  · exact block_47_verified n (Finset.mem_range.mpr h47) h46
  rcases Nat.lt_or_ge n 48000001 with h48 | h48
  · exact block_48_verified n (Finset.mem_range.mpr h48) h47
  rcases Nat.lt_or_ge n 49000001 with h49 | h49
  · exact block_49_verified n (Finset.mem_range.mpr h49) h48
  rcases Nat.lt_or_ge n 50000001 with h50 | h50
  · exact block_50_verified n (Finset.mem_range.mpr h50) h49
  rcases Nat.lt_or_ge n 51000001 with h51 | h51
  · exact block_51_verified n (Finset.mem_range.mpr h51) h50
  rcases Nat.lt_or_ge n 52000001 with h52 | h52
  · exact block_52_verified n (Finset.mem_range.mpr h52) h51
  rcases Nat.lt_or_ge n 53000001 with h53 | h53
  · exact block_53_verified n (Finset.mem_range.mpr h53) h52
  rcases Nat.lt_or_ge n 54000001 with h54 | h54
  · exact block_54_verified n (Finset.mem_range.mpr h54) h53
  rcases Nat.lt_or_ge n 55000001 with h55 | h55
  · exact block_55_verified n (Finset.mem_range.mpr h55) h54
  rcases Nat.lt_or_ge n 56000001 with h56 | h56
  · exact block_56_verified n (Finset.mem_range.mpr h56) h55
  rcases Nat.lt_or_ge n 57000001 with h57 | h57
  · exact block_57_verified n (Finset.mem_range.mpr h57) h56
  rcases Nat.lt_or_ge n 58000001 with h58 | h58
  · exact block_58_verified n (Finset.mem_range.mpr h58) h57
  rcases Nat.lt_or_ge n 59000001 with h59 | h59
  · exact block_59_verified n (Finset.mem_range.mpr h59) h58
  rcases Nat.lt_or_ge n 60000001 with h60 | h60
  · exact block_60_verified n (Finset.mem_range.mpr h60) h59
  rcases Nat.lt_or_ge n 61000001 with h61 | h61
  · exact block_61_verified n (Finset.mem_range.mpr h61) h60
  rcases Nat.lt_or_ge n 62000001 with h62 | h62
  · exact block_62_verified n (Finset.mem_range.mpr h62) h61
  rcases Nat.lt_or_ge n 63000001 with h63 | h63
  · exact block_63_verified n (Finset.mem_range.mpr h63) h62
  rcases Nat.lt_or_ge n 64000001 with h64 | h64
  · exact block_64_verified n (Finset.mem_range.mpr h64) h63
  rcases Nat.lt_or_ge n 65000001 with h65 | h65
  · exact block_65_verified n (Finset.mem_range.mpr h65) h64
  rcases Nat.lt_or_ge n 66000001 with h66 | h66
  · exact block_66_verified n (Finset.mem_range.mpr h66) h65
  rcases Nat.lt_or_ge n 67000001 with h67 | h67
  · exact block_67_verified n (Finset.mem_range.mpr h67) h66
  rcases Nat.lt_or_ge n 68000001 with h68 | h68
  · exact block_68_verified n (Finset.mem_range.mpr h68) h67
  rcases Nat.lt_or_ge n 69000001 with h69 | h69
  · exact block_69_verified n (Finset.mem_range.mpr h69) h68
  rcases Nat.lt_or_ge n 70000001 with h70 | h70
  · exact block_70_verified n (Finset.mem_range.mpr h70) h69
  rcases Nat.lt_or_ge n 71000001 with h71 | h71
  · exact block_71_verified n (Finset.mem_range.mpr h71) h70
  rcases Nat.lt_or_ge n 72000001 with h72 | h72
  · exact block_72_verified n (Finset.mem_range.mpr h72) h71
  rcases Nat.lt_or_ge n 73000001 with h73 | h73
  · exact block_73_verified n (Finset.mem_range.mpr h73) h72
  rcases Nat.lt_or_ge n 74000001 with h74 | h74
  · exact block_74_verified n (Finset.mem_range.mpr h74) h73
  rcases Nat.lt_or_ge n 75000001 with h75 | h75
  · exact block_75_verified n (Finset.mem_range.mpr h75) h74
  rcases Nat.lt_or_ge n 76000001 with h76 | h76
  · exact block_76_verified n (Finset.mem_range.mpr h76) h75
  rcases Nat.lt_or_ge n 77000001 with h77 | h77
  · exact block_77_verified n (Finset.mem_range.mpr h77) h76
  rcases Nat.lt_or_ge n 78000001 with h78 | h78
  · exact block_78_verified n (Finset.mem_range.mpr h78) h77
  rcases Nat.lt_or_ge n 79000001 with h79 | h79
  · exact block_79_verified n (Finset.mem_range.mpr h79) h78
  rcases Nat.lt_or_ge n 80000001 with h80 | h80
  · exact block_80_verified n (Finset.mem_range.mpr h80) h79
  rcases Nat.lt_or_ge n 81000001 with h81 | h81
  · exact block_81_verified n (Finset.mem_range.mpr h81) h80
  rcases Nat.lt_or_ge n 82000001 with h82 | h82
  · exact block_82_verified n (Finset.mem_range.mpr h82) h81
  rcases Nat.lt_or_ge n 83000001 with h83 | h83
  · exact block_83_verified n (Finset.mem_range.mpr h83) h82
  rcases Nat.lt_or_ge n 84000001 with h84 | h84
  · exact block_84_verified n (Finset.mem_range.mpr h84) h83
  rcases Nat.lt_or_ge n 85000001 with h85 | h85
  · exact block_85_verified n (Finset.mem_range.mpr h85) h84
  rcases Nat.lt_or_ge n 86000001 with h86 | h86
  · exact block_86_verified n (Finset.mem_range.mpr h86) h85
  rcases Nat.lt_or_ge n 87000001 with h87 | h87
  · exact block_87_verified n (Finset.mem_range.mpr h87) h86
  rcases Nat.lt_or_ge n 88000001 with h88 | h88
  · exact block_88_verified n (Finset.mem_range.mpr h88) h87
  rcases Nat.lt_or_ge n 89000001 with h89 | h89
  · exact block_89_verified n (Finset.mem_range.mpr h89) h88
  rcases Nat.lt_or_ge n 90000001 with h90 | h90
  · exact block_90_verified n (Finset.mem_range.mpr h90) h89
  rcases Nat.lt_or_ge n 91000001 with h91 | h91
  · exact block_91_verified n (Finset.mem_range.mpr h91) h90
  rcases Nat.lt_or_ge n 92000001 with h92 | h92
  · exact block_92_verified n (Finset.mem_range.mpr h92) h91
  rcases Nat.lt_or_ge n 93000001 with h93 | h93
  · exact block_93_verified n (Finset.mem_range.mpr h93) h92
  rcases Nat.lt_or_ge n 94000001 with h94 | h94
  · exact block_94_verified n (Finset.mem_range.mpr h94) h93
  rcases Nat.lt_or_ge n 95000001 with h95 | h95
  · exact block_95_verified n (Finset.mem_range.mpr h95) h94
  rcases Nat.lt_or_ge n 96000001 with h96 | h96
  · exact block_96_verified n (Finset.mem_range.mpr h96) h95
  rcases Nat.lt_or_ge n 97000001 with h97 | h97
  · exact block_97_verified n (Finset.mem_range.mpr h97) h96
  rcases Nat.lt_or_ge n 98000001 with h98 | h98
  · exact block_98_verified n (Finset.mem_range.mpr h98) h97
  rcases Nat.lt_or_ge n 99000001 with h99 | h99
  · exact block_99_verified n (Finset.mem_range.mpr h99) h98
  · have hnK : n < 100000001 := Finset.mem_range.mp hn
    exact block_100_verified n (Finset.mem_range.mpr hnK) h99

end Collatz