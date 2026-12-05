import Round2uBatch2499Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2499G144 : Budget r2499Packed 2499 r2499Den 2304 16 1 := by decide +kernel
private theorem r2499G145 : Budget r2499Packed 2499 r2499Den 2320 16 1 := by decide +kernel
private theorem r2499G146 : Budget r2499Packed 2499 r2499Den 2336 16 1 := by decide +kernel
private theorem r2499G147 : Budget r2499Packed 2499 r2499Den 2352 16 1 := by decide +kernel
private theorem r2499G148 : Budget r2499Packed 2499 r2499Den 2368 16 2 := by decide +kernel
private theorem r2499G149 : Budget r2499Packed 2499 r2499Den 2384 16 50 := by decide +kernel
private theorem r2499G150 : Budget r2499Packed 2499 r2499Den 2400 16 43 := by decide +kernel
private theorem r2499G151 : Budget r2499Packed 2499 r2499Den 2416 16 38 := by decide +kernel
private theorem r2499G152 : Budget r2499Packed 2499 r2499Den 2432 16 43 := by decide +kernel
private theorem r2499G153 : Budget r2499Packed 2499 r2499Den 2448 16 50 := by decide +kernel
private theorem r2499G154 : Budget r2499Packed 2499 r2499Den 2464 16 25 := by decide +kernel
private theorem r2499G155 : Budget r2499Packed 2499 r2499Den 2480 16 96 := by decide +kernel
private theorem r2499G156 : Budget r2499Packed 2499 r2499Den 2496 16 37 := by decide +kernel
private theorem r2499G157 : Budget r2499Packed 2499 r2499Den 2512 16 30 := by decide +kernel
private theorem r2499G158 : Budget r2499Packed 2499 r2499Den 2528 16 44 := by decide +kernel
private theorem r2499G159 : Budget r2499Packed 2499 r2499Den 2544 16 47 := by decide +kernel
private theorem r2499G160 : Budget r2499Packed 2499 r2499Den 2560 16 75 := by decide +kernel
private theorem r2499G161 : Budget r2499Packed 2499 r2499Den 2576 16 71 := by decide +kernel
private theorem r2499G162 : Budget r2499Packed 2499 r2499Den 2592 16 71 := by decide +kernel
private theorem r2499G163 : Budget r2499Packed 2499 r2499Den 2608 16 102 := by decide +kernel
private theorem r2499G164 : Budget r2499Packed 2499 r2499Den 2624 16 148 := by decide +kernel
private theorem r2499G165 : Budget r2499Packed 2499 r2499Den 2640 16 238 := by decide +kernel
private theorem r2499G166 : Budget r2499Packed 2499 r2499Den 2656 16 162 := by decide +kernel
private theorem r2499G167 : Budget r2499Packed 2499 r2499Den 2672 16 323 := by decide +kernel
private theorem r2499G168 : Budget r2499Packed 2499 r2499Den 2688 16 5 := by decide +kernel
private theorem r2499G169 : Budget r2499Packed 2499 r2499Den 2704 4 0 := by decide +kernel
private theorem r2499S2304N32 : Budget r2499Packed 2499 r2499Den 2304 32 2 := @join r2499Packed 2499 r2499Den 2304 16 16 1 1 r2499G144 r2499G145
private theorem r2499S2336N32 : Budget r2499Packed 2499 r2499Den 2336 32 2 := @join r2499Packed 2499 r2499Den 2336 16 16 1 1 r2499G146 r2499G147
private theorem r2499S2368N32 : Budget r2499Packed 2499 r2499Den 2368 32 52 := @join r2499Packed 2499 r2499Den 2368 16 16 2 50 r2499G148 r2499G149
private theorem r2499S2400N32 : Budget r2499Packed 2499 r2499Den 2400 32 81 := @join r2499Packed 2499 r2499Den 2400 16 16 43 38 r2499G150 r2499G151
private theorem r2499S2432N32 : Budget r2499Packed 2499 r2499Den 2432 32 93 := @join r2499Packed 2499 r2499Den 2432 16 16 43 50 r2499G152 r2499G153
private theorem r2499S2464N32 : Budget r2499Packed 2499 r2499Den 2464 32 121 := @join r2499Packed 2499 r2499Den 2464 16 16 25 96 r2499G154 r2499G155
private theorem r2499S2496N32 : Budget r2499Packed 2499 r2499Den 2496 32 67 := @join r2499Packed 2499 r2499Den 2496 16 16 37 30 r2499G156 r2499G157
private theorem r2499S2528N32 : Budget r2499Packed 2499 r2499Den 2528 32 91 := @join r2499Packed 2499 r2499Den 2528 16 16 44 47 r2499G158 r2499G159
private theorem r2499S2560N32 : Budget r2499Packed 2499 r2499Den 2560 32 146 := @join r2499Packed 2499 r2499Den 2560 16 16 75 71 r2499G160 r2499G161
private theorem r2499S2592N32 : Budget r2499Packed 2499 r2499Den 2592 32 173 := @join r2499Packed 2499 r2499Den 2592 16 16 71 102 r2499G162 r2499G163
private theorem r2499S2624N32 : Budget r2499Packed 2499 r2499Den 2624 32 386 := @join r2499Packed 2499 r2499Den 2624 16 16 148 238 r2499G164 r2499G165
private theorem r2499S2656N32 : Budget r2499Packed 2499 r2499Den 2656 32 485 := @join r2499Packed 2499 r2499Den 2656 16 16 162 323 r2499G166 r2499G167
private theorem r2499S2688N20 : Budget r2499Packed 2499 r2499Den 2688 20 5 := @join r2499Packed 2499 r2499Den 2688 16 4 5 0 r2499G168 r2499G169
private theorem r2499S2304N64 : Budget r2499Packed 2499 r2499Den 2304 64 4 := @join r2499Packed 2499 r2499Den 2304 32 32 2 2 r2499S2304N32 r2499S2336N32
private theorem r2499S2368N64 : Budget r2499Packed 2499 r2499Den 2368 64 133 := @join r2499Packed 2499 r2499Den 2368 32 32 52 81 r2499S2368N32 r2499S2400N32
private theorem r2499S2432N64 : Budget r2499Packed 2499 r2499Den 2432 64 214 := @join r2499Packed 2499 r2499Den 2432 32 32 93 121 r2499S2432N32 r2499S2464N32
private theorem r2499S2496N64 : Budget r2499Packed 2499 r2499Den 2496 64 158 := @join r2499Packed 2499 r2499Den 2496 32 32 67 91 r2499S2496N32 r2499S2528N32
private theorem r2499S2560N64 : Budget r2499Packed 2499 r2499Den 2560 64 319 := @join r2499Packed 2499 r2499Den 2560 32 32 146 173 r2499S2560N32 r2499S2592N32
private theorem r2499S2624N64 : Budget r2499Packed 2499 r2499Den 2624 64 871 := @join r2499Packed 2499 r2499Den 2624 32 32 386 485 r2499S2624N32 r2499S2656N32
private theorem r2499S2304N128 : Budget r2499Packed 2499 r2499Den 2304 128 137 := @join r2499Packed 2499 r2499Den 2304 64 64 4 133 r2499S2304N64 r2499S2368N64
private theorem r2499S2432N128 : Budget r2499Packed 2499 r2499Den 2432 128 372 := @join r2499Packed 2499 r2499Den 2432 64 64 214 158 r2499S2432N64 r2499S2496N64
private theorem r2499S2560N128 : Budget r2499Packed 2499 r2499Den 2560 128 1190 := @join r2499Packed 2499 r2499Den 2560 64 64 319 871 r2499S2560N64 r2499S2624N64
private theorem r2499S2304N256 : Budget r2499Packed 2499 r2499Den 2304 256 509 := @join r2499Packed 2499 r2499Den 2304 128 128 137 372 r2499S2304N128 r2499S2432N128
private theorem r2499S2560N148 : Budget r2499Packed 2499 r2499Den 2560 148 1195 := @join r2499Packed 2499 r2499Den 2560 128 20 1190 5 r2499S2560N128 r2499S2688N20
private theorem r2499S2304N404 : Budget r2499Packed 2499 r2499Den 2304 404 1704 := @join r2499Packed 2499 r2499Den 2304 256 148 509 1195 r2499S2304N256 r2499S2560N148
theorem r2499Part3 : Budget r2499Packed 2499 r2499Den 2304 404 1704 := r2499S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
