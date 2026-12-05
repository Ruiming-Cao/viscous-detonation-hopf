import Round2uBatch2584Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2584G144 : Budget r2584Packed 2584 r2584Den 2304 16 1 := by decide +kernel
private theorem r2584G145 : Budget r2584Packed 2584 r2584Den 2320 16 1 := by decide +kernel
private theorem r2584G146 : Budget r2584Packed 2584 r2584Den 2336 16 1 := by decide +kernel
private theorem r2584G147 : Budget r2584Packed 2584 r2584Den 2352 16 1 := by decide +kernel
private theorem r2584G148 : Budget r2584Packed 2584 r2584Den 2368 16 1 := by decide +kernel
private theorem r2584G149 : Budget r2584Packed 2584 r2584Den 2384 16 14 := by decide +kernel
private theorem r2584G150 : Budget r2584Packed 2584 r2584Den 2400 16 24 := by decide +kernel
private theorem r2584G151 : Budget r2584Packed 2584 r2584Den 2416 16 10 := by decide +kernel
private theorem r2584G152 : Budget r2584Packed 2584 r2584Den 2432 16 16 := by decide +kernel
private theorem r2584G153 : Budget r2584Packed 2584 r2584Den 2448 16 13 := by decide +kernel
private theorem r2584G154 : Budget r2584Packed 2584 r2584Den 2464 16 12 := by decide +kernel
private theorem r2584G155 : Budget r2584Packed 2584 r2584Den 2480 16 7 := by decide +kernel
private theorem r2584G156 : Budget r2584Packed 2584 r2584Den 2496 16 10 := by decide +kernel
private theorem r2584G157 : Budget r2584Packed 2584 r2584Den 2512 16 18 := by decide +kernel
private theorem r2584G158 : Budget r2584Packed 2584 r2584Den 2528 16 10 := by decide +kernel
private theorem r2584G159 : Budget r2584Packed 2584 r2584Den 2544 16 31 := by decide +kernel
private theorem r2584G160 : Budget r2584Packed 2584 r2584Den 2560 16 27 := by decide +kernel
private theorem r2584G161 : Budget r2584Packed 2584 r2584Den 2576 16 22 := by decide +kernel
private theorem r2584G162 : Budget r2584Packed 2584 r2584Den 2592 16 42 := by decide +kernel
private theorem r2584G163 : Budget r2584Packed 2584 r2584Den 2608 16 49 := by decide +kernel
private theorem r2584G164 : Budget r2584Packed 2584 r2584Den 2624 16 48 := by decide +kernel
private theorem r2584G165 : Budget r2584Packed 2584 r2584Den 2640 16 70 := by decide +kernel
private theorem r2584G166 : Budget r2584Packed 2584 r2584Den 2656 16 116 := by decide +kernel
private theorem r2584G167 : Budget r2584Packed 2584 r2584Den 2672 16 89 := by decide +kernel
private theorem r2584G168 : Budget r2584Packed 2584 r2584Den 2688 16 3 := by decide +kernel
private theorem r2584G169 : Budget r2584Packed 2584 r2584Den 2704 4 0 := by decide +kernel
private theorem r2584S2304N32 : Budget r2584Packed 2584 r2584Den 2304 32 2 := @join r2584Packed 2584 r2584Den 2304 16 16 1 1 r2584G144 r2584G145
private theorem r2584S2336N32 : Budget r2584Packed 2584 r2584Den 2336 32 2 := @join r2584Packed 2584 r2584Den 2336 16 16 1 1 r2584G146 r2584G147
private theorem r2584S2368N32 : Budget r2584Packed 2584 r2584Den 2368 32 15 := @join r2584Packed 2584 r2584Den 2368 16 16 1 14 r2584G148 r2584G149
private theorem r2584S2400N32 : Budget r2584Packed 2584 r2584Den 2400 32 34 := @join r2584Packed 2584 r2584Den 2400 16 16 24 10 r2584G150 r2584G151
private theorem r2584S2432N32 : Budget r2584Packed 2584 r2584Den 2432 32 29 := @join r2584Packed 2584 r2584Den 2432 16 16 16 13 r2584G152 r2584G153
private theorem r2584S2464N32 : Budget r2584Packed 2584 r2584Den 2464 32 19 := @join r2584Packed 2584 r2584Den 2464 16 16 12 7 r2584G154 r2584G155
private theorem r2584S2496N32 : Budget r2584Packed 2584 r2584Den 2496 32 28 := @join r2584Packed 2584 r2584Den 2496 16 16 10 18 r2584G156 r2584G157
private theorem r2584S2528N32 : Budget r2584Packed 2584 r2584Den 2528 32 41 := @join r2584Packed 2584 r2584Den 2528 16 16 10 31 r2584G158 r2584G159
private theorem r2584S2560N32 : Budget r2584Packed 2584 r2584Den 2560 32 49 := @join r2584Packed 2584 r2584Den 2560 16 16 27 22 r2584G160 r2584G161
private theorem r2584S2592N32 : Budget r2584Packed 2584 r2584Den 2592 32 91 := @join r2584Packed 2584 r2584Den 2592 16 16 42 49 r2584G162 r2584G163
private theorem r2584S2624N32 : Budget r2584Packed 2584 r2584Den 2624 32 118 := @join r2584Packed 2584 r2584Den 2624 16 16 48 70 r2584G164 r2584G165
private theorem r2584S2656N32 : Budget r2584Packed 2584 r2584Den 2656 32 205 := @join r2584Packed 2584 r2584Den 2656 16 16 116 89 r2584G166 r2584G167
private theorem r2584S2688N20 : Budget r2584Packed 2584 r2584Den 2688 20 3 := @join r2584Packed 2584 r2584Den 2688 16 4 3 0 r2584G168 r2584G169
private theorem r2584S2304N64 : Budget r2584Packed 2584 r2584Den 2304 64 4 := @join r2584Packed 2584 r2584Den 2304 32 32 2 2 r2584S2304N32 r2584S2336N32
private theorem r2584S2368N64 : Budget r2584Packed 2584 r2584Den 2368 64 49 := @join r2584Packed 2584 r2584Den 2368 32 32 15 34 r2584S2368N32 r2584S2400N32
private theorem r2584S2432N64 : Budget r2584Packed 2584 r2584Den 2432 64 48 := @join r2584Packed 2584 r2584Den 2432 32 32 29 19 r2584S2432N32 r2584S2464N32
private theorem r2584S2496N64 : Budget r2584Packed 2584 r2584Den 2496 64 69 := @join r2584Packed 2584 r2584Den 2496 32 32 28 41 r2584S2496N32 r2584S2528N32
private theorem r2584S2560N64 : Budget r2584Packed 2584 r2584Den 2560 64 140 := @join r2584Packed 2584 r2584Den 2560 32 32 49 91 r2584S2560N32 r2584S2592N32
private theorem r2584S2624N64 : Budget r2584Packed 2584 r2584Den 2624 64 323 := @join r2584Packed 2584 r2584Den 2624 32 32 118 205 r2584S2624N32 r2584S2656N32
private theorem r2584S2304N128 : Budget r2584Packed 2584 r2584Den 2304 128 53 := @join r2584Packed 2584 r2584Den 2304 64 64 4 49 r2584S2304N64 r2584S2368N64
private theorem r2584S2432N128 : Budget r2584Packed 2584 r2584Den 2432 128 117 := @join r2584Packed 2584 r2584Den 2432 64 64 48 69 r2584S2432N64 r2584S2496N64
private theorem r2584S2560N128 : Budget r2584Packed 2584 r2584Den 2560 128 463 := @join r2584Packed 2584 r2584Den 2560 64 64 140 323 r2584S2560N64 r2584S2624N64
private theorem r2584S2304N256 : Budget r2584Packed 2584 r2584Den 2304 256 170 := @join r2584Packed 2584 r2584Den 2304 128 128 53 117 r2584S2304N128 r2584S2432N128
private theorem r2584S2560N148 : Budget r2584Packed 2584 r2584Den 2560 148 466 := @join r2584Packed 2584 r2584Den 2560 128 20 463 3 r2584S2560N128 r2584S2688N20
private theorem r2584S2304N404 : Budget r2584Packed 2584 r2584Den 2304 404 636 := @join r2584Packed 2584 r2584Den 2304 256 148 170 466 r2584S2304N256 r2584S2560N148
theorem r2584Part3 : Budget r2584Packed 2584 r2584Den 2304 404 636 := r2584S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
