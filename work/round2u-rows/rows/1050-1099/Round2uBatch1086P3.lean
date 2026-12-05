import Round2uBatch1086Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1086G144 : Budget r1086Packed 1086 r1086Den 2304 16 1 := by decide +kernel
private theorem r1086G145 : Budget r1086Packed 1086 r1086Den 2320 16 1 := by decide +kernel
private theorem r1086G146 : Budget r1086Packed 1086 r1086Den 2336 16 1 := by decide +kernel
private theorem r1086G147 : Budget r1086Packed 1086 r1086Den 2352 16 1 := by decide +kernel
private theorem r1086G148 : Budget r1086Packed 1086 r1086Den 2368 16 1 := by decide +kernel
private theorem r1086G149 : Budget r1086Packed 1086 r1086Den 2384 16 1 := by decide +kernel
private theorem r1086G150 : Budget r1086Packed 1086 r1086Den 2400 16 1 := by decide +kernel
private theorem r1086G151 : Budget r1086Packed 1086 r1086Den 2416 16 1 := by decide +kernel
private theorem r1086G152 : Budget r1086Packed 1086 r1086Den 2432 16 1 := by decide +kernel
private theorem r1086G153 : Budget r1086Packed 1086 r1086Den 2448 16 1 := by decide +kernel
private theorem r1086G154 : Budget r1086Packed 1086 r1086Den 2464 16 1 := by decide +kernel
private theorem r1086G155 : Budget r1086Packed 1086 r1086Den 2480 16 1 := by decide +kernel
private theorem r1086G156 : Budget r1086Packed 1086 r1086Den 2496 16 1 := by decide +kernel
private theorem r1086G157 : Budget r1086Packed 1086 r1086Den 2512 16 1 := by decide +kernel
private theorem r1086G158 : Budget r1086Packed 1086 r1086Den 2528 16 1 := by decide +kernel
private theorem r1086G159 : Budget r1086Packed 1086 r1086Den 2544 16 1 := by decide +kernel
private theorem r1086G160 : Budget r1086Packed 1086 r1086Den 2560 16 1 := by decide +kernel
private theorem r1086G161 : Budget r1086Packed 1086 r1086Den 2576 16 1 := by decide +kernel
private theorem r1086G162 : Budget r1086Packed 1086 r1086Den 2592 16 1 := by decide +kernel
private theorem r1086G163 : Budget r1086Packed 1086 r1086Den 2608 16 1 := by decide +kernel
private theorem r1086G164 : Budget r1086Packed 1086 r1086Den 2624 16 1 := by decide +kernel
private theorem r1086G165 : Budget r1086Packed 1086 r1086Den 2640 16 1 := by decide +kernel
private theorem r1086G166 : Budget r1086Packed 1086 r1086Den 2656 16 1 := by decide +kernel
private theorem r1086G167 : Budget r1086Packed 1086 r1086Den 2672 16 1 := by decide +kernel
private theorem r1086G168 : Budget r1086Packed 1086 r1086Den 2688 16 1 := by decide +kernel
private theorem r1086G169 : Budget r1086Packed 1086 r1086Den 2704 4 0 := by decide +kernel
private theorem r1086S2304N32 : Budget r1086Packed 1086 r1086Den 2304 32 2 := @join r1086Packed 1086 r1086Den 2304 16 16 1 1 r1086G144 r1086G145
private theorem r1086S2336N32 : Budget r1086Packed 1086 r1086Den 2336 32 2 := @join r1086Packed 1086 r1086Den 2336 16 16 1 1 r1086G146 r1086G147
private theorem r1086S2368N32 : Budget r1086Packed 1086 r1086Den 2368 32 2 := @join r1086Packed 1086 r1086Den 2368 16 16 1 1 r1086G148 r1086G149
private theorem r1086S2400N32 : Budget r1086Packed 1086 r1086Den 2400 32 2 := @join r1086Packed 1086 r1086Den 2400 16 16 1 1 r1086G150 r1086G151
private theorem r1086S2432N32 : Budget r1086Packed 1086 r1086Den 2432 32 2 := @join r1086Packed 1086 r1086Den 2432 16 16 1 1 r1086G152 r1086G153
private theorem r1086S2464N32 : Budget r1086Packed 1086 r1086Den 2464 32 2 := @join r1086Packed 1086 r1086Den 2464 16 16 1 1 r1086G154 r1086G155
private theorem r1086S2496N32 : Budget r1086Packed 1086 r1086Den 2496 32 2 := @join r1086Packed 1086 r1086Den 2496 16 16 1 1 r1086G156 r1086G157
private theorem r1086S2528N32 : Budget r1086Packed 1086 r1086Den 2528 32 2 := @join r1086Packed 1086 r1086Den 2528 16 16 1 1 r1086G158 r1086G159
private theorem r1086S2560N32 : Budget r1086Packed 1086 r1086Den 2560 32 2 := @join r1086Packed 1086 r1086Den 2560 16 16 1 1 r1086G160 r1086G161
private theorem r1086S2592N32 : Budget r1086Packed 1086 r1086Den 2592 32 2 := @join r1086Packed 1086 r1086Den 2592 16 16 1 1 r1086G162 r1086G163
private theorem r1086S2624N32 : Budget r1086Packed 1086 r1086Den 2624 32 2 := @join r1086Packed 1086 r1086Den 2624 16 16 1 1 r1086G164 r1086G165
private theorem r1086S2656N32 : Budget r1086Packed 1086 r1086Den 2656 32 2 := @join r1086Packed 1086 r1086Den 2656 16 16 1 1 r1086G166 r1086G167
private theorem r1086S2688N20 : Budget r1086Packed 1086 r1086Den 2688 20 1 := @join r1086Packed 1086 r1086Den 2688 16 4 1 0 r1086G168 r1086G169
private theorem r1086S2304N64 : Budget r1086Packed 1086 r1086Den 2304 64 4 := @join r1086Packed 1086 r1086Den 2304 32 32 2 2 r1086S2304N32 r1086S2336N32
private theorem r1086S2368N64 : Budget r1086Packed 1086 r1086Den 2368 64 4 := @join r1086Packed 1086 r1086Den 2368 32 32 2 2 r1086S2368N32 r1086S2400N32
private theorem r1086S2432N64 : Budget r1086Packed 1086 r1086Den 2432 64 4 := @join r1086Packed 1086 r1086Den 2432 32 32 2 2 r1086S2432N32 r1086S2464N32
private theorem r1086S2496N64 : Budget r1086Packed 1086 r1086Den 2496 64 4 := @join r1086Packed 1086 r1086Den 2496 32 32 2 2 r1086S2496N32 r1086S2528N32
private theorem r1086S2560N64 : Budget r1086Packed 1086 r1086Den 2560 64 4 := @join r1086Packed 1086 r1086Den 2560 32 32 2 2 r1086S2560N32 r1086S2592N32
private theorem r1086S2624N64 : Budget r1086Packed 1086 r1086Den 2624 64 4 := @join r1086Packed 1086 r1086Den 2624 32 32 2 2 r1086S2624N32 r1086S2656N32
private theorem r1086S2304N128 : Budget r1086Packed 1086 r1086Den 2304 128 8 := @join r1086Packed 1086 r1086Den 2304 64 64 4 4 r1086S2304N64 r1086S2368N64
private theorem r1086S2432N128 : Budget r1086Packed 1086 r1086Den 2432 128 8 := @join r1086Packed 1086 r1086Den 2432 64 64 4 4 r1086S2432N64 r1086S2496N64
private theorem r1086S2560N128 : Budget r1086Packed 1086 r1086Den 2560 128 8 := @join r1086Packed 1086 r1086Den 2560 64 64 4 4 r1086S2560N64 r1086S2624N64
private theorem r1086S2304N256 : Budget r1086Packed 1086 r1086Den 2304 256 16 := @join r1086Packed 1086 r1086Den 2304 128 128 8 8 r1086S2304N128 r1086S2432N128
private theorem r1086S2560N148 : Budget r1086Packed 1086 r1086Den 2560 148 9 := @join r1086Packed 1086 r1086Den 2560 128 20 8 1 r1086S2560N128 r1086S2688N20
private theorem r1086S2304N404 : Budget r1086Packed 1086 r1086Den 2304 404 25 := @join r1086Packed 1086 r1086Den 2304 256 148 16 9 r1086S2304N256 r1086S2560N148
theorem r1086Part3 : Budget r1086Packed 1086 r1086Den 2304 404 25 := r1086S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
