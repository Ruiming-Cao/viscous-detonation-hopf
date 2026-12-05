import Round2uBatch1349Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1349G144 : Budget r1349Packed 1349 r1349Den 2304 16 1 := by decide +kernel
private theorem r1349G145 : Budget r1349Packed 1349 r1349Den 2320 16 1 := by decide +kernel
private theorem r1349G146 : Budget r1349Packed 1349 r1349Den 2336 16 1 := by decide +kernel
private theorem r1349G147 : Budget r1349Packed 1349 r1349Den 2352 16 1 := by decide +kernel
private theorem r1349G148 : Budget r1349Packed 1349 r1349Den 2368 16 1 := by decide +kernel
private theorem r1349G149 : Budget r1349Packed 1349 r1349Den 2384 16 1 := by decide +kernel
private theorem r1349G150 : Budget r1349Packed 1349 r1349Den 2400 16 1 := by decide +kernel
private theorem r1349G151 : Budget r1349Packed 1349 r1349Den 2416 16 1 := by decide +kernel
private theorem r1349G152 : Budget r1349Packed 1349 r1349Den 2432 16 1 := by decide +kernel
private theorem r1349G153 : Budget r1349Packed 1349 r1349Den 2448 16 1 := by decide +kernel
private theorem r1349G154 : Budget r1349Packed 1349 r1349Den 2464 16 1 := by decide +kernel
private theorem r1349G155 : Budget r1349Packed 1349 r1349Den 2480 16 1 := by decide +kernel
private theorem r1349G156 : Budget r1349Packed 1349 r1349Den 2496 16 1 := by decide +kernel
private theorem r1349G157 : Budget r1349Packed 1349 r1349Den 2512 16 1 := by decide +kernel
private theorem r1349G158 : Budget r1349Packed 1349 r1349Den 2528 16 1 := by decide +kernel
private theorem r1349G159 : Budget r1349Packed 1349 r1349Den 2544 16 1 := by decide +kernel
private theorem r1349G160 : Budget r1349Packed 1349 r1349Den 2560 16 1 := by decide +kernel
private theorem r1349G161 : Budget r1349Packed 1349 r1349Den 2576 16 1 := by decide +kernel
private theorem r1349G162 : Budget r1349Packed 1349 r1349Den 2592 16 1 := by decide +kernel
private theorem r1349G163 : Budget r1349Packed 1349 r1349Den 2608 16 1 := by decide +kernel
private theorem r1349G164 : Budget r1349Packed 1349 r1349Den 2624 16 1 := by decide +kernel
private theorem r1349G165 : Budget r1349Packed 1349 r1349Den 2640 16 1 := by decide +kernel
private theorem r1349G166 : Budget r1349Packed 1349 r1349Den 2656 16 1 := by decide +kernel
private theorem r1349G167 : Budget r1349Packed 1349 r1349Den 2672 16 1 := by decide +kernel
private theorem r1349G168 : Budget r1349Packed 1349 r1349Den 2688 16 1 := by decide +kernel
private theorem r1349G169 : Budget r1349Packed 1349 r1349Den 2704 4 0 := by decide +kernel
private theorem r1349S2304N32 : Budget r1349Packed 1349 r1349Den 2304 32 2 := @join r1349Packed 1349 r1349Den 2304 16 16 1 1 r1349G144 r1349G145
private theorem r1349S2336N32 : Budget r1349Packed 1349 r1349Den 2336 32 2 := @join r1349Packed 1349 r1349Den 2336 16 16 1 1 r1349G146 r1349G147
private theorem r1349S2368N32 : Budget r1349Packed 1349 r1349Den 2368 32 2 := @join r1349Packed 1349 r1349Den 2368 16 16 1 1 r1349G148 r1349G149
private theorem r1349S2400N32 : Budget r1349Packed 1349 r1349Den 2400 32 2 := @join r1349Packed 1349 r1349Den 2400 16 16 1 1 r1349G150 r1349G151
private theorem r1349S2432N32 : Budget r1349Packed 1349 r1349Den 2432 32 2 := @join r1349Packed 1349 r1349Den 2432 16 16 1 1 r1349G152 r1349G153
private theorem r1349S2464N32 : Budget r1349Packed 1349 r1349Den 2464 32 2 := @join r1349Packed 1349 r1349Den 2464 16 16 1 1 r1349G154 r1349G155
private theorem r1349S2496N32 : Budget r1349Packed 1349 r1349Den 2496 32 2 := @join r1349Packed 1349 r1349Den 2496 16 16 1 1 r1349G156 r1349G157
private theorem r1349S2528N32 : Budget r1349Packed 1349 r1349Den 2528 32 2 := @join r1349Packed 1349 r1349Den 2528 16 16 1 1 r1349G158 r1349G159
private theorem r1349S2560N32 : Budget r1349Packed 1349 r1349Den 2560 32 2 := @join r1349Packed 1349 r1349Den 2560 16 16 1 1 r1349G160 r1349G161
private theorem r1349S2592N32 : Budget r1349Packed 1349 r1349Den 2592 32 2 := @join r1349Packed 1349 r1349Den 2592 16 16 1 1 r1349G162 r1349G163
private theorem r1349S2624N32 : Budget r1349Packed 1349 r1349Den 2624 32 2 := @join r1349Packed 1349 r1349Den 2624 16 16 1 1 r1349G164 r1349G165
private theorem r1349S2656N32 : Budget r1349Packed 1349 r1349Den 2656 32 2 := @join r1349Packed 1349 r1349Den 2656 16 16 1 1 r1349G166 r1349G167
private theorem r1349S2688N20 : Budget r1349Packed 1349 r1349Den 2688 20 1 := @join r1349Packed 1349 r1349Den 2688 16 4 1 0 r1349G168 r1349G169
private theorem r1349S2304N64 : Budget r1349Packed 1349 r1349Den 2304 64 4 := @join r1349Packed 1349 r1349Den 2304 32 32 2 2 r1349S2304N32 r1349S2336N32
private theorem r1349S2368N64 : Budget r1349Packed 1349 r1349Den 2368 64 4 := @join r1349Packed 1349 r1349Den 2368 32 32 2 2 r1349S2368N32 r1349S2400N32
private theorem r1349S2432N64 : Budget r1349Packed 1349 r1349Den 2432 64 4 := @join r1349Packed 1349 r1349Den 2432 32 32 2 2 r1349S2432N32 r1349S2464N32
private theorem r1349S2496N64 : Budget r1349Packed 1349 r1349Den 2496 64 4 := @join r1349Packed 1349 r1349Den 2496 32 32 2 2 r1349S2496N32 r1349S2528N32
private theorem r1349S2560N64 : Budget r1349Packed 1349 r1349Den 2560 64 4 := @join r1349Packed 1349 r1349Den 2560 32 32 2 2 r1349S2560N32 r1349S2592N32
private theorem r1349S2624N64 : Budget r1349Packed 1349 r1349Den 2624 64 4 := @join r1349Packed 1349 r1349Den 2624 32 32 2 2 r1349S2624N32 r1349S2656N32
private theorem r1349S2304N128 : Budget r1349Packed 1349 r1349Den 2304 128 8 := @join r1349Packed 1349 r1349Den 2304 64 64 4 4 r1349S2304N64 r1349S2368N64
private theorem r1349S2432N128 : Budget r1349Packed 1349 r1349Den 2432 128 8 := @join r1349Packed 1349 r1349Den 2432 64 64 4 4 r1349S2432N64 r1349S2496N64
private theorem r1349S2560N128 : Budget r1349Packed 1349 r1349Den 2560 128 8 := @join r1349Packed 1349 r1349Den 2560 64 64 4 4 r1349S2560N64 r1349S2624N64
private theorem r1349S2304N256 : Budget r1349Packed 1349 r1349Den 2304 256 16 := @join r1349Packed 1349 r1349Den 2304 128 128 8 8 r1349S2304N128 r1349S2432N128
private theorem r1349S2560N148 : Budget r1349Packed 1349 r1349Den 2560 148 9 := @join r1349Packed 1349 r1349Den 2560 128 20 8 1 r1349S2560N128 r1349S2688N20
private theorem r1349S2304N404 : Budget r1349Packed 1349 r1349Den 2304 404 25 := @join r1349Packed 1349 r1349Den 2304 256 148 16 9 r1349S2304N256 r1349S2560N148
theorem r1349Part3 : Budget r1349Packed 1349 r1349Den 2304 404 25 := r1349S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
