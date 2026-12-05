import Round2uBatch1102Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1102G144 : Budget r1102Packed 1102 r1102Den 2304 16 2 := by decide +kernel
private theorem r1102G145 : Budget r1102Packed 1102 r1102Den 2320 16 2 := by decide +kernel
private theorem r1102G146 : Budget r1102Packed 1102 r1102Den 2336 16 1 := by decide +kernel
private theorem r1102G147 : Budget r1102Packed 1102 r1102Den 2352 16 1 := by decide +kernel
private theorem r1102G148 : Budget r1102Packed 1102 r1102Den 2368 16 1 := by decide +kernel
private theorem r1102G149 : Budget r1102Packed 1102 r1102Den 2384 16 1 := by decide +kernel
private theorem r1102G150 : Budget r1102Packed 1102 r1102Den 2400 16 1 := by decide +kernel
private theorem r1102G151 : Budget r1102Packed 1102 r1102Den 2416 16 1 := by decide +kernel
private theorem r1102G152 : Budget r1102Packed 1102 r1102Den 2432 16 1 := by decide +kernel
private theorem r1102G153 : Budget r1102Packed 1102 r1102Den 2448 16 1 := by decide +kernel
private theorem r1102G154 : Budget r1102Packed 1102 r1102Den 2464 16 1 := by decide +kernel
private theorem r1102G155 : Budget r1102Packed 1102 r1102Den 2480 16 1 := by decide +kernel
private theorem r1102G156 : Budget r1102Packed 1102 r1102Den 2496 16 1 := by decide +kernel
private theorem r1102G157 : Budget r1102Packed 1102 r1102Den 2512 16 1 := by decide +kernel
private theorem r1102G158 : Budget r1102Packed 1102 r1102Den 2528 16 1 := by decide +kernel
private theorem r1102G159 : Budget r1102Packed 1102 r1102Den 2544 16 1 := by decide +kernel
private theorem r1102G160 : Budget r1102Packed 1102 r1102Den 2560 16 1 := by decide +kernel
private theorem r1102G161 : Budget r1102Packed 1102 r1102Den 2576 16 1 := by decide +kernel
private theorem r1102G162 : Budget r1102Packed 1102 r1102Den 2592 16 1 := by decide +kernel
private theorem r1102G163 : Budget r1102Packed 1102 r1102Den 2608 16 1 := by decide +kernel
private theorem r1102G164 : Budget r1102Packed 1102 r1102Den 2624 16 1 := by decide +kernel
private theorem r1102G165 : Budget r1102Packed 1102 r1102Den 2640 16 1 := by decide +kernel
private theorem r1102G166 : Budget r1102Packed 1102 r1102Den 2656 16 1 := by decide +kernel
private theorem r1102G167 : Budget r1102Packed 1102 r1102Den 2672 16 1 := by decide +kernel
private theorem r1102G168 : Budget r1102Packed 1102 r1102Den 2688 16 1 := by decide +kernel
private theorem r1102G169 : Budget r1102Packed 1102 r1102Den 2704 4 0 := by decide +kernel
private theorem r1102S2304N32 : Budget r1102Packed 1102 r1102Den 2304 32 4 := @join r1102Packed 1102 r1102Den 2304 16 16 2 2 r1102G144 r1102G145
private theorem r1102S2336N32 : Budget r1102Packed 1102 r1102Den 2336 32 2 := @join r1102Packed 1102 r1102Den 2336 16 16 1 1 r1102G146 r1102G147
private theorem r1102S2368N32 : Budget r1102Packed 1102 r1102Den 2368 32 2 := @join r1102Packed 1102 r1102Den 2368 16 16 1 1 r1102G148 r1102G149
private theorem r1102S2400N32 : Budget r1102Packed 1102 r1102Den 2400 32 2 := @join r1102Packed 1102 r1102Den 2400 16 16 1 1 r1102G150 r1102G151
private theorem r1102S2432N32 : Budget r1102Packed 1102 r1102Den 2432 32 2 := @join r1102Packed 1102 r1102Den 2432 16 16 1 1 r1102G152 r1102G153
private theorem r1102S2464N32 : Budget r1102Packed 1102 r1102Den 2464 32 2 := @join r1102Packed 1102 r1102Den 2464 16 16 1 1 r1102G154 r1102G155
private theorem r1102S2496N32 : Budget r1102Packed 1102 r1102Den 2496 32 2 := @join r1102Packed 1102 r1102Den 2496 16 16 1 1 r1102G156 r1102G157
private theorem r1102S2528N32 : Budget r1102Packed 1102 r1102Den 2528 32 2 := @join r1102Packed 1102 r1102Den 2528 16 16 1 1 r1102G158 r1102G159
private theorem r1102S2560N32 : Budget r1102Packed 1102 r1102Den 2560 32 2 := @join r1102Packed 1102 r1102Den 2560 16 16 1 1 r1102G160 r1102G161
private theorem r1102S2592N32 : Budget r1102Packed 1102 r1102Den 2592 32 2 := @join r1102Packed 1102 r1102Den 2592 16 16 1 1 r1102G162 r1102G163
private theorem r1102S2624N32 : Budget r1102Packed 1102 r1102Den 2624 32 2 := @join r1102Packed 1102 r1102Den 2624 16 16 1 1 r1102G164 r1102G165
private theorem r1102S2656N32 : Budget r1102Packed 1102 r1102Den 2656 32 2 := @join r1102Packed 1102 r1102Den 2656 16 16 1 1 r1102G166 r1102G167
private theorem r1102S2688N20 : Budget r1102Packed 1102 r1102Den 2688 20 1 := @join r1102Packed 1102 r1102Den 2688 16 4 1 0 r1102G168 r1102G169
private theorem r1102S2304N64 : Budget r1102Packed 1102 r1102Den 2304 64 6 := @join r1102Packed 1102 r1102Den 2304 32 32 4 2 r1102S2304N32 r1102S2336N32
private theorem r1102S2368N64 : Budget r1102Packed 1102 r1102Den 2368 64 4 := @join r1102Packed 1102 r1102Den 2368 32 32 2 2 r1102S2368N32 r1102S2400N32
private theorem r1102S2432N64 : Budget r1102Packed 1102 r1102Den 2432 64 4 := @join r1102Packed 1102 r1102Den 2432 32 32 2 2 r1102S2432N32 r1102S2464N32
private theorem r1102S2496N64 : Budget r1102Packed 1102 r1102Den 2496 64 4 := @join r1102Packed 1102 r1102Den 2496 32 32 2 2 r1102S2496N32 r1102S2528N32
private theorem r1102S2560N64 : Budget r1102Packed 1102 r1102Den 2560 64 4 := @join r1102Packed 1102 r1102Den 2560 32 32 2 2 r1102S2560N32 r1102S2592N32
private theorem r1102S2624N64 : Budget r1102Packed 1102 r1102Den 2624 64 4 := @join r1102Packed 1102 r1102Den 2624 32 32 2 2 r1102S2624N32 r1102S2656N32
private theorem r1102S2304N128 : Budget r1102Packed 1102 r1102Den 2304 128 10 := @join r1102Packed 1102 r1102Den 2304 64 64 6 4 r1102S2304N64 r1102S2368N64
private theorem r1102S2432N128 : Budget r1102Packed 1102 r1102Den 2432 128 8 := @join r1102Packed 1102 r1102Den 2432 64 64 4 4 r1102S2432N64 r1102S2496N64
private theorem r1102S2560N128 : Budget r1102Packed 1102 r1102Den 2560 128 8 := @join r1102Packed 1102 r1102Den 2560 64 64 4 4 r1102S2560N64 r1102S2624N64
private theorem r1102S2304N256 : Budget r1102Packed 1102 r1102Den 2304 256 18 := @join r1102Packed 1102 r1102Den 2304 128 128 10 8 r1102S2304N128 r1102S2432N128
private theorem r1102S2560N148 : Budget r1102Packed 1102 r1102Den 2560 148 9 := @join r1102Packed 1102 r1102Den 2560 128 20 8 1 r1102S2560N128 r1102S2688N20
private theorem r1102S2304N404 : Budget r1102Packed 1102 r1102Den 2304 404 27 := @join r1102Packed 1102 r1102Den 2304 256 148 18 9 r1102S2304N256 r1102S2560N148
theorem r1102Part3 : Budget r1102Packed 1102 r1102Den 2304 404 27 := r1102S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
