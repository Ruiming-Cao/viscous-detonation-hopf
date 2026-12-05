import Round2uBatch2536Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2536G144 : Budget r2536Packed 2536 r2536Den 2304 16 1 := by decide +kernel
private theorem r2536G145 : Budget r2536Packed 2536 r2536Den 2320 16 1 := by decide +kernel
private theorem r2536G146 : Budget r2536Packed 2536 r2536Den 2336 16 1 := by decide +kernel
private theorem r2536G147 : Budget r2536Packed 2536 r2536Den 2352 16 1 := by decide +kernel
private theorem r2536G148 : Budget r2536Packed 2536 r2536Den 2368 16 1 := by decide +kernel
private theorem r2536G149 : Budget r2536Packed 2536 r2536Den 2384 16 27 := by decide +kernel
private theorem r2536G150 : Budget r2536Packed 2536 r2536Den 2400 16 26 := by decide +kernel
private theorem r2536G151 : Budget r2536Packed 2536 r2536Den 2416 16 22 := by decide +kernel
private theorem r2536G152 : Budget r2536Packed 2536 r2536Den 2432 16 29 := by decide +kernel
private theorem r2536G153 : Budget r2536Packed 2536 r2536Den 2448 16 20 := by decide +kernel
private theorem r2536G154 : Budget r2536Packed 2536 r2536Den 2464 16 9 := by decide +kernel
private theorem r2536G155 : Budget r2536Packed 2536 r2536Den 2480 16 13 := by decide +kernel
private theorem r2536G156 : Budget r2536Packed 2536 r2536Den 2496 16 15 := by decide +kernel
private theorem r2536G157 : Budget r2536Packed 2536 r2536Den 2512 16 27 := by decide +kernel
private theorem r2536G158 : Budget r2536Packed 2536 r2536Den 2528 16 25 := by decide +kernel
private theorem r2536G159 : Budget r2536Packed 2536 r2536Den 2544 16 15 := by decide +kernel
private theorem r2536G160 : Budget r2536Packed 2536 r2536Den 2560 16 38 := by decide +kernel
private theorem r2536G161 : Budget r2536Packed 2536 r2536Den 2576 16 34 := by decide +kernel
private theorem r2536G162 : Budget r2536Packed 2536 r2536Den 2592 16 48 := by decide +kernel
private theorem r2536G163 : Budget r2536Packed 2536 r2536Den 2608 16 52 := by decide +kernel
private theorem r2536G164 : Budget r2536Packed 2536 r2536Den 2624 16 63 := by decide +kernel
private theorem r2536G165 : Budget r2536Packed 2536 r2536Den 2640 16 135 := by decide +kernel
private theorem r2536G166 : Budget r2536Packed 2536 r2536Den 2656 16 147 := by decide +kernel
private theorem r2536G167 : Budget r2536Packed 2536 r2536Den 2672 16 76 := by decide +kernel
private theorem r2536G168 : Budget r2536Packed 2536 r2536Den 2688 16 5 := by decide +kernel
private theorem r2536G169 : Budget r2536Packed 2536 r2536Den 2704 4 0 := by decide +kernel
private theorem r2536S2304N32 : Budget r2536Packed 2536 r2536Den 2304 32 2 := @join r2536Packed 2536 r2536Den 2304 16 16 1 1 r2536G144 r2536G145
private theorem r2536S2336N32 : Budget r2536Packed 2536 r2536Den 2336 32 2 := @join r2536Packed 2536 r2536Den 2336 16 16 1 1 r2536G146 r2536G147
private theorem r2536S2368N32 : Budget r2536Packed 2536 r2536Den 2368 32 28 := @join r2536Packed 2536 r2536Den 2368 16 16 1 27 r2536G148 r2536G149
private theorem r2536S2400N32 : Budget r2536Packed 2536 r2536Den 2400 32 48 := @join r2536Packed 2536 r2536Den 2400 16 16 26 22 r2536G150 r2536G151
private theorem r2536S2432N32 : Budget r2536Packed 2536 r2536Den 2432 32 49 := @join r2536Packed 2536 r2536Den 2432 16 16 29 20 r2536G152 r2536G153
private theorem r2536S2464N32 : Budget r2536Packed 2536 r2536Den 2464 32 22 := @join r2536Packed 2536 r2536Den 2464 16 16 9 13 r2536G154 r2536G155
private theorem r2536S2496N32 : Budget r2536Packed 2536 r2536Den 2496 32 42 := @join r2536Packed 2536 r2536Den 2496 16 16 15 27 r2536G156 r2536G157
private theorem r2536S2528N32 : Budget r2536Packed 2536 r2536Den 2528 32 40 := @join r2536Packed 2536 r2536Den 2528 16 16 25 15 r2536G158 r2536G159
private theorem r2536S2560N32 : Budget r2536Packed 2536 r2536Den 2560 32 72 := @join r2536Packed 2536 r2536Den 2560 16 16 38 34 r2536G160 r2536G161
private theorem r2536S2592N32 : Budget r2536Packed 2536 r2536Den 2592 32 100 := @join r2536Packed 2536 r2536Den 2592 16 16 48 52 r2536G162 r2536G163
private theorem r2536S2624N32 : Budget r2536Packed 2536 r2536Den 2624 32 198 := @join r2536Packed 2536 r2536Den 2624 16 16 63 135 r2536G164 r2536G165
private theorem r2536S2656N32 : Budget r2536Packed 2536 r2536Den 2656 32 223 := @join r2536Packed 2536 r2536Den 2656 16 16 147 76 r2536G166 r2536G167
private theorem r2536S2688N20 : Budget r2536Packed 2536 r2536Den 2688 20 5 := @join r2536Packed 2536 r2536Den 2688 16 4 5 0 r2536G168 r2536G169
private theorem r2536S2304N64 : Budget r2536Packed 2536 r2536Den 2304 64 4 := @join r2536Packed 2536 r2536Den 2304 32 32 2 2 r2536S2304N32 r2536S2336N32
private theorem r2536S2368N64 : Budget r2536Packed 2536 r2536Den 2368 64 76 := @join r2536Packed 2536 r2536Den 2368 32 32 28 48 r2536S2368N32 r2536S2400N32
private theorem r2536S2432N64 : Budget r2536Packed 2536 r2536Den 2432 64 71 := @join r2536Packed 2536 r2536Den 2432 32 32 49 22 r2536S2432N32 r2536S2464N32
private theorem r2536S2496N64 : Budget r2536Packed 2536 r2536Den 2496 64 82 := @join r2536Packed 2536 r2536Den 2496 32 32 42 40 r2536S2496N32 r2536S2528N32
private theorem r2536S2560N64 : Budget r2536Packed 2536 r2536Den 2560 64 172 := @join r2536Packed 2536 r2536Den 2560 32 32 72 100 r2536S2560N32 r2536S2592N32
private theorem r2536S2624N64 : Budget r2536Packed 2536 r2536Den 2624 64 421 := @join r2536Packed 2536 r2536Den 2624 32 32 198 223 r2536S2624N32 r2536S2656N32
private theorem r2536S2304N128 : Budget r2536Packed 2536 r2536Den 2304 128 80 := @join r2536Packed 2536 r2536Den 2304 64 64 4 76 r2536S2304N64 r2536S2368N64
private theorem r2536S2432N128 : Budget r2536Packed 2536 r2536Den 2432 128 153 := @join r2536Packed 2536 r2536Den 2432 64 64 71 82 r2536S2432N64 r2536S2496N64
private theorem r2536S2560N128 : Budget r2536Packed 2536 r2536Den 2560 128 593 := @join r2536Packed 2536 r2536Den 2560 64 64 172 421 r2536S2560N64 r2536S2624N64
private theorem r2536S2304N256 : Budget r2536Packed 2536 r2536Den 2304 256 233 := @join r2536Packed 2536 r2536Den 2304 128 128 80 153 r2536S2304N128 r2536S2432N128
private theorem r2536S2560N148 : Budget r2536Packed 2536 r2536Den 2560 148 598 := @join r2536Packed 2536 r2536Den 2560 128 20 593 5 r2536S2560N128 r2536S2688N20
private theorem r2536S2304N404 : Budget r2536Packed 2536 r2536Den 2304 404 831 := @join r2536Packed 2536 r2536Den 2304 256 148 233 598 r2536S2304N256 r2536S2560N148
theorem r2536Part3 : Budget r2536Packed 2536 r2536Den 2304 404 831 := r2536S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
