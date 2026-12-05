import Round2uBatch1758Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1758G144 : Budget r1758Packed 1758 r1758Den 2304 16 2 := by decide +kernel
private theorem r1758G145 : Budget r1758Packed 1758 r1758Den 2320 16 1 := by decide +kernel
private theorem r1758G146 : Budget r1758Packed 1758 r1758Den 2336 16 1 := by decide +kernel
private theorem r1758G147 : Budget r1758Packed 1758 r1758Den 2352 16 1 := by decide +kernel
private theorem r1758G148 : Budget r1758Packed 1758 r1758Den 2368 16 1 := by decide +kernel
private theorem r1758G149 : Budget r1758Packed 1758 r1758Den 2384 16 1 := by decide +kernel
private theorem r1758G150 : Budget r1758Packed 1758 r1758Den 2400 16 1 := by decide +kernel
private theorem r1758G151 : Budget r1758Packed 1758 r1758Den 2416 16 1 := by decide +kernel
private theorem r1758G152 : Budget r1758Packed 1758 r1758Den 2432 16 1 := by decide +kernel
private theorem r1758G153 : Budget r1758Packed 1758 r1758Den 2448 16 1 := by decide +kernel
private theorem r1758G154 : Budget r1758Packed 1758 r1758Den 2464 16 1 := by decide +kernel
private theorem r1758G155 : Budget r1758Packed 1758 r1758Den 2480 16 1 := by decide +kernel
private theorem r1758G156 : Budget r1758Packed 1758 r1758Den 2496 16 1 := by decide +kernel
private theorem r1758G157 : Budget r1758Packed 1758 r1758Den 2512 16 1 := by decide +kernel
private theorem r1758G158 : Budget r1758Packed 1758 r1758Den 2528 16 1 := by decide +kernel
private theorem r1758G159 : Budget r1758Packed 1758 r1758Den 2544 16 1 := by decide +kernel
private theorem r1758G160 : Budget r1758Packed 1758 r1758Den 2560 16 1 := by decide +kernel
private theorem r1758G161 : Budget r1758Packed 1758 r1758Den 2576 16 1 := by decide +kernel
private theorem r1758G162 : Budget r1758Packed 1758 r1758Den 2592 16 1 := by decide +kernel
private theorem r1758G163 : Budget r1758Packed 1758 r1758Den 2608 16 1 := by decide +kernel
private theorem r1758G164 : Budget r1758Packed 1758 r1758Den 2624 16 1 := by decide +kernel
private theorem r1758G165 : Budget r1758Packed 1758 r1758Den 2640 16 1 := by decide +kernel
private theorem r1758G166 : Budget r1758Packed 1758 r1758Den 2656 16 1 := by decide +kernel
private theorem r1758G167 : Budget r1758Packed 1758 r1758Den 2672 16 1 := by decide +kernel
private theorem r1758G168 : Budget r1758Packed 1758 r1758Den 2688 16 1 := by decide +kernel
private theorem r1758G169 : Budget r1758Packed 1758 r1758Den 2704 4 0 := by decide +kernel
private theorem r1758S2304N32 : Budget r1758Packed 1758 r1758Den 2304 32 3 := @join r1758Packed 1758 r1758Den 2304 16 16 2 1 r1758G144 r1758G145
private theorem r1758S2336N32 : Budget r1758Packed 1758 r1758Den 2336 32 2 := @join r1758Packed 1758 r1758Den 2336 16 16 1 1 r1758G146 r1758G147
private theorem r1758S2368N32 : Budget r1758Packed 1758 r1758Den 2368 32 2 := @join r1758Packed 1758 r1758Den 2368 16 16 1 1 r1758G148 r1758G149
private theorem r1758S2400N32 : Budget r1758Packed 1758 r1758Den 2400 32 2 := @join r1758Packed 1758 r1758Den 2400 16 16 1 1 r1758G150 r1758G151
private theorem r1758S2432N32 : Budget r1758Packed 1758 r1758Den 2432 32 2 := @join r1758Packed 1758 r1758Den 2432 16 16 1 1 r1758G152 r1758G153
private theorem r1758S2464N32 : Budget r1758Packed 1758 r1758Den 2464 32 2 := @join r1758Packed 1758 r1758Den 2464 16 16 1 1 r1758G154 r1758G155
private theorem r1758S2496N32 : Budget r1758Packed 1758 r1758Den 2496 32 2 := @join r1758Packed 1758 r1758Den 2496 16 16 1 1 r1758G156 r1758G157
private theorem r1758S2528N32 : Budget r1758Packed 1758 r1758Den 2528 32 2 := @join r1758Packed 1758 r1758Den 2528 16 16 1 1 r1758G158 r1758G159
private theorem r1758S2560N32 : Budget r1758Packed 1758 r1758Den 2560 32 2 := @join r1758Packed 1758 r1758Den 2560 16 16 1 1 r1758G160 r1758G161
private theorem r1758S2592N32 : Budget r1758Packed 1758 r1758Den 2592 32 2 := @join r1758Packed 1758 r1758Den 2592 16 16 1 1 r1758G162 r1758G163
private theorem r1758S2624N32 : Budget r1758Packed 1758 r1758Den 2624 32 2 := @join r1758Packed 1758 r1758Den 2624 16 16 1 1 r1758G164 r1758G165
private theorem r1758S2656N32 : Budget r1758Packed 1758 r1758Den 2656 32 2 := @join r1758Packed 1758 r1758Den 2656 16 16 1 1 r1758G166 r1758G167
private theorem r1758S2688N20 : Budget r1758Packed 1758 r1758Den 2688 20 1 := @join r1758Packed 1758 r1758Den 2688 16 4 1 0 r1758G168 r1758G169
private theorem r1758S2304N64 : Budget r1758Packed 1758 r1758Den 2304 64 5 := @join r1758Packed 1758 r1758Den 2304 32 32 3 2 r1758S2304N32 r1758S2336N32
private theorem r1758S2368N64 : Budget r1758Packed 1758 r1758Den 2368 64 4 := @join r1758Packed 1758 r1758Den 2368 32 32 2 2 r1758S2368N32 r1758S2400N32
private theorem r1758S2432N64 : Budget r1758Packed 1758 r1758Den 2432 64 4 := @join r1758Packed 1758 r1758Den 2432 32 32 2 2 r1758S2432N32 r1758S2464N32
private theorem r1758S2496N64 : Budget r1758Packed 1758 r1758Den 2496 64 4 := @join r1758Packed 1758 r1758Den 2496 32 32 2 2 r1758S2496N32 r1758S2528N32
private theorem r1758S2560N64 : Budget r1758Packed 1758 r1758Den 2560 64 4 := @join r1758Packed 1758 r1758Den 2560 32 32 2 2 r1758S2560N32 r1758S2592N32
private theorem r1758S2624N64 : Budget r1758Packed 1758 r1758Den 2624 64 4 := @join r1758Packed 1758 r1758Den 2624 32 32 2 2 r1758S2624N32 r1758S2656N32
private theorem r1758S2304N128 : Budget r1758Packed 1758 r1758Den 2304 128 9 := @join r1758Packed 1758 r1758Den 2304 64 64 5 4 r1758S2304N64 r1758S2368N64
private theorem r1758S2432N128 : Budget r1758Packed 1758 r1758Den 2432 128 8 := @join r1758Packed 1758 r1758Den 2432 64 64 4 4 r1758S2432N64 r1758S2496N64
private theorem r1758S2560N128 : Budget r1758Packed 1758 r1758Den 2560 128 8 := @join r1758Packed 1758 r1758Den 2560 64 64 4 4 r1758S2560N64 r1758S2624N64
private theorem r1758S2304N256 : Budget r1758Packed 1758 r1758Den 2304 256 17 := @join r1758Packed 1758 r1758Den 2304 128 128 9 8 r1758S2304N128 r1758S2432N128
private theorem r1758S2560N148 : Budget r1758Packed 1758 r1758Den 2560 148 9 := @join r1758Packed 1758 r1758Den 2560 128 20 8 1 r1758S2560N128 r1758S2688N20
private theorem r1758S2304N404 : Budget r1758Packed 1758 r1758Den 2304 404 26 := @join r1758Packed 1758 r1758Den 2304 256 148 17 9 r1758S2304N256 r1758S2560N148
theorem r1758Part3 : Budget r1758Packed 1758 r1758Den 2304 404 26 := r1758S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
