import Round2uBatch2429Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2429G144 : Budget r2429Packed 2429 r2429Den 2304 16 1 := by decide +kernel
private theorem r2429G145 : Budget r2429Packed 2429 r2429Den 2320 16 1 := by decide +kernel
private theorem r2429G146 : Budget r2429Packed 2429 r2429Den 2336 16 1 := by decide +kernel
private theorem r2429G147 : Budget r2429Packed 2429 r2429Den 2352 16 1 := by decide +kernel
private theorem r2429G148 : Budget r2429Packed 2429 r2429Den 2368 16 2 := by decide +kernel
private theorem r2429G149 : Budget r2429Packed 2429 r2429Den 2384 16 59 := by decide +kernel
private theorem r2429G150 : Budget r2429Packed 2429 r2429Den 2400 16 63 := by decide +kernel
private theorem r2429G151 : Budget r2429Packed 2429 r2429Den 2416 16 33 := by decide +kernel
private theorem r2429G152 : Budget r2429Packed 2429 r2429Den 2432 16 60 := by decide +kernel
private theorem r2429G153 : Budget r2429Packed 2429 r2429Den 2448 16 28 := by decide +kernel
private theorem r2429G154 : Budget r2429Packed 2429 r2429Den 2464 16 27 := by decide +kernel
private theorem r2429G155 : Budget r2429Packed 2429 r2429Den 2480 16 27 := by decide +kernel
private theorem r2429G156 : Budget r2429Packed 2429 r2429Den 2496 16 26 := by decide +kernel
private theorem r2429G157 : Budget r2429Packed 2429 r2429Den 2512 16 32 := by decide +kernel
private theorem r2429G158 : Budget r2429Packed 2429 r2429Den 2528 16 46 := by decide +kernel
private theorem r2429G159 : Budget r2429Packed 2429 r2429Den 2544 16 67 := by decide +kernel
private theorem r2429G160 : Budget r2429Packed 2429 r2429Den 2560 16 57 := by decide +kernel
private theorem r2429G161 : Budget r2429Packed 2429 r2429Den 2576 16 72 := by decide +kernel
private theorem r2429G162 : Budget r2429Packed 2429 r2429Den 2592 16 80 := by decide +kernel
private theorem r2429G163 : Budget r2429Packed 2429 r2429Den 2608 16 180 := by decide +kernel
private theorem r2429G164 : Budget r2429Packed 2429 r2429Den 2624 16 151 := by decide +kernel
private theorem r2429G165 : Budget r2429Packed 2429 r2429Den 2640 16 269 := by decide +kernel
private theorem r2429G166 : Budget r2429Packed 2429 r2429Den 2656 16 329 := by decide +kernel
private theorem r2429G167 : Budget r2429Packed 2429 r2429Den 2672 16 421 := by decide +kernel
private theorem r2429G168 : Budget r2429Packed 2429 r2429Den 2688 16 8 := by decide +kernel
private theorem r2429G169 : Budget r2429Packed 2429 r2429Den 2704 4 0 := by decide +kernel
private theorem r2429S2304N32 : Budget r2429Packed 2429 r2429Den 2304 32 2 := @join r2429Packed 2429 r2429Den 2304 16 16 1 1 r2429G144 r2429G145
private theorem r2429S2336N32 : Budget r2429Packed 2429 r2429Den 2336 32 2 := @join r2429Packed 2429 r2429Den 2336 16 16 1 1 r2429G146 r2429G147
private theorem r2429S2368N32 : Budget r2429Packed 2429 r2429Den 2368 32 61 := @join r2429Packed 2429 r2429Den 2368 16 16 2 59 r2429G148 r2429G149
private theorem r2429S2400N32 : Budget r2429Packed 2429 r2429Den 2400 32 96 := @join r2429Packed 2429 r2429Den 2400 16 16 63 33 r2429G150 r2429G151
private theorem r2429S2432N32 : Budget r2429Packed 2429 r2429Den 2432 32 88 := @join r2429Packed 2429 r2429Den 2432 16 16 60 28 r2429G152 r2429G153
private theorem r2429S2464N32 : Budget r2429Packed 2429 r2429Den 2464 32 54 := @join r2429Packed 2429 r2429Den 2464 16 16 27 27 r2429G154 r2429G155
private theorem r2429S2496N32 : Budget r2429Packed 2429 r2429Den 2496 32 58 := @join r2429Packed 2429 r2429Den 2496 16 16 26 32 r2429G156 r2429G157
private theorem r2429S2528N32 : Budget r2429Packed 2429 r2429Den 2528 32 113 := @join r2429Packed 2429 r2429Den 2528 16 16 46 67 r2429G158 r2429G159
private theorem r2429S2560N32 : Budget r2429Packed 2429 r2429Den 2560 32 129 := @join r2429Packed 2429 r2429Den 2560 16 16 57 72 r2429G160 r2429G161
private theorem r2429S2592N32 : Budget r2429Packed 2429 r2429Den 2592 32 260 := @join r2429Packed 2429 r2429Den 2592 16 16 80 180 r2429G162 r2429G163
private theorem r2429S2624N32 : Budget r2429Packed 2429 r2429Den 2624 32 420 := @join r2429Packed 2429 r2429Den 2624 16 16 151 269 r2429G164 r2429G165
private theorem r2429S2656N32 : Budget r2429Packed 2429 r2429Den 2656 32 750 := @join r2429Packed 2429 r2429Den 2656 16 16 329 421 r2429G166 r2429G167
private theorem r2429S2688N20 : Budget r2429Packed 2429 r2429Den 2688 20 8 := @join r2429Packed 2429 r2429Den 2688 16 4 8 0 r2429G168 r2429G169
private theorem r2429S2304N64 : Budget r2429Packed 2429 r2429Den 2304 64 4 := @join r2429Packed 2429 r2429Den 2304 32 32 2 2 r2429S2304N32 r2429S2336N32
private theorem r2429S2368N64 : Budget r2429Packed 2429 r2429Den 2368 64 157 := @join r2429Packed 2429 r2429Den 2368 32 32 61 96 r2429S2368N32 r2429S2400N32
private theorem r2429S2432N64 : Budget r2429Packed 2429 r2429Den 2432 64 142 := @join r2429Packed 2429 r2429Den 2432 32 32 88 54 r2429S2432N32 r2429S2464N32
private theorem r2429S2496N64 : Budget r2429Packed 2429 r2429Den 2496 64 171 := @join r2429Packed 2429 r2429Den 2496 32 32 58 113 r2429S2496N32 r2429S2528N32
private theorem r2429S2560N64 : Budget r2429Packed 2429 r2429Den 2560 64 389 := @join r2429Packed 2429 r2429Den 2560 32 32 129 260 r2429S2560N32 r2429S2592N32
private theorem r2429S2624N64 : Budget r2429Packed 2429 r2429Den 2624 64 1170 := @join r2429Packed 2429 r2429Den 2624 32 32 420 750 r2429S2624N32 r2429S2656N32
private theorem r2429S2304N128 : Budget r2429Packed 2429 r2429Den 2304 128 161 := @join r2429Packed 2429 r2429Den 2304 64 64 4 157 r2429S2304N64 r2429S2368N64
private theorem r2429S2432N128 : Budget r2429Packed 2429 r2429Den 2432 128 313 := @join r2429Packed 2429 r2429Den 2432 64 64 142 171 r2429S2432N64 r2429S2496N64
private theorem r2429S2560N128 : Budget r2429Packed 2429 r2429Den 2560 128 1559 := @join r2429Packed 2429 r2429Den 2560 64 64 389 1170 r2429S2560N64 r2429S2624N64
private theorem r2429S2304N256 : Budget r2429Packed 2429 r2429Den 2304 256 474 := @join r2429Packed 2429 r2429Den 2304 128 128 161 313 r2429S2304N128 r2429S2432N128
private theorem r2429S2560N148 : Budget r2429Packed 2429 r2429Den 2560 148 1567 := @join r2429Packed 2429 r2429Den 2560 128 20 1559 8 r2429S2560N128 r2429S2688N20
private theorem r2429S2304N404 : Budget r2429Packed 2429 r2429Den 2304 404 2041 := @join r2429Packed 2429 r2429Den 2304 256 148 474 1567 r2429S2304N256 r2429S2560N148
theorem r2429Part3 : Budget r2429Packed 2429 r2429Den 2304 404 2041 := r2429S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
