import Round2uBatch2222Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2222G144 : Budget r2222Packed 2222 r2222Den 2304 16 5 := by decide +kernel
private theorem r2222G145 : Budget r2222Packed 2222 r2222Den 2320 16 5 := by decide +kernel
private theorem r2222G146 : Budget r2222Packed 2222 r2222Den 2336 16 3 := by decide +kernel
private theorem r2222G147 : Budget r2222Packed 2222 r2222Den 2352 16 2 := by decide +kernel
private theorem r2222G148 : Budget r2222Packed 2222 r2222Den 2368 16 1 := by decide +kernel
private theorem r2222G149 : Budget r2222Packed 2222 r2222Den 2384 16 1 := by decide +kernel
private theorem r2222G150 : Budget r2222Packed 2222 r2222Den 2400 16 1 := by decide +kernel
private theorem r2222G151 : Budget r2222Packed 2222 r2222Den 2416 16 1 := by decide +kernel
private theorem r2222G152 : Budget r2222Packed 2222 r2222Den 2432 16 1 := by decide +kernel
private theorem r2222G153 : Budget r2222Packed 2222 r2222Den 2448 16 1 := by decide +kernel
private theorem r2222G154 : Budget r2222Packed 2222 r2222Den 2464 16 1 := by decide +kernel
private theorem r2222G155 : Budget r2222Packed 2222 r2222Den 2480 16 1 := by decide +kernel
private theorem r2222G156 : Budget r2222Packed 2222 r2222Den 2496 16 1 := by decide +kernel
private theorem r2222G157 : Budget r2222Packed 2222 r2222Den 2512 16 1 := by decide +kernel
private theorem r2222G158 : Budget r2222Packed 2222 r2222Den 2528 16 1 := by decide +kernel
private theorem r2222G159 : Budget r2222Packed 2222 r2222Den 2544 16 1 := by decide +kernel
private theorem r2222G160 : Budget r2222Packed 2222 r2222Den 2560 16 2 := by decide +kernel
private theorem r2222G161 : Budget r2222Packed 2222 r2222Den 2576 16 1 := by decide +kernel
private theorem r2222G162 : Budget r2222Packed 2222 r2222Den 2592 16 2 := by decide +kernel
private theorem r2222G163 : Budget r2222Packed 2222 r2222Den 2608 16 1 := by decide +kernel
private theorem r2222G164 : Budget r2222Packed 2222 r2222Den 2624 16 2 := by decide +kernel
private theorem r2222G165 : Budget r2222Packed 2222 r2222Den 2640 16 4 := by decide +kernel
private theorem r2222G166 : Budget r2222Packed 2222 r2222Den 2656 16 3 := by decide +kernel
private theorem r2222G167 : Budget r2222Packed 2222 r2222Den 2672 16 3 := by decide +kernel
private theorem r2222G168 : Budget r2222Packed 2222 r2222Den 2688 16 1 := by decide +kernel
private theorem r2222G169 : Budget r2222Packed 2222 r2222Den 2704 4 0 := by decide +kernel
private theorem r2222S2304N32 : Budget r2222Packed 2222 r2222Den 2304 32 10 := @join r2222Packed 2222 r2222Den 2304 16 16 5 5 r2222G144 r2222G145
private theorem r2222S2336N32 : Budget r2222Packed 2222 r2222Den 2336 32 5 := @join r2222Packed 2222 r2222Den 2336 16 16 3 2 r2222G146 r2222G147
private theorem r2222S2368N32 : Budget r2222Packed 2222 r2222Den 2368 32 2 := @join r2222Packed 2222 r2222Den 2368 16 16 1 1 r2222G148 r2222G149
private theorem r2222S2400N32 : Budget r2222Packed 2222 r2222Den 2400 32 2 := @join r2222Packed 2222 r2222Den 2400 16 16 1 1 r2222G150 r2222G151
private theorem r2222S2432N32 : Budget r2222Packed 2222 r2222Den 2432 32 2 := @join r2222Packed 2222 r2222Den 2432 16 16 1 1 r2222G152 r2222G153
private theorem r2222S2464N32 : Budget r2222Packed 2222 r2222Den 2464 32 2 := @join r2222Packed 2222 r2222Den 2464 16 16 1 1 r2222G154 r2222G155
private theorem r2222S2496N32 : Budget r2222Packed 2222 r2222Den 2496 32 2 := @join r2222Packed 2222 r2222Den 2496 16 16 1 1 r2222G156 r2222G157
private theorem r2222S2528N32 : Budget r2222Packed 2222 r2222Den 2528 32 2 := @join r2222Packed 2222 r2222Den 2528 16 16 1 1 r2222G158 r2222G159
private theorem r2222S2560N32 : Budget r2222Packed 2222 r2222Den 2560 32 3 := @join r2222Packed 2222 r2222Den 2560 16 16 2 1 r2222G160 r2222G161
private theorem r2222S2592N32 : Budget r2222Packed 2222 r2222Den 2592 32 3 := @join r2222Packed 2222 r2222Den 2592 16 16 2 1 r2222G162 r2222G163
private theorem r2222S2624N32 : Budget r2222Packed 2222 r2222Den 2624 32 6 := @join r2222Packed 2222 r2222Den 2624 16 16 2 4 r2222G164 r2222G165
private theorem r2222S2656N32 : Budget r2222Packed 2222 r2222Den 2656 32 6 := @join r2222Packed 2222 r2222Den 2656 16 16 3 3 r2222G166 r2222G167
private theorem r2222S2688N20 : Budget r2222Packed 2222 r2222Den 2688 20 1 := @join r2222Packed 2222 r2222Den 2688 16 4 1 0 r2222G168 r2222G169
private theorem r2222S2304N64 : Budget r2222Packed 2222 r2222Den 2304 64 15 := @join r2222Packed 2222 r2222Den 2304 32 32 10 5 r2222S2304N32 r2222S2336N32
private theorem r2222S2368N64 : Budget r2222Packed 2222 r2222Den 2368 64 4 := @join r2222Packed 2222 r2222Den 2368 32 32 2 2 r2222S2368N32 r2222S2400N32
private theorem r2222S2432N64 : Budget r2222Packed 2222 r2222Den 2432 64 4 := @join r2222Packed 2222 r2222Den 2432 32 32 2 2 r2222S2432N32 r2222S2464N32
private theorem r2222S2496N64 : Budget r2222Packed 2222 r2222Den 2496 64 4 := @join r2222Packed 2222 r2222Den 2496 32 32 2 2 r2222S2496N32 r2222S2528N32
private theorem r2222S2560N64 : Budget r2222Packed 2222 r2222Den 2560 64 6 := @join r2222Packed 2222 r2222Den 2560 32 32 3 3 r2222S2560N32 r2222S2592N32
private theorem r2222S2624N64 : Budget r2222Packed 2222 r2222Den 2624 64 12 := @join r2222Packed 2222 r2222Den 2624 32 32 6 6 r2222S2624N32 r2222S2656N32
private theorem r2222S2304N128 : Budget r2222Packed 2222 r2222Den 2304 128 19 := @join r2222Packed 2222 r2222Den 2304 64 64 15 4 r2222S2304N64 r2222S2368N64
private theorem r2222S2432N128 : Budget r2222Packed 2222 r2222Den 2432 128 8 := @join r2222Packed 2222 r2222Den 2432 64 64 4 4 r2222S2432N64 r2222S2496N64
private theorem r2222S2560N128 : Budget r2222Packed 2222 r2222Den 2560 128 18 := @join r2222Packed 2222 r2222Den 2560 64 64 6 12 r2222S2560N64 r2222S2624N64
private theorem r2222S2304N256 : Budget r2222Packed 2222 r2222Den 2304 256 27 := @join r2222Packed 2222 r2222Den 2304 128 128 19 8 r2222S2304N128 r2222S2432N128
private theorem r2222S2560N148 : Budget r2222Packed 2222 r2222Den 2560 148 19 := @join r2222Packed 2222 r2222Den 2560 128 20 18 1 r2222S2560N128 r2222S2688N20
private theorem r2222S2304N404 : Budget r2222Packed 2222 r2222Den 2304 404 46 := @join r2222Packed 2222 r2222Den 2304 256 148 27 19 r2222S2304N256 r2222S2560N148
theorem r2222Part3 : Budget r2222Packed 2222 r2222Den 2304 404 46 := r2222S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
