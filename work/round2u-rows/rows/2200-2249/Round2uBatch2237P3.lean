import Round2uBatch2237Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2237G144 : Budget r2237Packed 2237 r2237Den 2304 16 4 := by decide +kernel
private theorem r2237G145 : Budget r2237Packed 2237 r2237Den 2320 16 4 := by decide +kernel
private theorem r2237G146 : Budget r2237Packed 2237 r2237Den 2336 16 2 := by decide +kernel
private theorem r2237G147 : Budget r2237Packed 2237 r2237Den 2352 16 2 := by decide +kernel
private theorem r2237G148 : Budget r2237Packed 2237 r2237Den 2368 16 2 := by decide +kernel
private theorem r2237G149 : Budget r2237Packed 2237 r2237Den 2384 16 1 := by decide +kernel
private theorem r2237G150 : Budget r2237Packed 2237 r2237Den 2400 16 1 := by decide +kernel
private theorem r2237G151 : Budget r2237Packed 2237 r2237Den 2416 16 1 := by decide +kernel
private theorem r2237G152 : Budget r2237Packed 2237 r2237Den 2432 16 1 := by decide +kernel
private theorem r2237G153 : Budget r2237Packed 2237 r2237Den 2448 16 1 := by decide +kernel
private theorem r2237G154 : Budget r2237Packed 2237 r2237Den 2464 16 1 := by decide +kernel
private theorem r2237G155 : Budget r2237Packed 2237 r2237Den 2480 16 1 := by decide +kernel
private theorem r2237G156 : Budget r2237Packed 2237 r2237Den 2496 16 1 := by decide +kernel
private theorem r2237G157 : Budget r2237Packed 2237 r2237Den 2512 16 1 := by decide +kernel
private theorem r2237G158 : Budget r2237Packed 2237 r2237Den 2528 16 1 := by decide +kernel
private theorem r2237G159 : Budget r2237Packed 2237 r2237Den 2544 16 1 := by decide +kernel
private theorem r2237G160 : Budget r2237Packed 2237 r2237Den 2560 16 1 := by decide +kernel
private theorem r2237G161 : Budget r2237Packed 2237 r2237Den 2576 16 1 := by decide +kernel
private theorem r2237G162 : Budget r2237Packed 2237 r2237Den 2592 16 2 := by decide +kernel
private theorem r2237G163 : Budget r2237Packed 2237 r2237Den 2608 16 2 := by decide +kernel
private theorem r2237G164 : Budget r2237Packed 2237 r2237Den 2624 16 2 := by decide +kernel
private theorem r2237G165 : Budget r2237Packed 2237 r2237Den 2640 16 3 := by decide +kernel
private theorem r2237G166 : Budget r2237Packed 2237 r2237Den 2656 16 3 := by decide +kernel
private theorem r2237G167 : Budget r2237Packed 2237 r2237Den 2672 16 2 := by decide +kernel
private theorem r2237G168 : Budget r2237Packed 2237 r2237Den 2688 16 1 := by decide +kernel
private theorem r2237G169 : Budget r2237Packed 2237 r2237Den 2704 4 0 := by decide +kernel
private theorem r2237S2304N32 : Budget r2237Packed 2237 r2237Den 2304 32 8 := @join r2237Packed 2237 r2237Den 2304 16 16 4 4 r2237G144 r2237G145
private theorem r2237S2336N32 : Budget r2237Packed 2237 r2237Den 2336 32 4 := @join r2237Packed 2237 r2237Den 2336 16 16 2 2 r2237G146 r2237G147
private theorem r2237S2368N32 : Budget r2237Packed 2237 r2237Den 2368 32 3 := @join r2237Packed 2237 r2237Den 2368 16 16 2 1 r2237G148 r2237G149
private theorem r2237S2400N32 : Budget r2237Packed 2237 r2237Den 2400 32 2 := @join r2237Packed 2237 r2237Den 2400 16 16 1 1 r2237G150 r2237G151
private theorem r2237S2432N32 : Budget r2237Packed 2237 r2237Den 2432 32 2 := @join r2237Packed 2237 r2237Den 2432 16 16 1 1 r2237G152 r2237G153
private theorem r2237S2464N32 : Budget r2237Packed 2237 r2237Den 2464 32 2 := @join r2237Packed 2237 r2237Den 2464 16 16 1 1 r2237G154 r2237G155
private theorem r2237S2496N32 : Budget r2237Packed 2237 r2237Den 2496 32 2 := @join r2237Packed 2237 r2237Den 2496 16 16 1 1 r2237G156 r2237G157
private theorem r2237S2528N32 : Budget r2237Packed 2237 r2237Den 2528 32 2 := @join r2237Packed 2237 r2237Den 2528 16 16 1 1 r2237G158 r2237G159
private theorem r2237S2560N32 : Budget r2237Packed 2237 r2237Den 2560 32 2 := @join r2237Packed 2237 r2237Den 2560 16 16 1 1 r2237G160 r2237G161
private theorem r2237S2592N32 : Budget r2237Packed 2237 r2237Den 2592 32 4 := @join r2237Packed 2237 r2237Den 2592 16 16 2 2 r2237G162 r2237G163
private theorem r2237S2624N32 : Budget r2237Packed 2237 r2237Den 2624 32 5 := @join r2237Packed 2237 r2237Den 2624 16 16 2 3 r2237G164 r2237G165
private theorem r2237S2656N32 : Budget r2237Packed 2237 r2237Den 2656 32 5 := @join r2237Packed 2237 r2237Den 2656 16 16 3 2 r2237G166 r2237G167
private theorem r2237S2688N20 : Budget r2237Packed 2237 r2237Den 2688 20 1 := @join r2237Packed 2237 r2237Den 2688 16 4 1 0 r2237G168 r2237G169
private theorem r2237S2304N64 : Budget r2237Packed 2237 r2237Den 2304 64 12 := @join r2237Packed 2237 r2237Den 2304 32 32 8 4 r2237S2304N32 r2237S2336N32
private theorem r2237S2368N64 : Budget r2237Packed 2237 r2237Den 2368 64 5 := @join r2237Packed 2237 r2237Den 2368 32 32 3 2 r2237S2368N32 r2237S2400N32
private theorem r2237S2432N64 : Budget r2237Packed 2237 r2237Den 2432 64 4 := @join r2237Packed 2237 r2237Den 2432 32 32 2 2 r2237S2432N32 r2237S2464N32
private theorem r2237S2496N64 : Budget r2237Packed 2237 r2237Den 2496 64 4 := @join r2237Packed 2237 r2237Den 2496 32 32 2 2 r2237S2496N32 r2237S2528N32
private theorem r2237S2560N64 : Budget r2237Packed 2237 r2237Den 2560 64 6 := @join r2237Packed 2237 r2237Den 2560 32 32 2 4 r2237S2560N32 r2237S2592N32
private theorem r2237S2624N64 : Budget r2237Packed 2237 r2237Den 2624 64 10 := @join r2237Packed 2237 r2237Den 2624 32 32 5 5 r2237S2624N32 r2237S2656N32
private theorem r2237S2304N128 : Budget r2237Packed 2237 r2237Den 2304 128 17 := @join r2237Packed 2237 r2237Den 2304 64 64 12 5 r2237S2304N64 r2237S2368N64
private theorem r2237S2432N128 : Budget r2237Packed 2237 r2237Den 2432 128 8 := @join r2237Packed 2237 r2237Den 2432 64 64 4 4 r2237S2432N64 r2237S2496N64
private theorem r2237S2560N128 : Budget r2237Packed 2237 r2237Den 2560 128 16 := @join r2237Packed 2237 r2237Den 2560 64 64 6 10 r2237S2560N64 r2237S2624N64
private theorem r2237S2304N256 : Budget r2237Packed 2237 r2237Den 2304 256 25 := @join r2237Packed 2237 r2237Den 2304 128 128 17 8 r2237S2304N128 r2237S2432N128
private theorem r2237S2560N148 : Budget r2237Packed 2237 r2237Den 2560 148 17 := @join r2237Packed 2237 r2237Den 2560 128 20 16 1 r2237S2560N128 r2237S2688N20
private theorem r2237S2304N404 : Budget r2237Packed 2237 r2237Den 2304 404 42 := @join r2237Packed 2237 r2237Den 2304 256 148 25 17 r2237S2304N256 r2237S2560N148
theorem r2237Part3 : Budget r2237Packed 2237 r2237Den 2304 404 42 := r2237S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
