import Round2uBatch2224Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2224G144 : Budget r2224Packed 2224 r2224Den 2304 16 1 := by decide +kernel
private theorem r2224G145 : Budget r2224Packed 2224 r2224Den 2320 16 2 := by decide +kernel
private theorem r2224G146 : Budget r2224Packed 2224 r2224Den 2336 16 1 := by decide +kernel
private theorem r2224G147 : Budget r2224Packed 2224 r2224Den 2352 16 1 := by decide +kernel
private theorem r2224G148 : Budget r2224Packed 2224 r2224Den 2368 16 1 := by decide +kernel
private theorem r2224G149 : Budget r2224Packed 2224 r2224Den 2384 16 1 := by decide +kernel
private theorem r2224G150 : Budget r2224Packed 2224 r2224Den 2400 16 1 := by decide +kernel
private theorem r2224G151 : Budget r2224Packed 2224 r2224Den 2416 16 1 := by decide +kernel
private theorem r2224G152 : Budget r2224Packed 2224 r2224Den 2432 16 1 := by decide +kernel
private theorem r2224G153 : Budget r2224Packed 2224 r2224Den 2448 16 1 := by decide +kernel
private theorem r2224G154 : Budget r2224Packed 2224 r2224Den 2464 16 1 := by decide +kernel
private theorem r2224G155 : Budget r2224Packed 2224 r2224Den 2480 16 1 := by decide +kernel
private theorem r2224G156 : Budget r2224Packed 2224 r2224Den 2496 16 1 := by decide +kernel
private theorem r2224G157 : Budget r2224Packed 2224 r2224Den 2512 16 1 := by decide +kernel
private theorem r2224G158 : Budget r2224Packed 2224 r2224Den 2528 16 1 := by decide +kernel
private theorem r2224G159 : Budget r2224Packed 2224 r2224Den 2544 16 1 := by decide +kernel
private theorem r2224G160 : Budget r2224Packed 2224 r2224Den 2560 16 1 := by decide +kernel
private theorem r2224G161 : Budget r2224Packed 2224 r2224Den 2576 16 1 := by decide +kernel
private theorem r2224G162 : Budget r2224Packed 2224 r2224Den 2592 16 1 := by decide +kernel
private theorem r2224G163 : Budget r2224Packed 2224 r2224Den 2608 16 1 := by decide +kernel
private theorem r2224G164 : Budget r2224Packed 2224 r2224Den 2624 16 1 := by decide +kernel
private theorem r2224G165 : Budget r2224Packed 2224 r2224Den 2640 16 1 := by decide +kernel
private theorem r2224G166 : Budget r2224Packed 2224 r2224Den 2656 16 1 := by decide +kernel
private theorem r2224G167 : Budget r2224Packed 2224 r2224Den 2672 16 1 := by decide +kernel
private theorem r2224G168 : Budget r2224Packed 2224 r2224Den 2688 16 1 := by decide +kernel
private theorem r2224G169 : Budget r2224Packed 2224 r2224Den 2704 4 0 := by decide +kernel
private theorem r2224S2304N32 : Budget r2224Packed 2224 r2224Den 2304 32 3 := @join r2224Packed 2224 r2224Den 2304 16 16 1 2 r2224G144 r2224G145
private theorem r2224S2336N32 : Budget r2224Packed 2224 r2224Den 2336 32 2 := @join r2224Packed 2224 r2224Den 2336 16 16 1 1 r2224G146 r2224G147
private theorem r2224S2368N32 : Budget r2224Packed 2224 r2224Den 2368 32 2 := @join r2224Packed 2224 r2224Den 2368 16 16 1 1 r2224G148 r2224G149
private theorem r2224S2400N32 : Budget r2224Packed 2224 r2224Den 2400 32 2 := @join r2224Packed 2224 r2224Den 2400 16 16 1 1 r2224G150 r2224G151
private theorem r2224S2432N32 : Budget r2224Packed 2224 r2224Den 2432 32 2 := @join r2224Packed 2224 r2224Den 2432 16 16 1 1 r2224G152 r2224G153
private theorem r2224S2464N32 : Budget r2224Packed 2224 r2224Den 2464 32 2 := @join r2224Packed 2224 r2224Den 2464 16 16 1 1 r2224G154 r2224G155
private theorem r2224S2496N32 : Budget r2224Packed 2224 r2224Den 2496 32 2 := @join r2224Packed 2224 r2224Den 2496 16 16 1 1 r2224G156 r2224G157
private theorem r2224S2528N32 : Budget r2224Packed 2224 r2224Den 2528 32 2 := @join r2224Packed 2224 r2224Den 2528 16 16 1 1 r2224G158 r2224G159
private theorem r2224S2560N32 : Budget r2224Packed 2224 r2224Den 2560 32 2 := @join r2224Packed 2224 r2224Den 2560 16 16 1 1 r2224G160 r2224G161
private theorem r2224S2592N32 : Budget r2224Packed 2224 r2224Den 2592 32 2 := @join r2224Packed 2224 r2224Den 2592 16 16 1 1 r2224G162 r2224G163
private theorem r2224S2624N32 : Budget r2224Packed 2224 r2224Den 2624 32 2 := @join r2224Packed 2224 r2224Den 2624 16 16 1 1 r2224G164 r2224G165
private theorem r2224S2656N32 : Budget r2224Packed 2224 r2224Den 2656 32 2 := @join r2224Packed 2224 r2224Den 2656 16 16 1 1 r2224G166 r2224G167
private theorem r2224S2688N20 : Budget r2224Packed 2224 r2224Den 2688 20 1 := @join r2224Packed 2224 r2224Den 2688 16 4 1 0 r2224G168 r2224G169
private theorem r2224S2304N64 : Budget r2224Packed 2224 r2224Den 2304 64 5 := @join r2224Packed 2224 r2224Den 2304 32 32 3 2 r2224S2304N32 r2224S2336N32
private theorem r2224S2368N64 : Budget r2224Packed 2224 r2224Den 2368 64 4 := @join r2224Packed 2224 r2224Den 2368 32 32 2 2 r2224S2368N32 r2224S2400N32
private theorem r2224S2432N64 : Budget r2224Packed 2224 r2224Den 2432 64 4 := @join r2224Packed 2224 r2224Den 2432 32 32 2 2 r2224S2432N32 r2224S2464N32
private theorem r2224S2496N64 : Budget r2224Packed 2224 r2224Den 2496 64 4 := @join r2224Packed 2224 r2224Den 2496 32 32 2 2 r2224S2496N32 r2224S2528N32
private theorem r2224S2560N64 : Budget r2224Packed 2224 r2224Den 2560 64 4 := @join r2224Packed 2224 r2224Den 2560 32 32 2 2 r2224S2560N32 r2224S2592N32
private theorem r2224S2624N64 : Budget r2224Packed 2224 r2224Den 2624 64 4 := @join r2224Packed 2224 r2224Den 2624 32 32 2 2 r2224S2624N32 r2224S2656N32
private theorem r2224S2304N128 : Budget r2224Packed 2224 r2224Den 2304 128 9 := @join r2224Packed 2224 r2224Den 2304 64 64 5 4 r2224S2304N64 r2224S2368N64
private theorem r2224S2432N128 : Budget r2224Packed 2224 r2224Den 2432 128 8 := @join r2224Packed 2224 r2224Den 2432 64 64 4 4 r2224S2432N64 r2224S2496N64
private theorem r2224S2560N128 : Budget r2224Packed 2224 r2224Den 2560 128 8 := @join r2224Packed 2224 r2224Den 2560 64 64 4 4 r2224S2560N64 r2224S2624N64
private theorem r2224S2304N256 : Budget r2224Packed 2224 r2224Den 2304 256 17 := @join r2224Packed 2224 r2224Den 2304 128 128 9 8 r2224S2304N128 r2224S2432N128
private theorem r2224S2560N148 : Budget r2224Packed 2224 r2224Den 2560 148 9 := @join r2224Packed 2224 r2224Den 2560 128 20 8 1 r2224S2560N128 r2224S2688N20
private theorem r2224S2304N404 : Budget r2224Packed 2224 r2224Den 2304 404 26 := @join r2224Packed 2224 r2224Den 2304 256 148 17 9 r2224S2304N256 r2224S2560N148
theorem r2224Part3 : Budget r2224Packed 2224 r2224Den 2304 404 26 := r2224S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
