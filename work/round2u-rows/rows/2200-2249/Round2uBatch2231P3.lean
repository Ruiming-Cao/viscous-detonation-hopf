import Round2uBatch2231Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2231G144 : Budget r2231Packed 2231 r2231Den 2304 16 3 := by decide +kernel
private theorem r2231G145 : Budget r2231Packed 2231 r2231Den 2320 16 1 := by decide +kernel
private theorem r2231G146 : Budget r2231Packed 2231 r2231Den 2336 16 1 := by decide +kernel
private theorem r2231G147 : Budget r2231Packed 2231 r2231Den 2352 16 1 := by decide +kernel
private theorem r2231G148 : Budget r2231Packed 2231 r2231Den 2368 16 1 := by decide +kernel
private theorem r2231G149 : Budget r2231Packed 2231 r2231Den 2384 16 1 := by decide +kernel
private theorem r2231G150 : Budget r2231Packed 2231 r2231Den 2400 16 1 := by decide +kernel
private theorem r2231G151 : Budget r2231Packed 2231 r2231Den 2416 16 1 := by decide +kernel
private theorem r2231G152 : Budget r2231Packed 2231 r2231Den 2432 16 1 := by decide +kernel
private theorem r2231G153 : Budget r2231Packed 2231 r2231Den 2448 16 1 := by decide +kernel
private theorem r2231G154 : Budget r2231Packed 2231 r2231Den 2464 16 1 := by decide +kernel
private theorem r2231G155 : Budget r2231Packed 2231 r2231Den 2480 16 1 := by decide +kernel
private theorem r2231G156 : Budget r2231Packed 2231 r2231Den 2496 16 1 := by decide +kernel
private theorem r2231G157 : Budget r2231Packed 2231 r2231Den 2512 16 1 := by decide +kernel
private theorem r2231G158 : Budget r2231Packed 2231 r2231Den 2528 16 1 := by decide +kernel
private theorem r2231G159 : Budget r2231Packed 2231 r2231Den 2544 16 1 := by decide +kernel
private theorem r2231G160 : Budget r2231Packed 2231 r2231Den 2560 16 1 := by decide +kernel
private theorem r2231G161 : Budget r2231Packed 2231 r2231Den 2576 16 1 := by decide +kernel
private theorem r2231G162 : Budget r2231Packed 2231 r2231Den 2592 16 1 := by decide +kernel
private theorem r2231G163 : Budget r2231Packed 2231 r2231Den 2608 16 1 := by decide +kernel
private theorem r2231G164 : Budget r2231Packed 2231 r2231Den 2624 16 1 := by decide +kernel
private theorem r2231G165 : Budget r2231Packed 2231 r2231Den 2640 16 2 := by decide +kernel
private theorem r2231G166 : Budget r2231Packed 2231 r2231Den 2656 16 2 := by decide +kernel
private theorem r2231G167 : Budget r2231Packed 2231 r2231Den 2672 16 1 := by decide +kernel
private theorem r2231G168 : Budget r2231Packed 2231 r2231Den 2688 16 1 := by decide +kernel
private theorem r2231G169 : Budget r2231Packed 2231 r2231Den 2704 4 0 := by decide +kernel
private theorem r2231S2304N32 : Budget r2231Packed 2231 r2231Den 2304 32 4 := @join r2231Packed 2231 r2231Den 2304 16 16 3 1 r2231G144 r2231G145
private theorem r2231S2336N32 : Budget r2231Packed 2231 r2231Den 2336 32 2 := @join r2231Packed 2231 r2231Den 2336 16 16 1 1 r2231G146 r2231G147
private theorem r2231S2368N32 : Budget r2231Packed 2231 r2231Den 2368 32 2 := @join r2231Packed 2231 r2231Den 2368 16 16 1 1 r2231G148 r2231G149
private theorem r2231S2400N32 : Budget r2231Packed 2231 r2231Den 2400 32 2 := @join r2231Packed 2231 r2231Den 2400 16 16 1 1 r2231G150 r2231G151
private theorem r2231S2432N32 : Budget r2231Packed 2231 r2231Den 2432 32 2 := @join r2231Packed 2231 r2231Den 2432 16 16 1 1 r2231G152 r2231G153
private theorem r2231S2464N32 : Budget r2231Packed 2231 r2231Den 2464 32 2 := @join r2231Packed 2231 r2231Den 2464 16 16 1 1 r2231G154 r2231G155
private theorem r2231S2496N32 : Budget r2231Packed 2231 r2231Den 2496 32 2 := @join r2231Packed 2231 r2231Den 2496 16 16 1 1 r2231G156 r2231G157
private theorem r2231S2528N32 : Budget r2231Packed 2231 r2231Den 2528 32 2 := @join r2231Packed 2231 r2231Den 2528 16 16 1 1 r2231G158 r2231G159
private theorem r2231S2560N32 : Budget r2231Packed 2231 r2231Den 2560 32 2 := @join r2231Packed 2231 r2231Den 2560 16 16 1 1 r2231G160 r2231G161
private theorem r2231S2592N32 : Budget r2231Packed 2231 r2231Den 2592 32 2 := @join r2231Packed 2231 r2231Den 2592 16 16 1 1 r2231G162 r2231G163
private theorem r2231S2624N32 : Budget r2231Packed 2231 r2231Den 2624 32 3 := @join r2231Packed 2231 r2231Den 2624 16 16 1 2 r2231G164 r2231G165
private theorem r2231S2656N32 : Budget r2231Packed 2231 r2231Den 2656 32 3 := @join r2231Packed 2231 r2231Den 2656 16 16 2 1 r2231G166 r2231G167
private theorem r2231S2688N20 : Budget r2231Packed 2231 r2231Den 2688 20 1 := @join r2231Packed 2231 r2231Den 2688 16 4 1 0 r2231G168 r2231G169
private theorem r2231S2304N64 : Budget r2231Packed 2231 r2231Den 2304 64 6 := @join r2231Packed 2231 r2231Den 2304 32 32 4 2 r2231S2304N32 r2231S2336N32
private theorem r2231S2368N64 : Budget r2231Packed 2231 r2231Den 2368 64 4 := @join r2231Packed 2231 r2231Den 2368 32 32 2 2 r2231S2368N32 r2231S2400N32
private theorem r2231S2432N64 : Budget r2231Packed 2231 r2231Den 2432 64 4 := @join r2231Packed 2231 r2231Den 2432 32 32 2 2 r2231S2432N32 r2231S2464N32
private theorem r2231S2496N64 : Budget r2231Packed 2231 r2231Den 2496 64 4 := @join r2231Packed 2231 r2231Den 2496 32 32 2 2 r2231S2496N32 r2231S2528N32
private theorem r2231S2560N64 : Budget r2231Packed 2231 r2231Den 2560 64 4 := @join r2231Packed 2231 r2231Den 2560 32 32 2 2 r2231S2560N32 r2231S2592N32
private theorem r2231S2624N64 : Budget r2231Packed 2231 r2231Den 2624 64 6 := @join r2231Packed 2231 r2231Den 2624 32 32 3 3 r2231S2624N32 r2231S2656N32
private theorem r2231S2304N128 : Budget r2231Packed 2231 r2231Den 2304 128 10 := @join r2231Packed 2231 r2231Den 2304 64 64 6 4 r2231S2304N64 r2231S2368N64
private theorem r2231S2432N128 : Budget r2231Packed 2231 r2231Den 2432 128 8 := @join r2231Packed 2231 r2231Den 2432 64 64 4 4 r2231S2432N64 r2231S2496N64
private theorem r2231S2560N128 : Budget r2231Packed 2231 r2231Den 2560 128 10 := @join r2231Packed 2231 r2231Den 2560 64 64 4 6 r2231S2560N64 r2231S2624N64
private theorem r2231S2304N256 : Budget r2231Packed 2231 r2231Den 2304 256 18 := @join r2231Packed 2231 r2231Den 2304 128 128 10 8 r2231S2304N128 r2231S2432N128
private theorem r2231S2560N148 : Budget r2231Packed 2231 r2231Den 2560 148 11 := @join r2231Packed 2231 r2231Den 2560 128 20 10 1 r2231S2560N128 r2231S2688N20
private theorem r2231S2304N404 : Budget r2231Packed 2231 r2231Den 2304 404 29 := @join r2231Packed 2231 r2231Den 2304 256 148 18 11 r2231S2304N256 r2231S2560N148
theorem r2231Part3 : Budget r2231Packed 2231 r2231Den 2304 404 29 := r2231S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
