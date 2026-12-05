import Round2uBatch2086Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2086G144 : Budget r2086Packed 2086 r2086Den 2304 16 1 := by decide +kernel
private theorem r2086G145 : Budget r2086Packed 2086 r2086Den 2320 16 1 := by decide +kernel
private theorem r2086G146 : Budget r2086Packed 2086 r2086Den 2336 16 1 := by decide +kernel
private theorem r2086G147 : Budget r2086Packed 2086 r2086Den 2352 16 1 := by decide +kernel
private theorem r2086G148 : Budget r2086Packed 2086 r2086Den 2368 16 1 := by decide +kernel
private theorem r2086G149 : Budget r2086Packed 2086 r2086Den 2384 16 1 := by decide +kernel
private theorem r2086G150 : Budget r2086Packed 2086 r2086Den 2400 16 1 := by decide +kernel
private theorem r2086G151 : Budget r2086Packed 2086 r2086Den 2416 16 1 := by decide +kernel
private theorem r2086G152 : Budget r2086Packed 2086 r2086Den 2432 16 1 := by decide +kernel
private theorem r2086G153 : Budget r2086Packed 2086 r2086Den 2448 16 1 := by decide +kernel
private theorem r2086G154 : Budget r2086Packed 2086 r2086Den 2464 16 1 := by decide +kernel
private theorem r2086G155 : Budget r2086Packed 2086 r2086Den 2480 16 1 := by decide +kernel
private theorem r2086G156 : Budget r2086Packed 2086 r2086Den 2496 16 1 := by decide +kernel
private theorem r2086G157 : Budget r2086Packed 2086 r2086Den 2512 16 1 := by decide +kernel
private theorem r2086G158 : Budget r2086Packed 2086 r2086Den 2528 16 1 := by decide +kernel
private theorem r2086G159 : Budget r2086Packed 2086 r2086Den 2544 16 1 := by decide +kernel
private theorem r2086G160 : Budget r2086Packed 2086 r2086Den 2560 16 1 := by decide +kernel
private theorem r2086G161 : Budget r2086Packed 2086 r2086Den 2576 16 1 := by decide +kernel
private theorem r2086G162 : Budget r2086Packed 2086 r2086Den 2592 16 1 := by decide +kernel
private theorem r2086G163 : Budget r2086Packed 2086 r2086Den 2608 16 1 := by decide +kernel
private theorem r2086G164 : Budget r2086Packed 2086 r2086Den 2624 16 1 := by decide +kernel
private theorem r2086G165 : Budget r2086Packed 2086 r2086Den 2640 16 1 := by decide +kernel
private theorem r2086G166 : Budget r2086Packed 2086 r2086Den 2656 16 1 := by decide +kernel
private theorem r2086G167 : Budget r2086Packed 2086 r2086Den 2672 16 1 := by decide +kernel
private theorem r2086G168 : Budget r2086Packed 2086 r2086Den 2688 16 1 := by decide +kernel
private theorem r2086G169 : Budget r2086Packed 2086 r2086Den 2704 4 0 := by decide +kernel
private theorem r2086S2304N32 : Budget r2086Packed 2086 r2086Den 2304 32 2 := @join r2086Packed 2086 r2086Den 2304 16 16 1 1 r2086G144 r2086G145
private theorem r2086S2336N32 : Budget r2086Packed 2086 r2086Den 2336 32 2 := @join r2086Packed 2086 r2086Den 2336 16 16 1 1 r2086G146 r2086G147
private theorem r2086S2368N32 : Budget r2086Packed 2086 r2086Den 2368 32 2 := @join r2086Packed 2086 r2086Den 2368 16 16 1 1 r2086G148 r2086G149
private theorem r2086S2400N32 : Budget r2086Packed 2086 r2086Den 2400 32 2 := @join r2086Packed 2086 r2086Den 2400 16 16 1 1 r2086G150 r2086G151
private theorem r2086S2432N32 : Budget r2086Packed 2086 r2086Den 2432 32 2 := @join r2086Packed 2086 r2086Den 2432 16 16 1 1 r2086G152 r2086G153
private theorem r2086S2464N32 : Budget r2086Packed 2086 r2086Den 2464 32 2 := @join r2086Packed 2086 r2086Den 2464 16 16 1 1 r2086G154 r2086G155
private theorem r2086S2496N32 : Budget r2086Packed 2086 r2086Den 2496 32 2 := @join r2086Packed 2086 r2086Den 2496 16 16 1 1 r2086G156 r2086G157
private theorem r2086S2528N32 : Budget r2086Packed 2086 r2086Den 2528 32 2 := @join r2086Packed 2086 r2086Den 2528 16 16 1 1 r2086G158 r2086G159
private theorem r2086S2560N32 : Budget r2086Packed 2086 r2086Den 2560 32 2 := @join r2086Packed 2086 r2086Den 2560 16 16 1 1 r2086G160 r2086G161
private theorem r2086S2592N32 : Budget r2086Packed 2086 r2086Den 2592 32 2 := @join r2086Packed 2086 r2086Den 2592 16 16 1 1 r2086G162 r2086G163
private theorem r2086S2624N32 : Budget r2086Packed 2086 r2086Den 2624 32 2 := @join r2086Packed 2086 r2086Den 2624 16 16 1 1 r2086G164 r2086G165
private theorem r2086S2656N32 : Budget r2086Packed 2086 r2086Den 2656 32 2 := @join r2086Packed 2086 r2086Den 2656 16 16 1 1 r2086G166 r2086G167
private theorem r2086S2688N20 : Budget r2086Packed 2086 r2086Den 2688 20 1 := @join r2086Packed 2086 r2086Den 2688 16 4 1 0 r2086G168 r2086G169
private theorem r2086S2304N64 : Budget r2086Packed 2086 r2086Den 2304 64 4 := @join r2086Packed 2086 r2086Den 2304 32 32 2 2 r2086S2304N32 r2086S2336N32
private theorem r2086S2368N64 : Budget r2086Packed 2086 r2086Den 2368 64 4 := @join r2086Packed 2086 r2086Den 2368 32 32 2 2 r2086S2368N32 r2086S2400N32
private theorem r2086S2432N64 : Budget r2086Packed 2086 r2086Den 2432 64 4 := @join r2086Packed 2086 r2086Den 2432 32 32 2 2 r2086S2432N32 r2086S2464N32
private theorem r2086S2496N64 : Budget r2086Packed 2086 r2086Den 2496 64 4 := @join r2086Packed 2086 r2086Den 2496 32 32 2 2 r2086S2496N32 r2086S2528N32
private theorem r2086S2560N64 : Budget r2086Packed 2086 r2086Den 2560 64 4 := @join r2086Packed 2086 r2086Den 2560 32 32 2 2 r2086S2560N32 r2086S2592N32
private theorem r2086S2624N64 : Budget r2086Packed 2086 r2086Den 2624 64 4 := @join r2086Packed 2086 r2086Den 2624 32 32 2 2 r2086S2624N32 r2086S2656N32
private theorem r2086S2304N128 : Budget r2086Packed 2086 r2086Den 2304 128 8 := @join r2086Packed 2086 r2086Den 2304 64 64 4 4 r2086S2304N64 r2086S2368N64
private theorem r2086S2432N128 : Budget r2086Packed 2086 r2086Den 2432 128 8 := @join r2086Packed 2086 r2086Den 2432 64 64 4 4 r2086S2432N64 r2086S2496N64
private theorem r2086S2560N128 : Budget r2086Packed 2086 r2086Den 2560 128 8 := @join r2086Packed 2086 r2086Den 2560 64 64 4 4 r2086S2560N64 r2086S2624N64
private theorem r2086S2304N256 : Budget r2086Packed 2086 r2086Den 2304 256 16 := @join r2086Packed 2086 r2086Den 2304 128 128 8 8 r2086S2304N128 r2086S2432N128
private theorem r2086S2560N148 : Budget r2086Packed 2086 r2086Den 2560 148 9 := @join r2086Packed 2086 r2086Den 2560 128 20 8 1 r2086S2560N128 r2086S2688N20
private theorem r2086S2304N404 : Budget r2086Packed 2086 r2086Den 2304 404 25 := @join r2086Packed 2086 r2086Den 2304 256 148 16 9 r2086S2304N256 r2086S2560N148
theorem r2086Part3 : Budget r2086Packed 2086 r2086Den 2304 404 25 := r2086S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
