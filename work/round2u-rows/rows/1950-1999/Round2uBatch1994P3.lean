import Round2uBatch1994Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1994G144 : Budget r1994Packed 1994 r1994Den 2304 16 2 := by decide +kernel
private theorem r1994G145 : Budget r1994Packed 1994 r1994Den 2320 16 1 := by decide +kernel
private theorem r1994G146 : Budget r1994Packed 1994 r1994Den 2336 16 1 := by decide +kernel
private theorem r1994G147 : Budget r1994Packed 1994 r1994Den 2352 16 1 := by decide +kernel
private theorem r1994G148 : Budget r1994Packed 1994 r1994Den 2368 16 1 := by decide +kernel
private theorem r1994G149 : Budget r1994Packed 1994 r1994Den 2384 16 1 := by decide +kernel
private theorem r1994G150 : Budget r1994Packed 1994 r1994Den 2400 16 1 := by decide +kernel
private theorem r1994G151 : Budget r1994Packed 1994 r1994Den 2416 16 1 := by decide +kernel
private theorem r1994G152 : Budget r1994Packed 1994 r1994Den 2432 16 1 := by decide +kernel
private theorem r1994G153 : Budget r1994Packed 1994 r1994Den 2448 16 1 := by decide +kernel
private theorem r1994G154 : Budget r1994Packed 1994 r1994Den 2464 16 1 := by decide +kernel
private theorem r1994G155 : Budget r1994Packed 1994 r1994Den 2480 16 1 := by decide +kernel
private theorem r1994G156 : Budget r1994Packed 1994 r1994Den 2496 16 1 := by decide +kernel
private theorem r1994G157 : Budget r1994Packed 1994 r1994Den 2512 16 1 := by decide +kernel
private theorem r1994G158 : Budget r1994Packed 1994 r1994Den 2528 16 1 := by decide +kernel
private theorem r1994G159 : Budget r1994Packed 1994 r1994Den 2544 16 1 := by decide +kernel
private theorem r1994G160 : Budget r1994Packed 1994 r1994Den 2560 16 1 := by decide +kernel
private theorem r1994G161 : Budget r1994Packed 1994 r1994Den 2576 16 1 := by decide +kernel
private theorem r1994G162 : Budget r1994Packed 1994 r1994Den 2592 16 1 := by decide +kernel
private theorem r1994G163 : Budget r1994Packed 1994 r1994Den 2608 16 1 := by decide +kernel
private theorem r1994G164 : Budget r1994Packed 1994 r1994Den 2624 16 1 := by decide +kernel
private theorem r1994G165 : Budget r1994Packed 1994 r1994Den 2640 16 1 := by decide +kernel
private theorem r1994G166 : Budget r1994Packed 1994 r1994Den 2656 16 2 := by decide +kernel
private theorem r1994G167 : Budget r1994Packed 1994 r1994Den 2672 16 1 := by decide +kernel
private theorem r1994G168 : Budget r1994Packed 1994 r1994Den 2688 16 1 := by decide +kernel
private theorem r1994G169 : Budget r1994Packed 1994 r1994Den 2704 4 0 := by decide +kernel
private theorem r1994S2304N32 : Budget r1994Packed 1994 r1994Den 2304 32 3 := @join r1994Packed 1994 r1994Den 2304 16 16 2 1 r1994G144 r1994G145
private theorem r1994S2336N32 : Budget r1994Packed 1994 r1994Den 2336 32 2 := @join r1994Packed 1994 r1994Den 2336 16 16 1 1 r1994G146 r1994G147
private theorem r1994S2368N32 : Budget r1994Packed 1994 r1994Den 2368 32 2 := @join r1994Packed 1994 r1994Den 2368 16 16 1 1 r1994G148 r1994G149
private theorem r1994S2400N32 : Budget r1994Packed 1994 r1994Den 2400 32 2 := @join r1994Packed 1994 r1994Den 2400 16 16 1 1 r1994G150 r1994G151
private theorem r1994S2432N32 : Budget r1994Packed 1994 r1994Den 2432 32 2 := @join r1994Packed 1994 r1994Den 2432 16 16 1 1 r1994G152 r1994G153
private theorem r1994S2464N32 : Budget r1994Packed 1994 r1994Den 2464 32 2 := @join r1994Packed 1994 r1994Den 2464 16 16 1 1 r1994G154 r1994G155
private theorem r1994S2496N32 : Budget r1994Packed 1994 r1994Den 2496 32 2 := @join r1994Packed 1994 r1994Den 2496 16 16 1 1 r1994G156 r1994G157
private theorem r1994S2528N32 : Budget r1994Packed 1994 r1994Den 2528 32 2 := @join r1994Packed 1994 r1994Den 2528 16 16 1 1 r1994G158 r1994G159
private theorem r1994S2560N32 : Budget r1994Packed 1994 r1994Den 2560 32 2 := @join r1994Packed 1994 r1994Den 2560 16 16 1 1 r1994G160 r1994G161
private theorem r1994S2592N32 : Budget r1994Packed 1994 r1994Den 2592 32 2 := @join r1994Packed 1994 r1994Den 2592 16 16 1 1 r1994G162 r1994G163
private theorem r1994S2624N32 : Budget r1994Packed 1994 r1994Den 2624 32 2 := @join r1994Packed 1994 r1994Den 2624 16 16 1 1 r1994G164 r1994G165
private theorem r1994S2656N32 : Budget r1994Packed 1994 r1994Den 2656 32 3 := @join r1994Packed 1994 r1994Den 2656 16 16 2 1 r1994G166 r1994G167
private theorem r1994S2688N20 : Budget r1994Packed 1994 r1994Den 2688 20 1 := @join r1994Packed 1994 r1994Den 2688 16 4 1 0 r1994G168 r1994G169
private theorem r1994S2304N64 : Budget r1994Packed 1994 r1994Den 2304 64 5 := @join r1994Packed 1994 r1994Den 2304 32 32 3 2 r1994S2304N32 r1994S2336N32
private theorem r1994S2368N64 : Budget r1994Packed 1994 r1994Den 2368 64 4 := @join r1994Packed 1994 r1994Den 2368 32 32 2 2 r1994S2368N32 r1994S2400N32
private theorem r1994S2432N64 : Budget r1994Packed 1994 r1994Den 2432 64 4 := @join r1994Packed 1994 r1994Den 2432 32 32 2 2 r1994S2432N32 r1994S2464N32
private theorem r1994S2496N64 : Budget r1994Packed 1994 r1994Den 2496 64 4 := @join r1994Packed 1994 r1994Den 2496 32 32 2 2 r1994S2496N32 r1994S2528N32
private theorem r1994S2560N64 : Budget r1994Packed 1994 r1994Den 2560 64 4 := @join r1994Packed 1994 r1994Den 2560 32 32 2 2 r1994S2560N32 r1994S2592N32
private theorem r1994S2624N64 : Budget r1994Packed 1994 r1994Den 2624 64 5 := @join r1994Packed 1994 r1994Den 2624 32 32 2 3 r1994S2624N32 r1994S2656N32
private theorem r1994S2304N128 : Budget r1994Packed 1994 r1994Den 2304 128 9 := @join r1994Packed 1994 r1994Den 2304 64 64 5 4 r1994S2304N64 r1994S2368N64
private theorem r1994S2432N128 : Budget r1994Packed 1994 r1994Den 2432 128 8 := @join r1994Packed 1994 r1994Den 2432 64 64 4 4 r1994S2432N64 r1994S2496N64
private theorem r1994S2560N128 : Budget r1994Packed 1994 r1994Den 2560 128 9 := @join r1994Packed 1994 r1994Den 2560 64 64 4 5 r1994S2560N64 r1994S2624N64
private theorem r1994S2304N256 : Budget r1994Packed 1994 r1994Den 2304 256 17 := @join r1994Packed 1994 r1994Den 2304 128 128 9 8 r1994S2304N128 r1994S2432N128
private theorem r1994S2560N148 : Budget r1994Packed 1994 r1994Den 2560 148 10 := @join r1994Packed 1994 r1994Den 2560 128 20 9 1 r1994S2560N128 r1994S2688N20
private theorem r1994S2304N404 : Budget r1994Packed 1994 r1994Den 2304 404 27 := @join r1994Packed 1994 r1994Den 2304 256 148 17 10 r1994S2304N256 r1994S2560N148
theorem r1994Part3 : Budget r1994Packed 1994 r1994Den 2304 404 27 := r1994S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
