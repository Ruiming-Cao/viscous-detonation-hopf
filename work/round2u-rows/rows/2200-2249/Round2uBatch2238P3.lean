import Round2uBatch2238Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2238G144 : Budget r2238Packed 2238 r2238Den 2304 16 8 := by decide +kernel
private theorem r2238G145 : Budget r2238Packed 2238 r2238Den 2320 16 7 := by decide +kernel
private theorem r2238G146 : Budget r2238Packed 2238 r2238Den 2336 16 3 := by decide +kernel
private theorem r2238G147 : Budget r2238Packed 2238 r2238Den 2352 16 3 := by decide +kernel
private theorem r2238G148 : Budget r2238Packed 2238 r2238Den 2368 16 2 := by decide +kernel
private theorem r2238G149 : Budget r2238Packed 2238 r2238Den 2384 16 1 := by decide +kernel
private theorem r2238G150 : Budget r2238Packed 2238 r2238Den 2400 16 1 := by decide +kernel
private theorem r2238G151 : Budget r2238Packed 2238 r2238Den 2416 16 1 := by decide +kernel
private theorem r2238G152 : Budget r2238Packed 2238 r2238Den 2432 16 1 := by decide +kernel
private theorem r2238G153 : Budget r2238Packed 2238 r2238Den 2448 16 1 := by decide +kernel
private theorem r2238G154 : Budget r2238Packed 2238 r2238Den 2464 16 1 := by decide +kernel
private theorem r2238G155 : Budget r2238Packed 2238 r2238Den 2480 16 1 := by decide +kernel
private theorem r2238G156 : Budget r2238Packed 2238 r2238Den 2496 16 1 := by decide +kernel
private theorem r2238G157 : Budget r2238Packed 2238 r2238Den 2512 16 1 := by decide +kernel
private theorem r2238G158 : Budget r2238Packed 2238 r2238Den 2528 16 1 := by decide +kernel
private theorem r2238G159 : Budget r2238Packed 2238 r2238Den 2544 16 1 := by decide +kernel
private theorem r2238G160 : Budget r2238Packed 2238 r2238Den 2560 16 2 := by decide +kernel
private theorem r2238G161 : Budget r2238Packed 2238 r2238Den 2576 16 2 := by decide +kernel
private theorem r2238G162 : Budget r2238Packed 2238 r2238Den 2592 16 2 := by decide +kernel
private theorem r2238G163 : Budget r2238Packed 2238 r2238Den 2608 16 4 := by decide +kernel
private theorem r2238G164 : Budget r2238Packed 2238 r2238Den 2624 16 3 := by decide +kernel
private theorem r2238G165 : Budget r2238Packed 2238 r2238Den 2640 16 5 := by decide +kernel
private theorem r2238G166 : Budget r2238Packed 2238 r2238Den 2656 16 7 := by decide +kernel
private theorem r2238G167 : Budget r2238Packed 2238 r2238Den 2672 16 5 := by decide +kernel
private theorem r2238G168 : Budget r2238Packed 2238 r2238Den 2688 16 1 := by decide +kernel
private theorem r2238G169 : Budget r2238Packed 2238 r2238Den 2704 4 0 := by decide +kernel
private theorem r2238S2304N32 : Budget r2238Packed 2238 r2238Den 2304 32 15 := @join r2238Packed 2238 r2238Den 2304 16 16 8 7 r2238G144 r2238G145
private theorem r2238S2336N32 : Budget r2238Packed 2238 r2238Den 2336 32 6 := @join r2238Packed 2238 r2238Den 2336 16 16 3 3 r2238G146 r2238G147
private theorem r2238S2368N32 : Budget r2238Packed 2238 r2238Den 2368 32 3 := @join r2238Packed 2238 r2238Den 2368 16 16 2 1 r2238G148 r2238G149
private theorem r2238S2400N32 : Budget r2238Packed 2238 r2238Den 2400 32 2 := @join r2238Packed 2238 r2238Den 2400 16 16 1 1 r2238G150 r2238G151
private theorem r2238S2432N32 : Budget r2238Packed 2238 r2238Den 2432 32 2 := @join r2238Packed 2238 r2238Den 2432 16 16 1 1 r2238G152 r2238G153
private theorem r2238S2464N32 : Budget r2238Packed 2238 r2238Den 2464 32 2 := @join r2238Packed 2238 r2238Den 2464 16 16 1 1 r2238G154 r2238G155
private theorem r2238S2496N32 : Budget r2238Packed 2238 r2238Den 2496 32 2 := @join r2238Packed 2238 r2238Den 2496 16 16 1 1 r2238G156 r2238G157
private theorem r2238S2528N32 : Budget r2238Packed 2238 r2238Den 2528 32 2 := @join r2238Packed 2238 r2238Den 2528 16 16 1 1 r2238G158 r2238G159
private theorem r2238S2560N32 : Budget r2238Packed 2238 r2238Den 2560 32 4 := @join r2238Packed 2238 r2238Den 2560 16 16 2 2 r2238G160 r2238G161
private theorem r2238S2592N32 : Budget r2238Packed 2238 r2238Den 2592 32 6 := @join r2238Packed 2238 r2238Den 2592 16 16 2 4 r2238G162 r2238G163
private theorem r2238S2624N32 : Budget r2238Packed 2238 r2238Den 2624 32 8 := @join r2238Packed 2238 r2238Den 2624 16 16 3 5 r2238G164 r2238G165
private theorem r2238S2656N32 : Budget r2238Packed 2238 r2238Den 2656 32 12 := @join r2238Packed 2238 r2238Den 2656 16 16 7 5 r2238G166 r2238G167
private theorem r2238S2688N20 : Budget r2238Packed 2238 r2238Den 2688 20 1 := @join r2238Packed 2238 r2238Den 2688 16 4 1 0 r2238G168 r2238G169
private theorem r2238S2304N64 : Budget r2238Packed 2238 r2238Den 2304 64 21 := @join r2238Packed 2238 r2238Den 2304 32 32 15 6 r2238S2304N32 r2238S2336N32
private theorem r2238S2368N64 : Budget r2238Packed 2238 r2238Den 2368 64 5 := @join r2238Packed 2238 r2238Den 2368 32 32 3 2 r2238S2368N32 r2238S2400N32
private theorem r2238S2432N64 : Budget r2238Packed 2238 r2238Den 2432 64 4 := @join r2238Packed 2238 r2238Den 2432 32 32 2 2 r2238S2432N32 r2238S2464N32
private theorem r2238S2496N64 : Budget r2238Packed 2238 r2238Den 2496 64 4 := @join r2238Packed 2238 r2238Den 2496 32 32 2 2 r2238S2496N32 r2238S2528N32
private theorem r2238S2560N64 : Budget r2238Packed 2238 r2238Den 2560 64 10 := @join r2238Packed 2238 r2238Den 2560 32 32 4 6 r2238S2560N32 r2238S2592N32
private theorem r2238S2624N64 : Budget r2238Packed 2238 r2238Den 2624 64 20 := @join r2238Packed 2238 r2238Den 2624 32 32 8 12 r2238S2624N32 r2238S2656N32
private theorem r2238S2304N128 : Budget r2238Packed 2238 r2238Den 2304 128 26 := @join r2238Packed 2238 r2238Den 2304 64 64 21 5 r2238S2304N64 r2238S2368N64
private theorem r2238S2432N128 : Budget r2238Packed 2238 r2238Den 2432 128 8 := @join r2238Packed 2238 r2238Den 2432 64 64 4 4 r2238S2432N64 r2238S2496N64
private theorem r2238S2560N128 : Budget r2238Packed 2238 r2238Den 2560 128 30 := @join r2238Packed 2238 r2238Den 2560 64 64 10 20 r2238S2560N64 r2238S2624N64
private theorem r2238S2304N256 : Budget r2238Packed 2238 r2238Den 2304 256 34 := @join r2238Packed 2238 r2238Den 2304 128 128 26 8 r2238S2304N128 r2238S2432N128
private theorem r2238S2560N148 : Budget r2238Packed 2238 r2238Den 2560 148 31 := @join r2238Packed 2238 r2238Den 2560 128 20 30 1 r2238S2560N128 r2238S2688N20
private theorem r2238S2304N404 : Budget r2238Packed 2238 r2238Den 2304 404 65 := @join r2238Packed 2238 r2238Den 2304 256 148 34 31 r2238S2304N256 r2238S2560N148
theorem r2238Part3 : Budget r2238Packed 2238 r2238Den 2304 404 65 := r2238S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
