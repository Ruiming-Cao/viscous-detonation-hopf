import Round2uBatch2470Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2470G144 : Budget r2470Packed 2470 r2470Den 2304 16 1 := by decide +kernel
private theorem r2470G145 : Budget r2470Packed 2470 r2470Den 2320 16 1 := by decide +kernel
private theorem r2470G146 : Budget r2470Packed 2470 r2470Den 2336 16 1 := by decide +kernel
private theorem r2470G147 : Budget r2470Packed 2470 r2470Den 2352 16 1 := by decide +kernel
private theorem r2470G148 : Budget r2470Packed 2470 r2470Den 2368 16 3 := by decide +kernel
private theorem r2470G149 : Budget r2470Packed 2470 r2470Den 2384 16 162 := by decide +kernel
private theorem r2470G150 : Budget r2470Packed 2470 r2470Den 2400 16 118 := by decide +kernel
private theorem r2470G151 : Budget r2470Packed 2470 r2470Den 2416 16 114 := by decide +kernel
private theorem r2470G152 : Budget r2470Packed 2470 r2470Den 2432 16 177 := by decide +kernel
private theorem r2470G153 : Budget r2470Packed 2470 r2470Den 2448 16 82 := by decide +kernel
private theorem r2470G154 : Budget r2470Packed 2470 r2470Den 2464 16 63 := by decide +kernel
private theorem r2470G155 : Budget r2470Packed 2470 r2470Den 2480 16 75 := by decide +kernel
private theorem r2470G156 : Budget r2470Packed 2470 r2470Den 2496 16 108 := by decide +kernel
private theorem r2470G157 : Budget r2470Packed 2470 r2470Den 2512 16 135 := by decide +kernel
private theorem r2470G158 : Budget r2470Packed 2470 r2470Den 2528 16 62 := by decide +kernel
private theorem r2470G159 : Budget r2470Packed 2470 r2470Den 2544 16 270 := by decide +kernel
private theorem r2470G160 : Budget r2470Packed 2470 r2470Den 2560 16 211 := by decide +kernel
private theorem r2470G161 : Budget r2470Packed 2470 r2470Den 2576 16 193 := by decide +kernel
private theorem r2470G162 : Budget r2470Packed 2470 r2470Den 2592 16 392 := by decide +kernel
private theorem r2470G163 : Budget r2470Packed 2470 r2470Den 2608 16 374 := by decide +kernel
private theorem r2470G164 : Budget r2470Packed 2470 r2470Den 2624 16 426 := by decide +kernel
private theorem r2470G165 : Budget r2470Packed 2470 r2470Den 2640 16 693 := by decide +kernel
private theorem r2470G166 : Budget r2470Packed 2470 r2470Den 2656 16 794 := by decide +kernel
private theorem r2470G167 : Budget r2470Packed 2470 r2470Den 2672 16 719 := by decide +kernel
private theorem r2470G168 : Budget r2470Packed 2470 r2470Den 2688 16 18 := by decide +kernel
private theorem r2470G169 : Budget r2470Packed 2470 r2470Den 2704 4 0 := by decide +kernel
private theorem r2470S2304N32 : Budget r2470Packed 2470 r2470Den 2304 32 2 := @join r2470Packed 2470 r2470Den 2304 16 16 1 1 r2470G144 r2470G145
private theorem r2470S2336N32 : Budget r2470Packed 2470 r2470Den 2336 32 2 := @join r2470Packed 2470 r2470Den 2336 16 16 1 1 r2470G146 r2470G147
private theorem r2470S2368N32 : Budget r2470Packed 2470 r2470Den 2368 32 165 := @join r2470Packed 2470 r2470Den 2368 16 16 3 162 r2470G148 r2470G149
private theorem r2470S2400N32 : Budget r2470Packed 2470 r2470Den 2400 32 232 := @join r2470Packed 2470 r2470Den 2400 16 16 118 114 r2470G150 r2470G151
private theorem r2470S2432N32 : Budget r2470Packed 2470 r2470Den 2432 32 259 := @join r2470Packed 2470 r2470Den 2432 16 16 177 82 r2470G152 r2470G153
private theorem r2470S2464N32 : Budget r2470Packed 2470 r2470Den 2464 32 138 := @join r2470Packed 2470 r2470Den 2464 16 16 63 75 r2470G154 r2470G155
private theorem r2470S2496N32 : Budget r2470Packed 2470 r2470Den 2496 32 243 := @join r2470Packed 2470 r2470Den 2496 16 16 108 135 r2470G156 r2470G157
private theorem r2470S2528N32 : Budget r2470Packed 2470 r2470Den 2528 32 332 := @join r2470Packed 2470 r2470Den 2528 16 16 62 270 r2470G158 r2470G159
private theorem r2470S2560N32 : Budget r2470Packed 2470 r2470Den 2560 32 404 := @join r2470Packed 2470 r2470Den 2560 16 16 211 193 r2470G160 r2470G161
private theorem r2470S2592N32 : Budget r2470Packed 2470 r2470Den 2592 32 766 := @join r2470Packed 2470 r2470Den 2592 16 16 392 374 r2470G162 r2470G163
private theorem r2470S2624N32 : Budget r2470Packed 2470 r2470Den 2624 32 1119 := @join r2470Packed 2470 r2470Den 2624 16 16 426 693 r2470G164 r2470G165
private theorem r2470S2656N32 : Budget r2470Packed 2470 r2470Den 2656 32 1513 := @join r2470Packed 2470 r2470Den 2656 16 16 794 719 r2470G166 r2470G167
private theorem r2470S2688N20 : Budget r2470Packed 2470 r2470Den 2688 20 18 := @join r2470Packed 2470 r2470Den 2688 16 4 18 0 r2470G168 r2470G169
private theorem r2470S2304N64 : Budget r2470Packed 2470 r2470Den 2304 64 4 := @join r2470Packed 2470 r2470Den 2304 32 32 2 2 r2470S2304N32 r2470S2336N32
private theorem r2470S2368N64 : Budget r2470Packed 2470 r2470Den 2368 64 397 := @join r2470Packed 2470 r2470Den 2368 32 32 165 232 r2470S2368N32 r2470S2400N32
private theorem r2470S2432N64 : Budget r2470Packed 2470 r2470Den 2432 64 397 := @join r2470Packed 2470 r2470Den 2432 32 32 259 138 r2470S2432N32 r2470S2464N32
private theorem r2470S2496N64 : Budget r2470Packed 2470 r2470Den 2496 64 575 := @join r2470Packed 2470 r2470Den 2496 32 32 243 332 r2470S2496N32 r2470S2528N32
private theorem r2470S2560N64 : Budget r2470Packed 2470 r2470Den 2560 64 1170 := @join r2470Packed 2470 r2470Den 2560 32 32 404 766 r2470S2560N32 r2470S2592N32
private theorem r2470S2624N64 : Budget r2470Packed 2470 r2470Den 2624 64 2632 := @join r2470Packed 2470 r2470Den 2624 32 32 1119 1513 r2470S2624N32 r2470S2656N32
private theorem r2470S2304N128 : Budget r2470Packed 2470 r2470Den 2304 128 401 := @join r2470Packed 2470 r2470Den 2304 64 64 4 397 r2470S2304N64 r2470S2368N64
private theorem r2470S2432N128 : Budget r2470Packed 2470 r2470Den 2432 128 972 := @join r2470Packed 2470 r2470Den 2432 64 64 397 575 r2470S2432N64 r2470S2496N64
private theorem r2470S2560N128 : Budget r2470Packed 2470 r2470Den 2560 128 3802 := @join r2470Packed 2470 r2470Den 2560 64 64 1170 2632 r2470S2560N64 r2470S2624N64
private theorem r2470S2304N256 : Budget r2470Packed 2470 r2470Den 2304 256 1373 := @join r2470Packed 2470 r2470Den 2304 128 128 401 972 r2470S2304N128 r2470S2432N128
private theorem r2470S2560N148 : Budget r2470Packed 2470 r2470Den 2560 148 3820 := @join r2470Packed 2470 r2470Den 2560 128 20 3802 18 r2470S2560N128 r2470S2688N20
private theorem r2470S2304N404 : Budget r2470Packed 2470 r2470Den 2304 404 5193 := @join r2470Packed 2470 r2470Den 2304 256 148 1373 3820 r2470S2304N256 r2470S2560N148
theorem r2470Part3 : Budget r2470Packed 2470 r2470Den 2304 404 5193 := r2470S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
