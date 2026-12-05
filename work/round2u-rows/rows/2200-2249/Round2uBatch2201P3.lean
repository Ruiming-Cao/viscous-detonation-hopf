import Round2uBatch2201Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2201G144 : Budget r2201Packed 2201 r2201Den 2304 16 2 := by decide +kernel
private theorem r2201G145 : Budget r2201Packed 2201 r2201Den 2320 16 1 := by decide +kernel
private theorem r2201G146 : Budget r2201Packed 2201 r2201Den 2336 16 1 := by decide +kernel
private theorem r2201G147 : Budget r2201Packed 2201 r2201Den 2352 16 1 := by decide +kernel
private theorem r2201G148 : Budget r2201Packed 2201 r2201Den 2368 16 1 := by decide +kernel
private theorem r2201G149 : Budget r2201Packed 2201 r2201Den 2384 16 1 := by decide +kernel
private theorem r2201G150 : Budget r2201Packed 2201 r2201Den 2400 16 1 := by decide +kernel
private theorem r2201G151 : Budget r2201Packed 2201 r2201Den 2416 16 1 := by decide +kernel
private theorem r2201G152 : Budget r2201Packed 2201 r2201Den 2432 16 1 := by decide +kernel
private theorem r2201G153 : Budget r2201Packed 2201 r2201Den 2448 16 1 := by decide +kernel
private theorem r2201G154 : Budget r2201Packed 2201 r2201Den 2464 16 1 := by decide +kernel
private theorem r2201G155 : Budget r2201Packed 2201 r2201Den 2480 16 1 := by decide +kernel
private theorem r2201G156 : Budget r2201Packed 2201 r2201Den 2496 16 1 := by decide +kernel
private theorem r2201G157 : Budget r2201Packed 2201 r2201Den 2512 16 1 := by decide +kernel
private theorem r2201G158 : Budget r2201Packed 2201 r2201Den 2528 16 1 := by decide +kernel
private theorem r2201G159 : Budget r2201Packed 2201 r2201Den 2544 16 1 := by decide +kernel
private theorem r2201G160 : Budget r2201Packed 2201 r2201Den 2560 16 1 := by decide +kernel
private theorem r2201G161 : Budget r2201Packed 2201 r2201Den 2576 16 1 := by decide +kernel
private theorem r2201G162 : Budget r2201Packed 2201 r2201Den 2592 16 1 := by decide +kernel
private theorem r2201G163 : Budget r2201Packed 2201 r2201Den 2608 16 1 := by decide +kernel
private theorem r2201G164 : Budget r2201Packed 2201 r2201Den 2624 16 1 := by decide +kernel
private theorem r2201G165 : Budget r2201Packed 2201 r2201Den 2640 16 2 := by decide +kernel
private theorem r2201G166 : Budget r2201Packed 2201 r2201Den 2656 16 1 := by decide +kernel
private theorem r2201G167 : Budget r2201Packed 2201 r2201Den 2672 16 2 := by decide +kernel
private theorem r2201G168 : Budget r2201Packed 2201 r2201Den 2688 16 1 := by decide +kernel
private theorem r2201G169 : Budget r2201Packed 2201 r2201Den 2704 4 0 := by decide +kernel
private theorem r2201S2304N32 : Budget r2201Packed 2201 r2201Den 2304 32 3 := @join r2201Packed 2201 r2201Den 2304 16 16 2 1 r2201G144 r2201G145
private theorem r2201S2336N32 : Budget r2201Packed 2201 r2201Den 2336 32 2 := @join r2201Packed 2201 r2201Den 2336 16 16 1 1 r2201G146 r2201G147
private theorem r2201S2368N32 : Budget r2201Packed 2201 r2201Den 2368 32 2 := @join r2201Packed 2201 r2201Den 2368 16 16 1 1 r2201G148 r2201G149
private theorem r2201S2400N32 : Budget r2201Packed 2201 r2201Den 2400 32 2 := @join r2201Packed 2201 r2201Den 2400 16 16 1 1 r2201G150 r2201G151
private theorem r2201S2432N32 : Budget r2201Packed 2201 r2201Den 2432 32 2 := @join r2201Packed 2201 r2201Den 2432 16 16 1 1 r2201G152 r2201G153
private theorem r2201S2464N32 : Budget r2201Packed 2201 r2201Den 2464 32 2 := @join r2201Packed 2201 r2201Den 2464 16 16 1 1 r2201G154 r2201G155
private theorem r2201S2496N32 : Budget r2201Packed 2201 r2201Den 2496 32 2 := @join r2201Packed 2201 r2201Den 2496 16 16 1 1 r2201G156 r2201G157
private theorem r2201S2528N32 : Budget r2201Packed 2201 r2201Den 2528 32 2 := @join r2201Packed 2201 r2201Den 2528 16 16 1 1 r2201G158 r2201G159
private theorem r2201S2560N32 : Budget r2201Packed 2201 r2201Den 2560 32 2 := @join r2201Packed 2201 r2201Den 2560 16 16 1 1 r2201G160 r2201G161
private theorem r2201S2592N32 : Budget r2201Packed 2201 r2201Den 2592 32 2 := @join r2201Packed 2201 r2201Den 2592 16 16 1 1 r2201G162 r2201G163
private theorem r2201S2624N32 : Budget r2201Packed 2201 r2201Den 2624 32 3 := @join r2201Packed 2201 r2201Den 2624 16 16 1 2 r2201G164 r2201G165
private theorem r2201S2656N32 : Budget r2201Packed 2201 r2201Den 2656 32 3 := @join r2201Packed 2201 r2201Den 2656 16 16 1 2 r2201G166 r2201G167
private theorem r2201S2688N20 : Budget r2201Packed 2201 r2201Den 2688 20 1 := @join r2201Packed 2201 r2201Den 2688 16 4 1 0 r2201G168 r2201G169
private theorem r2201S2304N64 : Budget r2201Packed 2201 r2201Den 2304 64 5 := @join r2201Packed 2201 r2201Den 2304 32 32 3 2 r2201S2304N32 r2201S2336N32
private theorem r2201S2368N64 : Budget r2201Packed 2201 r2201Den 2368 64 4 := @join r2201Packed 2201 r2201Den 2368 32 32 2 2 r2201S2368N32 r2201S2400N32
private theorem r2201S2432N64 : Budget r2201Packed 2201 r2201Den 2432 64 4 := @join r2201Packed 2201 r2201Den 2432 32 32 2 2 r2201S2432N32 r2201S2464N32
private theorem r2201S2496N64 : Budget r2201Packed 2201 r2201Den 2496 64 4 := @join r2201Packed 2201 r2201Den 2496 32 32 2 2 r2201S2496N32 r2201S2528N32
private theorem r2201S2560N64 : Budget r2201Packed 2201 r2201Den 2560 64 4 := @join r2201Packed 2201 r2201Den 2560 32 32 2 2 r2201S2560N32 r2201S2592N32
private theorem r2201S2624N64 : Budget r2201Packed 2201 r2201Den 2624 64 6 := @join r2201Packed 2201 r2201Den 2624 32 32 3 3 r2201S2624N32 r2201S2656N32
private theorem r2201S2304N128 : Budget r2201Packed 2201 r2201Den 2304 128 9 := @join r2201Packed 2201 r2201Den 2304 64 64 5 4 r2201S2304N64 r2201S2368N64
private theorem r2201S2432N128 : Budget r2201Packed 2201 r2201Den 2432 128 8 := @join r2201Packed 2201 r2201Den 2432 64 64 4 4 r2201S2432N64 r2201S2496N64
private theorem r2201S2560N128 : Budget r2201Packed 2201 r2201Den 2560 128 10 := @join r2201Packed 2201 r2201Den 2560 64 64 4 6 r2201S2560N64 r2201S2624N64
private theorem r2201S2304N256 : Budget r2201Packed 2201 r2201Den 2304 256 17 := @join r2201Packed 2201 r2201Den 2304 128 128 9 8 r2201S2304N128 r2201S2432N128
private theorem r2201S2560N148 : Budget r2201Packed 2201 r2201Den 2560 148 11 := @join r2201Packed 2201 r2201Den 2560 128 20 10 1 r2201S2560N128 r2201S2688N20
private theorem r2201S2304N404 : Budget r2201Packed 2201 r2201Den 2304 404 28 := @join r2201Packed 2201 r2201Den 2304 256 148 17 11 r2201S2304N256 r2201S2560N148
theorem r2201Part3 : Budget r2201Packed 2201 r2201Den 2304 404 28 := r2201S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
