import Round2uBatch2675Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2675G144 : Budget r2675Packed 2675 r2675Den 2304 16 1 := by decide +kernel
private theorem r2675G145 : Budget r2675Packed 2675 r2675Den 2320 16 1 := by decide +kernel
private theorem r2675G146 : Budget r2675Packed 2675 r2675Den 2336 16 1 := by decide +kernel
private theorem r2675G147 : Budget r2675Packed 2675 r2675Den 2352 16 1 := by decide +kernel
private theorem r2675G148 : Budget r2675Packed 2675 r2675Den 2368 16 1 := by decide +kernel
private theorem r2675G149 : Budget r2675Packed 2675 r2675Den 2384 16 16 := by decide +kernel
private theorem r2675G150 : Budget r2675Packed 2675 r2675Den 2400 16 21 := by decide +kernel
private theorem r2675G151 : Budget r2675Packed 2675 r2675Den 2416 16 8 := by decide +kernel
private theorem r2675G152 : Budget r2675Packed 2675 r2675Den 2432 16 16 := by decide +kernel
private theorem r2675G153 : Budget r2675Packed 2675 r2675Den 2448 16 15 := by decide +kernel
private theorem r2675G154 : Budget r2675Packed 2675 r2675Den 2464 16 6 := by decide +kernel
private theorem r2675G155 : Budget r2675Packed 2675 r2675Den 2480 16 9 := by decide +kernel
private theorem r2675G156 : Budget r2675Packed 2675 r2675Den 2496 16 5 := by decide +kernel
private theorem r2675G157 : Budget r2675Packed 2675 r2675Den 2512 16 7 := by decide +kernel
private theorem r2675G158 : Budget r2675Packed 2675 r2675Den 2528 16 9 := by decide +kernel
private theorem r2675G159 : Budget r2675Packed 2675 r2675Den 2544 16 26 := by decide +kernel
private theorem r2675G160 : Budget r2675Packed 2675 r2675Den 2560 16 20 := by decide +kernel
private theorem r2675G161 : Budget r2675Packed 2675 r2675Den 2576 16 33 := by decide +kernel
private theorem r2675G162 : Budget r2675Packed 2675 r2675Den 2592 16 46 := by decide +kernel
private theorem r2675G163 : Budget r2675Packed 2675 r2675Den 2608 16 78 := by decide +kernel
private theorem r2675G164 : Budget r2675Packed 2675 r2675Den 2624 16 61 := by decide +kernel
private theorem r2675G165 : Budget r2675Packed 2675 r2675Den 2640 16 200 := by decide +kernel
private theorem r2675G166 : Budget r2675Packed 2675 r2675Den 2656 16 198 := by decide +kernel
private theorem r2675G167 : Budget r2675Packed 2675 r2675Den 2672 16 227 := by decide +kernel
private theorem r2675G168 : Budget r2675Packed 2675 r2675Den 2688 16 3 := by decide +kernel
private theorem r2675G169 : Budget r2675Packed 2675 r2675Den 2704 4 0 := by decide +kernel
private theorem r2675S2304N32 : Budget r2675Packed 2675 r2675Den 2304 32 2 := @join r2675Packed 2675 r2675Den 2304 16 16 1 1 r2675G144 r2675G145
private theorem r2675S2336N32 : Budget r2675Packed 2675 r2675Den 2336 32 2 := @join r2675Packed 2675 r2675Den 2336 16 16 1 1 r2675G146 r2675G147
private theorem r2675S2368N32 : Budget r2675Packed 2675 r2675Den 2368 32 17 := @join r2675Packed 2675 r2675Den 2368 16 16 1 16 r2675G148 r2675G149
private theorem r2675S2400N32 : Budget r2675Packed 2675 r2675Den 2400 32 29 := @join r2675Packed 2675 r2675Den 2400 16 16 21 8 r2675G150 r2675G151
private theorem r2675S2432N32 : Budget r2675Packed 2675 r2675Den 2432 32 31 := @join r2675Packed 2675 r2675Den 2432 16 16 16 15 r2675G152 r2675G153
private theorem r2675S2464N32 : Budget r2675Packed 2675 r2675Den 2464 32 15 := @join r2675Packed 2675 r2675Den 2464 16 16 6 9 r2675G154 r2675G155
private theorem r2675S2496N32 : Budget r2675Packed 2675 r2675Den 2496 32 12 := @join r2675Packed 2675 r2675Den 2496 16 16 5 7 r2675G156 r2675G157
private theorem r2675S2528N32 : Budget r2675Packed 2675 r2675Den 2528 32 35 := @join r2675Packed 2675 r2675Den 2528 16 16 9 26 r2675G158 r2675G159
private theorem r2675S2560N32 : Budget r2675Packed 2675 r2675Den 2560 32 53 := @join r2675Packed 2675 r2675Den 2560 16 16 20 33 r2675G160 r2675G161
private theorem r2675S2592N32 : Budget r2675Packed 2675 r2675Den 2592 32 124 := @join r2675Packed 2675 r2675Den 2592 16 16 46 78 r2675G162 r2675G163
private theorem r2675S2624N32 : Budget r2675Packed 2675 r2675Den 2624 32 261 := @join r2675Packed 2675 r2675Den 2624 16 16 61 200 r2675G164 r2675G165
private theorem r2675S2656N32 : Budget r2675Packed 2675 r2675Den 2656 32 425 := @join r2675Packed 2675 r2675Den 2656 16 16 198 227 r2675G166 r2675G167
private theorem r2675S2688N20 : Budget r2675Packed 2675 r2675Den 2688 20 3 := @join r2675Packed 2675 r2675Den 2688 16 4 3 0 r2675G168 r2675G169
private theorem r2675S2304N64 : Budget r2675Packed 2675 r2675Den 2304 64 4 := @join r2675Packed 2675 r2675Den 2304 32 32 2 2 r2675S2304N32 r2675S2336N32
private theorem r2675S2368N64 : Budget r2675Packed 2675 r2675Den 2368 64 46 := @join r2675Packed 2675 r2675Den 2368 32 32 17 29 r2675S2368N32 r2675S2400N32
private theorem r2675S2432N64 : Budget r2675Packed 2675 r2675Den 2432 64 46 := @join r2675Packed 2675 r2675Den 2432 32 32 31 15 r2675S2432N32 r2675S2464N32
private theorem r2675S2496N64 : Budget r2675Packed 2675 r2675Den 2496 64 47 := @join r2675Packed 2675 r2675Den 2496 32 32 12 35 r2675S2496N32 r2675S2528N32
private theorem r2675S2560N64 : Budget r2675Packed 2675 r2675Den 2560 64 177 := @join r2675Packed 2675 r2675Den 2560 32 32 53 124 r2675S2560N32 r2675S2592N32
private theorem r2675S2624N64 : Budget r2675Packed 2675 r2675Den 2624 64 686 := @join r2675Packed 2675 r2675Den 2624 32 32 261 425 r2675S2624N32 r2675S2656N32
private theorem r2675S2304N128 : Budget r2675Packed 2675 r2675Den 2304 128 50 := @join r2675Packed 2675 r2675Den 2304 64 64 4 46 r2675S2304N64 r2675S2368N64
private theorem r2675S2432N128 : Budget r2675Packed 2675 r2675Den 2432 128 93 := @join r2675Packed 2675 r2675Den 2432 64 64 46 47 r2675S2432N64 r2675S2496N64
private theorem r2675S2560N128 : Budget r2675Packed 2675 r2675Den 2560 128 863 := @join r2675Packed 2675 r2675Den 2560 64 64 177 686 r2675S2560N64 r2675S2624N64
private theorem r2675S2304N256 : Budget r2675Packed 2675 r2675Den 2304 256 143 := @join r2675Packed 2675 r2675Den 2304 128 128 50 93 r2675S2304N128 r2675S2432N128
private theorem r2675S2560N148 : Budget r2675Packed 2675 r2675Den 2560 148 866 := @join r2675Packed 2675 r2675Den 2560 128 20 863 3 r2675S2560N128 r2675S2688N20
private theorem r2675S2304N404 : Budget r2675Packed 2675 r2675Den 2304 404 1009 := @join r2675Packed 2675 r2675Den 2304 256 148 143 866 r2675S2304N256 r2675S2560N148
theorem r2675Part3 : Budget r2675Packed 2675 r2675Den 2304 404 1009 := r2675S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
