import Round2uBatch2287Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2287G144 : Budget r2287Packed 2287 r2287Den 2304 16 8 := by decide +kernel
private theorem r2287G145 : Budget r2287Packed 2287 r2287Den 2320 16 5 := by decide +kernel
private theorem r2287G146 : Budget r2287Packed 2287 r2287Den 2336 16 3 := by decide +kernel
private theorem r2287G147 : Budget r2287Packed 2287 r2287Den 2352 16 3 := by decide +kernel
private theorem r2287G148 : Budget r2287Packed 2287 r2287Den 2368 16 3 := by decide +kernel
private theorem r2287G149 : Budget r2287Packed 2287 r2287Den 2384 16 1 := by decide +kernel
private theorem r2287G150 : Budget r2287Packed 2287 r2287Den 2400 16 1 := by decide +kernel
private theorem r2287G151 : Budget r2287Packed 2287 r2287Den 2416 16 1 := by decide +kernel
private theorem r2287G152 : Budget r2287Packed 2287 r2287Den 2432 16 1 := by decide +kernel
private theorem r2287G153 : Budget r2287Packed 2287 r2287Den 2448 16 1 := by decide +kernel
private theorem r2287G154 : Budget r2287Packed 2287 r2287Den 2464 16 1 := by decide +kernel
private theorem r2287G155 : Budget r2287Packed 2287 r2287Den 2480 16 1 := by decide +kernel
private theorem r2287G156 : Budget r2287Packed 2287 r2287Den 2496 16 1 := by decide +kernel
private theorem r2287G157 : Budget r2287Packed 2287 r2287Den 2512 16 1 := by decide +kernel
private theorem r2287G158 : Budget r2287Packed 2287 r2287Den 2528 16 1 := by decide +kernel
private theorem r2287G159 : Budget r2287Packed 2287 r2287Den 2544 16 1 := by decide +kernel
private theorem r2287G160 : Budget r2287Packed 2287 r2287Den 2560 16 2 := by decide +kernel
private theorem r2287G161 : Budget r2287Packed 2287 r2287Den 2576 16 2 := by decide +kernel
private theorem r2287G162 : Budget r2287Packed 2287 r2287Den 2592 16 3 := by decide +kernel
private theorem r2287G163 : Budget r2287Packed 2287 r2287Den 2608 16 4 := by decide +kernel
private theorem r2287G164 : Budget r2287Packed 2287 r2287Den 2624 16 3 := by decide +kernel
private theorem r2287G165 : Budget r2287Packed 2287 r2287Den 2640 16 3 := by decide +kernel
private theorem r2287G166 : Budget r2287Packed 2287 r2287Den 2656 16 8 := by decide +kernel
private theorem r2287G167 : Budget r2287Packed 2287 r2287Den 2672 16 5 := by decide +kernel
private theorem r2287G168 : Budget r2287Packed 2287 r2287Den 2688 16 1 := by decide +kernel
private theorem r2287G169 : Budget r2287Packed 2287 r2287Den 2704 4 0 := by decide +kernel
private theorem r2287S2304N32 : Budget r2287Packed 2287 r2287Den 2304 32 13 := @join r2287Packed 2287 r2287Den 2304 16 16 8 5 r2287G144 r2287G145
private theorem r2287S2336N32 : Budget r2287Packed 2287 r2287Den 2336 32 6 := @join r2287Packed 2287 r2287Den 2336 16 16 3 3 r2287G146 r2287G147
private theorem r2287S2368N32 : Budget r2287Packed 2287 r2287Den 2368 32 4 := @join r2287Packed 2287 r2287Den 2368 16 16 3 1 r2287G148 r2287G149
private theorem r2287S2400N32 : Budget r2287Packed 2287 r2287Den 2400 32 2 := @join r2287Packed 2287 r2287Den 2400 16 16 1 1 r2287G150 r2287G151
private theorem r2287S2432N32 : Budget r2287Packed 2287 r2287Den 2432 32 2 := @join r2287Packed 2287 r2287Den 2432 16 16 1 1 r2287G152 r2287G153
private theorem r2287S2464N32 : Budget r2287Packed 2287 r2287Den 2464 32 2 := @join r2287Packed 2287 r2287Den 2464 16 16 1 1 r2287G154 r2287G155
private theorem r2287S2496N32 : Budget r2287Packed 2287 r2287Den 2496 32 2 := @join r2287Packed 2287 r2287Den 2496 16 16 1 1 r2287G156 r2287G157
private theorem r2287S2528N32 : Budget r2287Packed 2287 r2287Den 2528 32 2 := @join r2287Packed 2287 r2287Den 2528 16 16 1 1 r2287G158 r2287G159
private theorem r2287S2560N32 : Budget r2287Packed 2287 r2287Den 2560 32 4 := @join r2287Packed 2287 r2287Den 2560 16 16 2 2 r2287G160 r2287G161
private theorem r2287S2592N32 : Budget r2287Packed 2287 r2287Den 2592 32 7 := @join r2287Packed 2287 r2287Den 2592 16 16 3 4 r2287G162 r2287G163
private theorem r2287S2624N32 : Budget r2287Packed 2287 r2287Den 2624 32 6 := @join r2287Packed 2287 r2287Den 2624 16 16 3 3 r2287G164 r2287G165
private theorem r2287S2656N32 : Budget r2287Packed 2287 r2287Den 2656 32 13 := @join r2287Packed 2287 r2287Den 2656 16 16 8 5 r2287G166 r2287G167
private theorem r2287S2688N20 : Budget r2287Packed 2287 r2287Den 2688 20 1 := @join r2287Packed 2287 r2287Den 2688 16 4 1 0 r2287G168 r2287G169
private theorem r2287S2304N64 : Budget r2287Packed 2287 r2287Den 2304 64 19 := @join r2287Packed 2287 r2287Den 2304 32 32 13 6 r2287S2304N32 r2287S2336N32
private theorem r2287S2368N64 : Budget r2287Packed 2287 r2287Den 2368 64 6 := @join r2287Packed 2287 r2287Den 2368 32 32 4 2 r2287S2368N32 r2287S2400N32
private theorem r2287S2432N64 : Budget r2287Packed 2287 r2287Den 2432 64 4 := @join r2287Packed 2287 r2287Den 2432 32 32 2 2 r2287S2432N32 r2287S2464N32
private theorem r2287S2496N64 : Budget r2287Packed 2287 r2287Den 2496 64 4 := @join r2287Packed 2287 r2287Den 2496 32 32 2 2 r2287S2496N32 r2287S2528N32
private theorem r2287S2560N64 : Budget r2287Packed 2287 r2287Den 2560 64 11 := @join r2287Packed 2287 r2287Den 2560 32 32 4 7 r2287S2560N32 r2287S2592N32
private theorem r2287S2624N64 : Budget r2287Packed 2287 r2287Den 2624 64 19 := @join r2287Packed 2287 r2287Den 2624 32 32 6 13 r2287S2624N32 r2287S2656N32
private theorem r2287S2304N128 : Budget r2287Packed 2287 r2287Den 2304 128 25 := @join r2287Packed 2287 r2287Den 2304 64 64 19 6 r2287S2304N64 r2287S2368N64
private theorem r2287S2432N128 : Budget r2287Packed 2287 r2287Den 2432 128 8 := @join r2287Packed 2287 r2287Den 2432 64 64 4 4 r2287S2432N64 r2287S2496N64
private theorem r2287S2560N128 : Budget r2287Packed 2287 r2287Den 2560 128 30 := @join r2287Packed 2287 r2287Den 2560 64 64 11 19 r2287S2560N64 r2287S2624N64
private theorem r2287S2304N256 : Budget r2287Packed 2287 r2287Den 2304 256 33 := @join r2287Packed 2287 r2287Den 2304 128 128 25 8 r2287S2304N128 r2287S2432N128
private theorem r2287S2560N148 : Budget r2287Packed 2287 r2287Den 2560 148 31 := @join r2287Packed 2287 r2287Den 2560 128 20 30 1 r2287S2560N128 r2287S2688N20
private theorem r2287S2304N404 : Budget r2287Packed 2287 r2287Den 2304 404 64 := @join r2287Packed 2287 r2287Den 2304 256 148 33 31 r2287S2304N256 r2287S2560N148
theorem r2287Part3 : Budget r2287Packed 2287 r2287Den 2304 404 64 := r2287S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
