import Round2uBatch2245Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2245G144 : Budget r2245Packed 2245 r2245Den 2304 16 5 := by decide +kernel
private theorem r2245G145 : Budget r2245Packed 2245 r2245Den 2320 16 5 := by decide +kernel
private theorem r2245G146 : Budget r2245Packed 2245 r2245Den 2336 16 3 := by decide +kernel
private theorem r2245G147 : Budget r2245Packed 2245 r2245Den 2352 16 2 := by decide +kernel
private theorem r2245G148 : Budget r2245Packed 2245 r2245Den 2368 16 1 := by decide +kernel
private theorem r2245G149 : Budget r2245Packed 2245 r2245Den 2384 16 1 := by decide +kernel
private theorem r2245G150 : Budget r2245Packed 2245 r2245Den 2400 16 1 := by decide +kernel
private theorem r2245G151 : Budget r2245Packed 2245 r2245Den 2416 16 1 := by decide +kernel
private theorem r2245G152 : Budget r2245Packed 2245 r2245Den 2432 16 1 := by decide +kernel
private theorem r2245G153 : Budget r2245Packed 2245 r2245Den 2448 16 1 := by decide +kernel
private theorem r2245G154 : Budget r2245Packed 2245 r2245Den 2464 16 1 := by decide +kernel
private theorem r2245G155 : Budget r2245Packed 2245 r2245Den 2480 16 1 := by decide +kernel
private theorem r2245G156 : Budget r2245Packed 2245 r2245Den 2496 16 1 := by decide +kernel
private theorem r2245G157 : Budget r2245Packed 2245 r2245Den 2512 16 1 := by decide +kernel
private theorem r2245G158 : Budget r2245Packed 2245 r2245Den 2528 16 1 := by decide +kernel
private theorem r2245G159 : Budget r2245Packed 2245 r2245Den 2544 16 1 := by decide +kernel
private theorem r2245G160 : Budget r2245Packed 2245 r2245Den 2560 16 1 := by decide +kernel
private theorem r2245G161 : Budget r2245Packed 2245 r2245Den 2576 16 1 := by decide +kernel
private theorem r2245G162 : Budget r2245Packed 2245 r2245Den 2592 16 2 := by decide +kernel
private theorem r2245G163 : Budget r2245Packed 2245 r2245Den 2608 16 2 := by decide +kernel
private theorem r2245G164 : Budget r2245Packed 2245 r2245Den 2624 16 3 := by decide +kernel
private theorem r2245G165 : Budget r2245Packed 2245 r2245Den 2640 16 4 := by decide +kernel
private theorem r2245G166 : Budget r2245Packed 2245 r2245Den 2656 16 4 := by decide +kernel
private theorem r2245G167 : Budget r2245Packed 2245 r2245Den 2672 16 3 := by decide +kernel
private theorem r2245G168 : Budget r2245Packed 2245 r2245Den 2688 16 1 := by decide +kernel
private theorem r2245G169 : Budget r2245Packed 2245 r2245Den 2704 4 0 := by decide +kernel
private theorem r2245S2304N32 : Budget r2245Packed 2245 r2245Den 2304 32 10 := @join r2245Packed 2245 r2245Den 2304 16 16 5 5 r2245G144 r2245G145
private theorem r2245S2336N32 : Budget r2245Packed 2245 r2245Den 2336 32 5 := @join r2245Packed 2245 r2245Den 2336 16 16 3 2 r2245G146 r2245G147
private theorem r2245S2368N32 : Budget r2245Packed 2245 r2245Den 2368 32 2 := @join r2245Packed 2245 r2245Den 2368 16 16 1 1 r2245G148 r2245G149
private theorem r2245S2400N32 : Budget r2245Packed 2245 r2245Den 2400 32 2 := @join r2245Packed 2245 r2245Den 2400 16 16 1 1 r2245G150 r2245G151
private theorem r2245S2432N32 : Budget r2245Packed 2245 r2245Den 2432 32 2 := @join r2245Packed 2245 r2245Den 2432 16 16 1 1 r2245G152 r2245G153
private theorem r2245S2464N32 : Budget r2245Packed 2245 r2245Den 2464 32 2 := @join r2245Packed 2245 r2245Den 2464 16 16 1 1 r2245G154 r2245G155
private theorem r2245S2496N32 : Budget r2245Packed 2245 r2245Den 2496 32 2 := @join r2245Packed 2245 r2245Den 2496 16 16 1 1 r2245G156 r2245G157
private theorem r2245S2528N32 : Budget r2245Packed 2245 r2245Den 2528 32 2 := @join r2245Packed 2245 r2245Den 2528 16 16 1 1 r2245G158 r2245G159
private theorem r2245S2560N32 : Budget r2245Packed 2245 r2245Den 2560 32 2 := @join r2245Packed 2245 r2245Den 2560 16 16 1 1 r2245G160 r2245G161
private theorem r2245S2592N32 : Budget r2245Packed 2245 r2245Den 2592 32 4 := @join r2245Packed 2245 r2245Den 2592 16 16 2 2 r2245G162 r2245G163
private theorem r2245S2624N32 : Budget r2245Packed 2245 r2245Den 2624 32 7 := @join r2245Packed 2245 r2245Den 2624 16 16 3 4 r2245G164 r2245G165
private theorem r2245S2656N32 : Budget r2245Packed 2245 r2245Den 2656 32 7 := @join r2245Packed 2245 r2245Den 2656 16 16 4 3 r2245G166 r2245G167
private theorem r2245S2688N20 : Budget r2245Packed 2245 r2245Den 2688 20 1 := @join r2245Packed 2245 r2245Den 2688 16 4 1 0 r2245G168 r2245G169
private theorem r2245S2304N64 : Budget r2245Packed 2245 r2245Den 2304 64 15 := @join r2245Packed 2245 r2245Den 2304 32 32 10 5 r2245S2304N32 r2245S2336N32
private theorem r2245S2368N64 : Budget r2245Packed 2245 r2245Den 2368 64 4 := @join r2245Packed 2245 r2245Den 2368 32 32 2 2 r2245S2368N32 r2245S2400N32
private theorem r2245S2432N64 : Budget r2245Packed 2245 r2245Den 2432 64 4 := @join r2245Packed 2245 r2245Den 2432 32 32 2 2 r2245S2432N32 r2245S2464N32
private theorem r2245S2496N64 : Budget r2245Packed 2245 r2245Den 2496 64 4 := @join r2245Packed 2245 r2245Den 2496 32 32 2 2 r2245S2496N32 r2245S2528N32
private theorem r2245S2560N64 : Budget r2245Packed 2245 r2245Den 2560 64 6 := @join r2245Packed 2245 r2245Den 2560 32 32 2 4 r2245S2560N32 r2245S2592N32
private theorem r2245S2624N64 : Budget r2245Packed 2245 r2245Den 2624 64 14 := @join r2245Packed 2245 r2245Den 2624 32 32 7 7 r2245S2624N32 r2245S2656N32
private theorem r2245S2304N128 : Budget r2245Packed 2245 r2245Den 2304 128 19 := @join r2245Packed 2245 r2245Den 2304 64 64 15 4 r2245S2304N64 r2245S2368N64
private theorem r2245S2432N128 : Budget r2245Packed 2245 r2245Den 2432 128 8 := @join r2245Packed 2245 r2245Den 2432 64 64 4 4 r2245S2432N64 r2245S2496N64
private theorem r2245S2560N128 : Budget r2245Packed 2245 r2245Den 2560 128 20 := @join r2245Packed 2245 r2245Den 2560 64 64 6 14 r2245S2560N64 r2245S2624N64
private theorem r2245S2304N256 : Budget r2245Packed 2245 r2245Den 2304 256 27 := @join r2245Packed 2245 r2245Den 2304 128 128 19 8 r2245S2304N128 r2245S2432N128
private theorem r2245S2560N148 : Budget r2245Packed 2245 r2245Den 2560 148 21 := @join r2245Packed 2245 r2245Den 2560 128 20 20 1 r2245S2560N128 r2245S2688N20
private theorem r2245S2304N404 : Budget r2245Packed 2245 r2245Den 2304 404 48 := @join r2245Packed 2245 r2245Den 2304 256 148 27 21 r2245S2304N256 r2245S2560N148
theorem r2245Part3 : Budget r2245Packed 2245 r2245Den 2304 404 48 := r2245S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
