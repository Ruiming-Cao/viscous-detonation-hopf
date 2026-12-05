import Round2uBatch2242Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2242G144 : Budget r2242Packed 2242 r2242Den 2304 16 11 := by decide +kernel
private theorem r2242G145 : Budget r2242Packed 2242 r2242Den 2320 16 5 := by decide +kernel
private theorem r2242G146 : Budget r2242Packed 2242 r2242Den 2336 16 4 := by decide +kernel
private theorem r2242G147 : Budget r2242Packed 2242 r2242Den 2352 16 3 := by decide +kernel
private theorem r2242G148 : Budget r2242Packed 2242 r2242Den 2368 16 1 := by decide +kernel
private theorem r2242G149 : Budget r2242Packed 2242 r2242Den 2384 16 1 := by decide +kernel
private theorem r2242G150 : Budget r2242Packed 2242 r2242Den 2400 16 1 := by decide +kernel
private theorem r2242G151 : Budget r2242Packed 2242 r2242Den 2416 16 1 := by decide +kernel
private theorem r2242G152 : Budget r2242Packed 2242 r2242Den 2432 16 1 := by decide +kernel
private theorem r2242G153 : Budget r2242Packed 2242 r2242Den 2448 16 1 := by decide +kernel
private theorem r2242G154 : Budget r2242Packed 2242 r2242Den 2464 16 1 := by decide +kernel
private theorem r2242G155 : Budget r2242Packed 2242 r2242Den 2480 16 1 := by decide +kernel
private theorem r2242G156 : Budget r2242Packed 2242 r2242Den 2496 16 1 := by decide +kernel
private theorem r2242G157 : Budget r2242Packed 2242 r2242Den 2512 16 1 := by decide +kernel
private theorem r2242G158 : Budget r2242Packed 2242 r2242Den 2528 16 1 := by decide +kernel
private theorem r2242G159 : Budget r2242Packed 2242 r2242Den 2544 16 2 := by decide +kernel
private theorem r2242G160 : Budget r2242Packed 2242 r2242Den 2560 16 2 := by decide +kernel
private theorem r2242G161 : Budget r2242Packed 2242 r2242Den 2576 16 2 := by decide +kernel
private theorem r2242G162 : Budget r2242Packed 2242 r2242Den 2592 16 3 := by decide +kernel
private theorem r2242G163 : Budget r2242Packed 2242 r2242Den 2608 16 4 := by decide +kernel
private theorem r2242G164 : Budget r2242Packed 2242 r2242Den 2624 16 3 := by decide +kernel
private theorem r2242G165 : Budget r2242Packed 2242 r2242Den 2640 16 4 := by decide +kernel
private theorem r2242G166 : Budget r2242Packed 2242 r2242Den 2656 16 7 := by decide +kernel
private theorem r2242G167 : Budget r2242Packed 2242 r2242Den 2672 16 6 := by decide +kernel
private theorem r2242G168 : Budget r2242Packed 2242 r2242Den 2688 16 1 := by decide +kernel
private theorem r2242G169 : Budget r2242Packed 2242 r2242Den 2704 4 0 := by decide +kernel
private theorem r2242S2304N32 : Budget r2242Packed 2242 r2242Den 2304 32 16 := @join r2242Packed 2242 r2242Den 2304 16 16 11 5 r2242G144 r2242G145
private theorem r2242S2336N32 : Budget r2242Packed 2242 r2242Den 2336 32 7 := @join r2242Packed 2242 r2242Den 2336 16 16 4 3 r2242G146 r2242G147
private theorem r2242S2368N32 : Budget r2242Packed 2242 r2242Den 2368 32 2 := @join r2242Packed 2242 r2242Den 2368 16 16 1 1 r2242G148 r2242G149
private theorem r2242S2400N32 : Budget r2242Packed 2242 r2242Den 2400 32 2 := @join r2242Packed 2242 r2242Den 2400 16 16 1 1 r2242G150 r2242G151
private theorem r2242S2432N32 : Budget r2242Packed 2242 r2242Den 2432 32 2 := @join r2242Packed 2242 r2242Den 2432 16 16 1 1 r2242G152 r2242G153
private theorem r2242S2464N32 : Budget r2242Packed 2242 r2242Den 2464 32 2 := @join r2242Packed 2242 r2242Den 2464 16 16 1 1 r2242G154 r2242G155
private theorem r2242S2496N32 : Budget r2242Packed 2242 r2242Den 2496 32 2 := @join r2242Packed 2242 r2242Den 2496 16 16 1 1 r2242G156 r2242G157
private theorem r2242S2528N32 : Budget r2242Packed 2242 r2242Den 2528 32 3 := @join r2242Packed 2242 r2242Den 2528 16 16 1 2 r2242G158 r2242G159
private theorem r2242S2560N32 : Budget r2242Packed 2242 r2242Den 2560 32 4 := @join r2242Packed 2242 r2242Den 2560 16 16 2 2 r2242G160 r2242G161
private theorem r2242S2592N32 : Budget r2242Packed 2242 r2242Den 2592 32 7 := @join r2242Packed 2242 r2242Den 2592 16 16 3 4 r2242G162 r2242G163
private theorem r2242S2624N32 : Budget r2242Packed 2242 r2242Den 2624 32 7 := @join r2242Packed 2242 r2242Den 2624 16 16 3 4 r2242G164 r2242G165
private theorem r2242S2656N32 : Budget r2242Packed 2242 r2242Den 2656 32 13 := @join r2242Packed 2242 r2242Den 2656 16 16 7 6 r2242G166 r2242G167
private theorem r2242S2688N20 : Budget r2242Packed 2242 r2242Den 2688 20 1 := @join r2242Packed 2242 r2242Den 2688 16 4 1 0 r2242G168 r2242G169
private theorem r2242S2304N64 : Budget r2242Packed 2242 r2242Den 2304 64 23 := @join r2242Packed 2242 r2242Den 2304 32 32 16 7 r2242S2304N32 r2242S2336N32
private theorem r2242S2368N64 : Budget r2242Packed 2242 r2242Den 2368 64 4 := @join r2242Packed 2242 r2242Den 2368 32 32 2 2 r2242S2368N32 r2242S2400N32
private theorem r2242S2432N64 : Budget r2242Packed 2242 r2242Den 2432 64 4 := @join r2242Packed 2242 r2242Den 2432 32 32 2 2 r2242S2432N32 r2242S2464N32
private theorem r2242S2496N64 : Budget r2242Packed 2242 r2242Den 2496 64 5 := @join r2242Packed 2242 r2242Den 2496 32 32 2 3 r2242S2496N32 r2242S2528N32
private theorem r2242S2560N64 : Budget r2242Packed 2242 r2242Den 2560 64 11 := @join r2242Packed 2242 r2242Den 2560 32 32 4 7 r2242S2560N32 r2242S2592N32
private theorem r2242S2624N64 : Budget r2242Packed 2242 r2242Den 2624 64 20 := @join r2242Packed 2242 r2242Den 2624 32 32 7 13 r2242S2624N32 r2242S2656N32
private theorem r2242S2304N128 : Budget r2242Packed 2242 r2242Den 2304 128 27 := @join r2242Packed 2242 r2242Den 2304 64 64 23 4 r2242S2304N64 r2242S2368N64
private theorem r2242S2432N128 : Budget r2242Packed 2242 r2242Den 2432 128 9 := @join r2242Packed 2242 r2242Den 2432 64 64 4 5 r2242S2432N64 r2242S2496N64
private theorem r2242S2560N128 : Budget r2242Packed 2242 r2242Den 2560 128 31 := @join r2242Packed 2242 r2242Den 2560 64 64 11 20 r2242S2560N64 r2242S2624N64
private theorem r2242S2304N256 : Budget r2242Packed 2242 r2242Den 2304 256 36 := @join r2242Packed 2242 r2242Den 2304 128 128 27 9 r2242S2304N128 r2242S2432N128
private theorem r2242S2560N148 : Budget r2242Packed 2242 r2242Den 2560 148 32 := @join r2242Packed 2242 r2242Den 2560 128 20 31 1 r2242S2560N128 r2242S2688N20
private theorem r2242S2304N404 : Budget r2242Packed 2242 r2242Den 2304 404 68 := @join r2242Packed 2242 r2242Den 2304 256 148 36 32 r2242S2304N256 r2242S2560N148
theorem r2242Part3 : Budget r2242Packed 2242 r2242Den 2304 404 68 := r2242S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
