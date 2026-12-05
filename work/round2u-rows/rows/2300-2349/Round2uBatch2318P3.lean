import Round2uBatch2318Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2318G144 : Budget r2318Packed 2318 r2318Den 2304 16 37 := by decide +kernel
private theorem r2318G145 : Budget r2318Packed 2318 r2318Den 2320 16 29 := by decide +kernel
private theorem r2318G146 : Budget r2318Packed 2318 r2318Den 2336 16 27 := by decide +kernel
private theorem r2318G147 : Budget r2318Packed 2318 r2318Den 2352 16 19 := by decide +kernel
private theorem r2318G148 : Budget r2318Packed 2318 r2318Den 2368 16 9 := by decide +kernel
private theorem r2318G149 : Budget r2318Packed 2318 r2318Den 2384 16 7 := by decide +kernel
private theorem r2318G150 : Budget r2318Packed 2318 r2318Den 2400 16 6 := by decide +kernel
private theorem r2318G151 : Budget r2318Packed 2318 r2318Den 2416 16 4 := by decide +kernel
private theorem r2318G152 : Budget r2318Packed 2318 r2318Den 2432 16 3 := by decide +kernel
private theorem r2318G153 : Budget r2318Packed 2318 r2318Den 2448 16 5 := by decide +kernel
private theorem r2318G154 : Budget r2318Packed 2318 r2318Den 2464 16 2 := by decide +kernel
private theorem r2318G155 : Budget r2318Packed 2318 r2318Den 2480 16 4 := by decide +kernel
private theorem r2318G156 : Budget r2318Packed 2318 r2318Den 2496 16 4 := by decide +kernel
private theorem r2318G157 : Budget r2318Packed 2318 r2318Den 2512 16 4 := by decide +kernel
private theorem r2318G158 : Budget r2318Packed 2318 r2318Den 2528 16 7 := by decide +kernel
private theorem r2318G159 : Budget r2318Packed 2318 r2318Den 2544 16 8 := by decide +kernel
private theorem r2318G160 : Budget r2318Packed 2318 r2318Den 2560 16 8 := by decide +kernel
private theorem r2318G161 : Budget r2318Packed 2318 r2318Den 2576 16 11 := by decide +kernel
private theorem r2318G162 : Budget r2318Packed 2318 r2318Den 2592 16 19 := by decide +kernel
private theorem r2318G163 : Budget r2318Packed 2318 r2318Den 2608 16 16 := by decide +kernel
private theorem r2318G164 : Budget r2318Packed 2318 r2318Den 2624 16 15 := by decide +kernel
private theorem r2318G165 : Budget r2318Packed 2318 r2318Den 2640 16 33 := by decide +kernel
private theorem r2318G166 : Budget r2318Packed 2318 r2318Den 2656 16 61 := by decide +kernel
private theorem r2318G167 : Budget r2318Packed 2318 r2318Den 2672 16 44 := by decide +kernel
private theorem r2318G168 : Budget r2318Packed 2318 r2318Den 2688 16 1 := by decide +kernel
private theorem r2318G169 : Budget r2318Packed 2318 r2318Den 2704 4 0 := by decide +kernel
private theorem r2318S2304N32 : Budget r2318Packed 2318 r2318Den 2304 32 66 := @join r2318Packed 2318 r2318Den 2304 16 16 37 29 r2318G144 r2318G145
private theorem r2318S2336N32 : Budget r2318Packed 2318 r2318Den 2336 32 46 := @join r2318Packed 2318 r2318Den 2336 16 16 27 19 r2318G146 r2318G147
private theorem r2318S2368N32 : Budget r2318Packed 2318 r2318Den 2368 32 16 := @join r2318Packed 2318 r2318Den 2368 16 16 9 7 r2318G148 r2318G149
private theorem r2318S2400N32 : Budget r2318Packed 2318 r2318Den 2400 32 10 := @join r2318Packed 2318 r2318Den 2400 16 16 6 4 r2318G150 r2318G151
private theorem r2318S2432N32 : Budget r2318Packed 2318 r2318Den 2432 32 8 := @join r2318Packed 2318 r2318Den 2432 16 16 3 5 r2318G152 r2318G153
private theorem r2318S2464N32 : Budget r2318Packed 2318 r2318Den 2464 32 6 := @join r2318Packed 2318 r2318Den 2464 16 16 2 4 r2318G154 r2318G155
private theorem r2318S2496N32 : Budget r2318Packed 2318 r2318Den 2496 32 8 := @join r2318Packed 2318 r2318Den 2496 16 16 4 4 r2318G156 r2318G157
private theorem r2318S2528N32 : Budget r2318Packed 2318 r2318Den 2528 32 15 := @join r2318Packed 2318 r2318Den 2528 16 16 7 8 r2318G158 r2318G159
private theorem r2318S2560N32 : Budget r2318Packed 2318 r2318Den 2560 32 19 := @join r2318Packed 2318 r2318Den 2560 16 16 8 11 r2318G160 r2318G161
private theorem r2318S2592N32 : Budget r2318Packed 2318 r2318Den 2592 32 35 := @join r2318Packed 2318 r2318Den 2592 16 16 19 16 r2318G162 r2318G163
private theorem r2318S2624N32 : Budget r2318Packed 2318 r2318Den 2624 32 48 := @join r2318Packed 2318 r2318Den 2624 16 16 15 33 r2318G164 r2318G165
private theorem r2318S2656N32 : Budget r2318Packed 2318 r2318Den 2656 32 105 := @join r2318Packed 2318 r2318Den 2656 16 16 61 44 r2318G166 r2318G167
private theorem r2318S2688N20 : Budget r2318Packed 2318 r2318Den 2688 20 1 := @join r2318Packed 2318 r2318Den 2688 16 4 1 0 r2318G168 r2318G169
private theorem r2318S2304N64 : Budget r2318Packed 2318 r2318Den 2304 64 112 := @join r2318Packed 2318 r2318Den 2304 32 32 66 46 r2318S2304N32 r2318S2336N32
private theorem r2318S2368N64 : Budget r2318Packed 2318 r2318Den 2368 64 26 := @join r2318Packed 2318 r2318Den 2368 32 32 16 10 r2318S2368N32 r2318S2400N32
private theorem r2318S2432N64 : Budget r2318Packed 2318 r2318Den 2432 64 14 := @join r2318Packed 2318 r2318Den 2432 32 32 8 6 r2318S2432N32 r2318S2464N32
private theorem r2318S2496N64 : Budget r2318Packed 2318 r2318Den 2496 64 23 := @join r2318Packed 2318 r2318Den 2496 32 32 8 15 r2318S2496N32 r2318S2528N32
private theorem r2318S2560N64 : Budget r2318Packed 2318 r2318Den 2560 64 54 := @join r2318Packed 2318 r2318Den 2560 32 32 19 35 r2318S2560N32 r2318S2592N32
private theorem r2318S2624N64 : Budget r2318Packed 2318 r2318Den 2624 64 153 := @join r2318Packed 2318 r2318Den 2624 32 32 48 105 r2318S2624N32 r2318S2656N32
private theorem r2318S2304N128 : Budget r2318Packed 2318 r2318Den 2304 128 138 := @join r2318Packed 2318 r2318Den 2304 64 64 112 26 r2318S2304N64 r2318S2368N64
private theorem r2318S2432N128 : Budget r2318Packed 2318 r2318Den 2432 128 37 := @join r2318Packed 2318 r2318Den 2432 64 64 14 23 r2318S2432N64 r2318S2496N64
private theorem r2318S2560N128 : Budget r2318Packed 2318 r2318Den 2560 128 207 := @join r2318Packed 2318 r2318Den 2560 64 64 54 153 r2318S2560N64 r2318S2624N64
private theorem r2318S2304N256 : Budget r2318Packed 2318 r2318Den 2304 256 175 := @join r2318Packed 2318 r2318Den 2304 128 128 138 37 r2318S2304N128 r2318S2432N128
private theorem r2318S2560N148 : Budget r2318Packed 2318 r2318Den 2560 148 208 := @join r2318Packed 2318 r2318Den 2560 128 20 207 1 r2318S2560N128 r2318S2688N20
private theorem r2318S2304N404 : Budget r2318Packed 2318 r2318Den 2304 404 383 := @join r2318Packed 2318 r2318Den 2304 256 148 175 208 r2318S2304N256 r2318S2560N148
theorem r2318Part3 : Budget r2318Packed 2318 r2318Den 2304 404 383 := r2318S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
