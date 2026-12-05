import Round2uBatch2581Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2581G144 : Budget r2581Packed 2581 r2581Den 2304 16 1 := by decide +kernel
private theorem r2581G145 : Budget r2581Packed 2581 r2581Den 2320 16 1 := by decide +kernel
private theorem r2581G146 : Budget r2581Packed 2581 r2581Den 2336 16 1 := by decide +kernel
private theorem r2581G147 : Budget r2581Packed 2581 r2581Den 2352 16 1 := by decide +kernel
private theorem r2581G148 : Budget r2581Packed 2581 r2581Den 2368 16 2 := by decide +kernel
private theorem r2581G149 : Budget r2581Packed 2581 r2581Den 2384 16 79 := by decide +kernel
private theorem r2581G150 : Budget r2581Packed 2581 r2581Den 2400 16 88 := by decide +kernel
private theorem r2581G151 : Budget r2581Packed 2581 r2581Den 2416 16 48 := by decide +kernel
private theorem r2581G152 : Budget r2581Packed 2581 r2581Den 2432 16 25 := by decide +kernel
private theorem r2581G153 : Budget r2581Packed 2581 r2581Den 2448 16 52 := by decide +kernel
private theorem r2581G154 : Budget r2581Packed 2581 r2581Den 2464 16 39 := by decide +kernel
private theorem r2581G155 : Budget r2581Packed 2581 r2581Den 2480 16 35 := by decide +kernel
private theorem r2581G156 : Budget r2581Packed 2581 r2581Den 2496 16 53 := by decide +kernel
private theorem r2581G157 : Budget r2581Packed 2581 r2581Den 2512 16 34 := by decide +kernel
private theorem r2581G158 : Budget r2581Packed 2581 r2581Den 2528 16 28 := by decide +kernel
private theorem r2581G159 : Budget r2581Packed 2581 r2581Den 2544 16 99 := by decide +kernel
private theorem r2581G160 : Budget r2581Packed 2581 r2581Den 2560 16 131 := by decide +kernel
private theorem r2581G161 : Budget r2581Packed 2581 r2581Den 2576 16 47 := by decide +kernel
private theorem r2581G162 : Budget r2581Packed 2581 r2581Den 2592 16 112 := by decide +kernel
private theorem r2581G163 : Budget r2581Packed 2581 r2581Den 2608 16 104 := by decide +kernel
private theorem r2581G164 : Budget r2581Packed 2581 r2581Den 2624 16 121 := by decide +kernel
private theorem r2581G165 : Budget r2581Packed 2581 r2581Den 2640 16 264 := by decide +kernel
private theorem r2581G166 : Budget r2581Packed 2581 r2581Den 2656 16 232 := by decide +kernel
private theorem r2581G167 : Budget r2581Packed 2581 r2581Den 2672 16 296 := by decide +kernel
private theorem r2581G168 : Budget r2581Packed 2581 r2581Den 2688 16 6 := by decide +kernel
private theorem r2581G169 : Budget r2581Packed 2581 r2581Den 2704 4 0 := by decide +kernel
private theorem r2581S2304N32 : Budget r2581Packed 2581 r2581Den 2304 32 2 := @join r2581Packed 2581 r2581Den 2304 16 16 1 1 r2581G144 r2581G145
private theorem r2581S2336N32 : Budget r2581Packed 2581 r2581Den 2336 32 2 := @join r2581Packed 2581 r2581Den 2336 16 16 1 1 r2581G146 r2581G147
private theorem r2581S2368N32 : Budget r2581Packed 2581 r2581Den 2368 32 81 := @join r2581Packed 2581 r2581Den 2368 16 16 2 79 r2581G148 r2581G149
private theorem r2581S2400N32 : Budget r2581Packed 2581 r2581Den 2400 32 136 := @join r2581Packed 2581 r2581Den 2400 16 16 88 48 r2581G150 r2581G151
private theorem r2581S2432N32 : Budget r2581Packed 2581 r2581Den 2432 32 77 := @join r2581Packed 2581 r2581Den 2432 16 16 25 52 r2581G152 r2581G153
private theorem r2581S2464N32 : Budget r2581Packed 2581 r2581Den 2464 32 74 := @join r2581Packed 2581 r2581Den 2464 16 16 39 35 r2581G154 r2581G155
private theorem r2581S2496N32 : Budget r2581Packed 2581 r2581Den 2496 32 87 := @join r2581Packed 2581 r2581Den 2496 16 16 53 34 r2581G156 r2581G157
private theorem r2581S2528N32 : Budget r2581Packed 2581 r2581Den 2528 32 127 := @join r2581Packed 2581 r2581Den 2528 16 16 28 99 r2581G158 r2581G159
private theorem r2581S2560N32 : Budget r2581Packed 2581 r2581Den 2560 32 178 := @join r2581Packed 2581 r2581Den 2560 16 16 131 47 r2581G160 r2581G161
private theorem r2581S2592N32 : Budget r2581Packed 2581 r2581Den 2592 32 216 := @join r2581Packed 2581 r2581Den 2592 16 16 112 104 r2581G162 r2581G163
private theorem r2581S2624N32 : Budget r2581Packed 2581 r2581Den 2624 32 385 := @join r2581Packed 2581 r2581Den 2624 16 16 121 264 r2581G164 r2581G165
private theorem r2581S2656N32 : Budget r2581Packed 2581 r2581Den 2656 32 528 := @join r2581Packed 2581 r2581Den 2656 16 16 232 296 r2581G166 r2581G167
private theorem r2581S2688N20 : Budget r2581Packed 2581 r2581Den 2688 20 6 := @join r2581Packed 2581 r2581Den 2688 16 4 6 0 r2581G168 r2581G169
private theorem r2581S2304N64 : Budget r2581Packed 2581 r2581Den 2304 64 4 := @join r2581Packed 2581 r2581Den 2304 32 32 2 2 r2581S2304N32 r2581S2336N32
private theorem r2581S2368N64 : Budget r2581Packed 2581 r2581Den 2368 64 217 := @join r2581Packed 2581 r2581Den 2368 32 32 81 136 r2581S2368N32 r2581S2400N32
private theorem r2581S2432N64 : Budget r2581Packed 2581 r2581Den 2432 64 151 := @join r2581Packed 2581 r2581Den 2432 32 32 77 74 r2581S2432N32 r2581S2464N32
private theorem r2581S2496N64 : Budget r2581Packed 2581 r2581Den 2496 64 214 := @join r2581Packed 2581 r2581Den 2496 32 32 87 127 r2581S2496N32 r2581S2528N32
private theorem r2581S2560N64 : Budget r2581Packed 2581 r2581Den 2560 64 394 := @join r2581Packed 2581 r2581Den 2560 32 32 178 216 r2581S2560N32 r2581S2592N32
private theorem r2581S2624N64 : Budget r2581Packed 2581 r2581Den 2624 64 913 := @join r2581Packed 2581 r2581Den 2624 32 32 385 528 r2581S2624N32 r2581S2656N32
private theorem r2581S2304N128 : Budget r2581Packed 2581 r2581Den 2304 128 221 := @join r2581Packed 2581 r2581Den 2304 64 64 4 217 r2581S2304N64 r2581S2368N64
private theorem r2581S2432N128 : Budget r2581Packed 2581 r2581Den 2432 128 365 := @join r2581Packed 2581 r2581Den 2432 64 64 151 214 r2581S2432N64 r2581S2496N64
private theorem r2581S2560N128 : Budget r2581Packed 2581 r2581Den 2560 128 1307 := @join r2581Packed 2581 r2581Den 2560 64 64 394 913 r2581S2560N64 r2581S2624N64
private theorem r2581S2304N256 : Budget r2581Packed 2581 r2581Den 2304 256 586 := @join r2581Packed 2581 r2581Den 2304 128 128 221 365 r2581S2304N128 r2581S2432N128
private theorem r2581S2560N148 : Budget r2581Packed 2581 r2581Den 2560 148 1313 := @join r2581Packed 2581 r2581Den 2560 128 20 1307 6 r2581S2560N128 r2581S2688N20
private theorem r2581S2304N404 : Budget r2581Packed 2581 r2581Den 2304 404 1899 := @join r2581Packed 2581 r2581Den 2304 256 148 586 1313 r2581S2304N256 r2581S2560N148
theorem r2581Part3 : Budget r2581Packed 2581 r2581Den 2304 404 1899 := r2581S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
