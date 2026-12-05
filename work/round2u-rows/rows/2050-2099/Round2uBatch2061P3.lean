import Round2uBatch2061Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2061G144 : Budget r2061Packed 2061 r2061Den 2304 16 1 := by decide +kernel
private theorem r2061G145 : Budget r2061Packed 2061 r2061Den 2320 16 1 := by decide +kernel
private theorem r2061G146 : Budget r2061Packed 2061 r2061Den 2336 16 1 := by decide +kernel
private theorem r2061G147 : Budget r2061Packed 2061 r2061Den 2352 16 1 := by decide +kernel
private theorem r2061G148 : Budget r2061Packed 2061 r2061Den 2368 16 1 := by decide +kernel
private theorem r2061G149 : Budget r2061Packed 2061 r2061Den 2384 16 1 := by decide +kernel
private theorem r2061G150 : Budget r2061Packed 2061 r2061Den 2400 16 1 := by decide +kernel
private theorem r2061G151 : Budget r2061Packed 2061 r2061Den 2416 16 1 := by decide +kernel
private theorem r2061G152 : Budget r2061Packed 2061 r2061Den 2432 16 1 := by decide +kernel
private theorem r2061G153 : Budget r2061Packed 2061 r2061Den 2448 16 1 := by decide +kernel
private theorem r2061G154 : Budget r2061Packed 2061 r2061Den 2464 16 1 := by decide +kernel
private theorem r2061G155 : Budget r2061Packed 2061 r2061Den 2480 16 1 := by decide +kernel
private theorem r2061G156 : Budget r2061Packed 2061 r2061Den 2496 16 1 := by decide +kernel
private theorem r2061G157 : Budget r2061Packed 2061 r2061Den 2512 16 1 := by decide +kernel
private theorem r2061G158 : Budget r2061Packed 2061 r2061Den 2528 16 1 := by decide +kernel
private theorem r2061G159 : Budget r2061Packed 2061 r2061Den 2544 16 1 := by decide +kernel
private theorem r2061G160 : Budget r2061Packed 2061 r2061Den 2560 16 1 := by decide +kernel
private theorem r2061G161 : Budget r2061Packed 2061 r2061Den 2576 16 1 := by decide +kernel
private theorem r2061G162 : Budget r2061Packed 2061 r2061Den 2592 16 1 := by decide +kernel
private theorem r2061G163 : Budget r2061Packed 2061 r2061Den 2608 16 1 := by decide +kernel
private theorem r2061G164 : Budget r2061Packed 2061 r2061Den 2624 16 1 := by decide +kernel
private theorem r2061G165 : Budget r2061Packed 2061 r2061Den 2640 16 1 := by decide +kernel
private theorem r2061G166 : Budget r2061Packed 2061 r2061Den 2656 16 1 := by decide +kernel
private theorem r2061G167 : Budget r2061Packed 2061 r2061Den 2672 16 1 := by decide +kernel
private theorem r2061G168 : Budget r2061Packed 2061 r2061Den 2688 16 1 := by decide +kernel
private theorem r2061G169 : Budget r2061Packed 2061 r2061Den 2704 4 0 := by decide +kernel
private theorem r2061S2304N32 : Budget r2061Packed 2061 r2061Den 2304 32 2 := @join r2061Packed 2061 r2061Den 2304 16 16 1 1 r2061G144 r2061G145
private theorem r2061S2336N32 : Budget r2061Packed 2061 r2061Den 2336 32 2 := @join r2061Packed 2061 r2061Den 2336 16 16 1 1 r2061G146 r2061G147
private theorem r2061S2368N32 : Budget r2061Packed 2061 r2061Den 2368 32 2 := @join r2061Packed 2061 r2061Den 2368 16 16 1 1 r2061G148 r2061G149
private theorem r2061S2400N32 : Budget r2061Packed 2061 r2061Den 2400 32 2 := @join r2061Packed 2061 r2061Den 2400 16 16 1 1 r2061G150 r2061G151
private theorem r2061S2432N32 : Budget r2061Packed 2061 r2061Den 2432 32 2 := @join r2061Packed 2061 r2061Den 2432 16 16 1 1 r2061G152 r2061G153
private theorem r2061S2464N32 : Budget r2061Packed 2061 r2061Den 2464 32 2 := @join r2061Packed 2061 r2061Den 2464 16 16 1 1 r2061G154 r2061G155
private theorem r2061S2496N32 : Budget r2061Packed 2061 r2061Den 2496 32 2 := @join r2061Packed 2061 r2061Den 2496 16 16 1 1 r2061G156 r2061G157
private theorem r2061S2528N32 : Budget r2061Packed 2061 r2061Den 2528 32 2 := @join r2061Packed 2061 r2061Den 2528 16 16 1 1 r2061G158 r2061G159
private theorem r2061S2560N32 : Budget r2061Packed 2061 r2061Den 2560 32 2 := @join r2061Packed 2061 r2061Den 2560 16 16 1 1 r2061G160 r2061G161
private theorem r2061S2592N32 : Budget r2061Packed 2061 r2061Den 2592 32 2 := @join r2061Packed 2061 r2061Den 2592 16 16 1 1 r2061G162 r2061G163
private theorem r2061S2624N32 : Budget r2061Packed 2061 r2061Den 2624 32 2 := @join r2061Packed 2061 r2061Den 2624 16 16 1 1 r2061G164 r2061G165
private theorem r2061S2656N32 : Budget r2061Packed 2061 r2061Den 2656 32 2 := @join r2061Packed 2061 r2061Den 2656 16 16 1 1 r2061G166 r2061G167
private theorem r2061S2688N20 : Budget r2061Packed 2061 r2061Den 2688 20 1 := @join r2061Packed 2061 r2061Den 2688 16 4 1 0 r2061G168 r2061G169
private theorem r2061S2304N64 : Budget r2061Packed 2061 r2061Den 2304 64 4 := @join r2061Packed 2061 r2061Den 2304 32 32 2 2 r2061S2304N32 r2061S2336N32
private theorem r2061S2368N64 : Budget r2061Packed 2061 r2061Den 2368 64 4 := @join r2061Packed 2061 r2061Den 2368 32 32 2 2 r2061S2368N32 r2061S2400N32
private theorem r2061S2432N64 : Budget r2061Packed 2061 r2061Den 2432 64 4 := @join r2061Packed 2061 r2061Den 2432 32 32 2 2 r2061S2432N32 r2061S2464N32
private theorem r2061S2496N64 : Budget r2061Packed 2061 r2061Den 2496 64 4 := @join r2061Packed 2061 r2061Den 2496 32 32 2 2 r2061S2496N32 r2061S2528N32
private theorem r2061S2560N64 : Budget r2061Packed 2061 r2061Den 2560 64 4 := @join r2061Packed 2061 r2061Den 2560 32 32 2 2 r2061S2560N32 r2061S2592N32
private theorem r2061S2624N64 : Budget r2061Packed 2061 r2061Den 2624 64 4 := @join r2061Packed 2061 r2061Den 2624 32 32 2 2 r2061S2624N32 r2061S2656N32
private theorem r2061S2304N128 : Budget r2061Packed 2061 r2061Den 2304 128 8 := @join r2061Packed 2061 r2061Den 2304 64 64 4 4 r2061S2304N64 r2061S2368N64
private theorem r2061S2432N128 : Budget r2061Packed 2061 r2061Den 2432 128 8 := @join r2061Packed 2061 r2061Den 2432 64 64 4 4 r2061S2432N64 r2061S2496N64
private theorem r2061S2560N128 : Budget r2061Packed 2061 r2061Den 2560 128 8 := @join r2061Packed 2061 r2061Den 2560 64 64 4 4 r2061S2560N64 r2061S2624N64
private theorem r2061S2304N256 : Budget r2061Packed 2061 r2061Den 2304 256 16 := @join r2061Packed 2061 r2061Den 2304 128 128 8 8 r2061S2304N128 r2061S2432N128
private theorem r2061S2560N148 : Budget r2061Packed 2061 r2061Den 2560 148 9 := @join r2061Packed 2061 r2061Den 2560 128 20 8 1 r2061S2560N128 r2061S2688N20
private theorem r2061S2304N404 : Budget r2061Packed 2061 r2061Den 2304 404 25 := @join r2061Packed 2061 r2061Den 2304 256 148 16 9 r2061S2304N256 r2061S2560N148
theorem r2061Part3 : Budget r2061Packed 2061 r2061Den 2304 404 25 := r2061S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
