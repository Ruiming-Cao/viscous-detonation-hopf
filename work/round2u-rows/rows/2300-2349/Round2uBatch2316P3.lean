import Round2uBatch2316Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2316G144 : Budget r2316Packed 2316 r2316Den 2304 16 9 := by decide +kernel
private theorem r2316G145 : Budget r2316Packed 2316 r2316Den 2320 16 11 := by decide +kernel
private theorem r2316G146 : Budget r2316Packed 2316 r2316Den 2336 16 6 := by decide +kernel
private theorem r2316G147 : Budget r2316Packed 2316 r2316Den 2352 16 3 := by decide +kernel
private theorem r2316G148 : Budget r2316Packed 2316 r2316Den 2368 16 3 := by decide +kernel
private theorem r2316G149 : Budget r2316Packed 2316 r2316Den 2384 16 1 := by decide +kernel
private theorem r2316G150 : Budget r2316Packed 2316 r2316Den 2400 16 1 := by decide +kernel
private theorem r2316G151 : Budget r2316Packed 2316 r2316Den 2416 16 2 := by decide +kernel
private theorem r2316G152 : Budget r2316Packed 2316 r2316Den 2432 16 2 := by decide +kernel
private theorem r2316G153 : Budget r2316Packed 2316 r2316Den 2448 16 1 := by decide +kernel
private theorem r2316G154 : Budget r2316Packed 2316 r2316Den 2464 16 1 := by decide +kernel
private theorem r2316G155 : Budget r2316Packed 2316 r2316Den 2480 16 1 := by decide +kernel
private theorem r2316G156 : Budget r2316Packed 2316 r2316Den 2496 16 2 := by decide +kernel
private theorem r2316G157 : Budget r2316Packed 2316 r2316Den 2512 16 2 := by decide +kernel
private theorem r2316G158 : Budget r2316Packed 2316 r2316Den 2528 16 2 := by decide +kernel
private theorem r2316G159 : Budget r2316Packed 2316 r2316Den 2544 16 3 := by decide +kernel
private theorem r2316G160 : Budget r2316Packed 2316 r2316Den 2560 16 3 := by decide +kernel
private theorem r2316G161 : Budget r2316Packed 2316 r2316Den 2576 16 2 := by decide +kernel
private theorem r2316G162 : Budget r2316Packed 2316 r2316Den 2592 16 4 := by decide +kernel
private theorem r2316G163 : Budget r2316Packed 2316 r2316Den 2608 16 5 := by decide +kernel
private theorem r2316G164 : Budget r2316Packed 2316 r2316Den 2624 16 5 := by decide +kernel
private theorem r2316G165 : Budget r2316Packed 2316 r2316Den 2640 16 12 := by decide +kernel
private theorem r2316G166 : Budget r2316Packed 2316 r2316Den 2656 16 7 := by decide +kernel
private theorem r2316G167 : Budget r2316Packed 2316 r2316Den 2672 16 12 := by decide +kernel
private theorem r2316G168 : Budget r2316Packed 2316 r2316Den 2688 16 1 := by decide +kernel
private theorem r2316G169 : Budget r2316Packed 2316 r2316Den 2704 4 0 := by decide +kernel
private theorem r2316S2304N32 : Budget r2316Packed 2316 r2316Den 2304 32 20 := @join r2316Packed 2316 r2316Den 2304 16 16 9 11 r2316G144 r2316G145
private theorem r2316S2336N32 : Budget r2316Packed 2316 r2316Den 2336 32 9 := @join r2316Packed 2316 r2316Den 2336 16 16 6 3 r2316G146 r2316G147
private theorem r2316S2368N32 : Budget r2316Packed 2316 r2316Den 2368 32 4 := @join r2316Packed 2316 r2316Den 2368 16 16 3 1 r2316G148 r2316G149
private theorem r2316S2400N32 : Budget r2316Packed 2316 r2316Den 2400 32 3 := @join r2316Packed 2316 r2316Den 2400 16 16 1 2 r2316G150 r2316G151
private theorem r2316S2432N32 : Budget r2316Packed 2316 r2316Den 2432 32 3 := @join r2316Packed 2316 r2316Den 2432 16 16 2 1 r2316G152 r2316G153
private theorem r2316S2464N32 : Budget r2316Packed 2316 r2316Den 2464 32 2 := @join r2316Packed 2316 r2316Den 2464 16 16 1 1 r2316G154 r2316G155
private theorem r2316S2496N32 : Budget r2316Packed 2316 r2316Den 2496 32 4 := @join r2316Packed 2316 r2316Den 2496 16 16 2 2 r2316G156 r2316G157
private theorem r2316S2528N32 : Budget r2316Packed 2316 r2316Den 2528 32 5 := @join r2316Packed 2316 r2316Den 2528 16 16 2 3 r2316G158 r2316G159
private theorem r2316S2560N32 : Budget r2316Packed 2316 r2316Den 2560 32 5 := @join r2316Packed 2316 r2316Den 2560 16 16 3 2 r2316G160 r2316G161
private theorem r2316S2592N32 : Budget r2316Packed 2316 r2316Den 2592 32 9 := @join r2316Packed 2316 r2316Den 2592 16 16 4 5 r2316G162 r2316G163
private theorem r2316S2624N32 : Budget r2316Packed 2316 r2316Den 2624 32 17 := @join r2316Packed 2316 r2316Den 2624 16 16 5 12 r2316G164 r2316G165
private theorem r2316S2656N32 : Budget r2316Packed 2316 r2316Den 2656 32 19 := @join r2316Packed 2316 r2316Den 2656 16 16 7 12 r2316G166 r2316G167
private theorem r2316S2688N20 : Budget r2316Packed 2316 r2316Den 2688 20 1 := @join r2316Packed 2316 r2316Den 2688 16 4 1 0 r2316G168 r2316G169
private theorem r2316S2304N64 : Budget r2316Packed 2316 r2316Den 2304 64 29 := @join r2316Packed 2316 r2316Den 2304 32 32 20 9 r2316S2304N32 r2316S2336N32
private theorem r2316S2368N64 : Budget r2316Packed 2316 r2316Den 2368 64 7 := @join r2316Packed 2316 r2316Den 2368 32 32 4 3 r2316S2368N32 r2316S2400N32
private theorem r2316S2432N64 : Budget r2316Packed 2316 r2316Den 2432 64 5 := @join r2316Packed 2316 r2316Den 2432 32 32 3 2 r2316S2432N32 r2316S2464N32
private theorem r2316S2496N64 : Budget r2316Packed 2316 r2316Den 2496 64 9 := @join r2316Packed 2316 r2316Den 2496 32 32 4 5 r2316S2496N32 r2316S2528N32
private theorem r2316S2560N64 : Budget r2316Packed 2316 r2316Den 2560 64 14 := @join r2316Packed 2316 r2316Den 2560 32 32 5 9 r2316S2560N32 r2316S2592N32
private theorem r2316S2624N64 : Budget r2316Packed 2316 r2316Den 2624 64 36 := @join r2316Packed 2316 r2316Den 2624 32 32 17 19 r2316S2624N32 r2316S2656N32
private theorem r2316S2304N128 : Budget r2316Packed 2316 r2316Den 2304 128 36 := @join r2316Packed 2316 r2316Den 2304 64 64 29 7 r2316S2304N64 r2316S2368N64
private theorem r2316S2432N128 : Budget r2316Packed 2316 r2316Den 2432 128 14 := @join r2316Packed 2316 r2316Den 2432 64 64 5 9 r2316S2432N64 r2316S2496N64
private theorem r2316S2560N128 : Budget r2316Packed 2316 r2316Den 2560 128 50 := @join r2316Packed 2316 r2316Den 2560 64 64 14 36 r2316S2560N64 r2316S2624N64
private theorem r2316S2304N256 : Budget r2316Packed 2316 r2316Den 2304 256 50 := @join r2316Packed 2316 r2316Den 2304 128 128 36 14 r2316S2304N128 r2316S2432N128
private theorem r2316S2560N148 : Budget r2316Packed 2316 r2316Den 2560 148 51 := @join r2316Packed 2316 r2316Den 2560 128 20 50 1 r2316S2560N128 r2316S2688N20
private theorem r2316S2304N404 : Budget r2316Packed 2316 r2316Den 2304 404 101 := @join r2316Packed 2316 r2316Den 2304 256 148 50 51 r2316S2304N256 r2316S2560N148
theorem r2316Part3 : Budget r2316Packed 2316 r2316Den 2304 404 101 := r2316S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
