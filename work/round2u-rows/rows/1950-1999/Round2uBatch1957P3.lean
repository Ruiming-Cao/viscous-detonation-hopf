import Round2uBatch1957Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1957G144 : Budget r1957Packed 1957 r1957Den 2304 16 1 := by decide +kernel
private theorem r1957G145 : Budget r1957Packed 1957 r1957Den 2320 16 1 := by decide +kernel
private theorem r1957G146 : Budget r1957Packed 1957 r1957Den 2336 16 1 := by decide +kernel
private theorem r1957G147 : Budget r1957Packed 1957 r1957Den 2352 16 1 := by decide +kernel
private theorem r1957G148 : Budget r1957Packed 1957 r1957Den 2368 16 1 := by decide +kernel
private theorem r1957G149 : Budget r1957Packed 1957 r1957Den 2384 16 1 := by decide +kernel
private theorem r1957G150 : Budget r1957Packed 1957 r1957Den 2400 16 1 := by decide +kernel
private theorem r1957G151 : Budget r1957Packed 1957 r1957Den 2416 16 1 := by decide +kernel
private theorem r1957G152 : Budget r1957Packed 1957 r1957Den 2432 16 1 := by decide +kernel
private theorem r1957G153 : Budget r1957Packed 1957 r1957Den 2448 16 1 := by decide +kernel
private theorem r1957G154 : Budget r1957Packed 1957 r1957Den 2464 16 1 := by decide +kernel
private theorem r1957G155 : Budget r1957Packed 1957 r1957Den 2480 16 1 := by decide +kernel
private theorem r1957G156 : Budget r1957Packed 1957 r1957Den 2496 16 1 := by decide +kernel
private theorem r1957G157 : Budget r1957Packed 1957 r1957Den 2512 16 1 := by decide +kernel
private theorem r1957G158 : Budget r1957Packed 1957 r1957Den 2528 16 1 := by decide +kernel
private theorem r1957G159 : Budget r1957Packed 1957 r1957Den 2544 16 1 := by decide +kernel
private theorem r1957G160 : Budget r1957Packed 1957 r1957Den 2560 16 1 := by decide +kernel
private theorem r1957G161 : Budget r1957Packed 1957 r1957Den 2576 16 1 := by decide +kernel
private theorem r1957G162 : Budget r1957Packed 1957 r1957Den 2592 16 1 := by decide +kernel
private theorem r1957G163 : Budget r1957Packed 1957 r1957Den 2608 16 1 := by decide +kernel
private theorem r1957G164 : Budget r1957Packed 1957 r1957Den 2624 16 1 := by decide +kernel
private theorem r1957G165 : Budget r1957Packed 1957 r1957Den 2640 16 1 := by decide +kernel
private theorem r1957G166 : Budget r1957Packed 1957 r1957Den 2656 16 1 := by decide +kernel
private theorem r1957G167 : Budget r1957Packed 1957 r1957Den 2672 16 1 := by decide +kernel
private theorem r1957G168 : Budget r1957Packed 1957 r1957Den 2688 16 1 := by decide +kernel
private theorem r1957G169 : Budget r1957Packed 1957 r1957Den 2704 4 0 := by decide +kernel
private theorem r1957S2304N32 : Budget r1957Packed 1957 r1957Den 2304 32 2 := @join r1957Packed 1957 r1957Den 2304 16 16 1 1 r1957G144 r1957G145
private theorem r1957S2336N32 : Budget r1957Packed 1957 r1957Den 2336 32 2 := @join r1957Packed 1957 r1957Den 2336 16 16 1 1 r1957G146 r1957G147
private theorem r1957S2368N32 : Budget r1957Packed 1957 r1957Den 2368 32 2 := @join r1957Packed 1957 r1957Den 2368 16 16 1 1 r1957G148 r1957G149
private theorem r1957S2400N32 : Budget r1957Packed 1957 r1957Den 2400 32 2 := @join r1957Packed 1957 r1957Den 2400 16 16 1 1 r1957G150 r1957G151
private theorem r1957S2432N32 : Budget r1957Packed 1957 r1957Den 2432 32 2 := @join r1957Packed 1957 r1957Den 2432 16 16 1 1 r1957G152 r1957G153
private theorem r1957S2464N32 : Budget r1957Packed 1957 r1957Den 2464 32 2 := @join r1957Packed 1957 r1957Den 2464 16 16 1 1 r1957G154 r1957G155
private theorem r1957S2496N32 : Budget r1957Packed 1957 r1957Den 2496 32 2 := @join r1957Packed 1957 r1957Den 2496 16 16 1 1 r1957G156 r1957G157
private theorem r1957S2528N32 : Budget r1957Packed 1957 r1957Den 2528 32 2 := @join r1957Packed 1957 r1957Den 2528 16 16 1 1 r1957G158 r1957G159
private theorem r1957S2560N32 : Budget r1957Packed 1957 r1957Den 2560 32 2 := @join r1957Packed 1957 r1957Den 2560 16 16 1 1 r1957G160 r1957G161
private theorem r1957S2592N32 : Budget r1957Packed 1957 r1957Den 2592 32 2 := @join r1957Packed 1957 r1957Den 2592 16 16 1 1 r1957G162 r1957G163
private theorem r1957S2624N32 : Budget r1957Packed 1957 r1957Den 2624 32 2 := @join r1957Packed 1957 r1957Den 2624 16 16 1 1 r1957G164 r1957G165
private theorem r1957S2656N32 : Budget r1957Packed 1957 r1957Den 2656 32 2 := @join r1957Packed 1957 r1957Den 2656 16 16 1 1 r1957G166 r1957G167
private theorem r1957S2688N20 : Budget r1957Packed 1957 r1957Den 2688 20 1 := @join r1957Packed 1957 r1957Den 2688 16 4 1 0 r1957G168 r1957G169
private theorem r1957S2304N64 : Budget r1957Packed 1957 r1957Den 2304 64 4 := @join r1957Packed 1957 r1957Den 2304 32 32 2 2 r1957S2304N32 r1957S2336N32
private theorem r1957S2368N64 : Budget r1957Packed 1957 r1957Den 2368 64 4 := @join r1957Packed 1957 r1957Den 2368 32 32 2 2 r1957S2368N32 r1957S2400N32
private theorem r1957S2432N64 : Budget r1957Packed 1957 r1957Den 2432 64 4 := @join r1957Packed 1957 r1957Den 2432 32 32 2 2 r1957S2432N32 r1957S2464N32
private theorem r1957S2496N64 : Budget r1957Packed 1957 r1957Den 2496 64 4 := @join r1957Packed 1957 r1957Den 2496 32 32 2 2 r1957S2496N32 r1957S2528N32
private theorem r1957S2560N64 : Budget r1957Packed 1957 r1957Den 2560 64 4 := @join r1957Packed 1957 r1957Den 2560 32 32 2 2 r1957S2560N32 r1957S2592N32
private theorem r1957S2624N64 : Budget r1957Packed 1957 r1957Den 2624 64 4 := @join r1957Packed 1957 r1957Den 2624 32 32 2 2 r1957S2624N32 r1957S2656N32
private theorem r1957S2304N128 : Budget r1957Packed 1957 r1957Den 2304 128 8 := @join r1957Packed 1957 r1957Den 2304 64 64 4 4 r1957S2304N64 r1957S2368N64
private theorem r1957S2432N128 : Budget r1957Packed 1957 r1957Den 2432 128 8 := @join r1957Packed 1957 r1957Den 2432 64 64 4 4 r1957S2432N64 r1957S2496N64
private theorem r1957S2560N128 : Budget r1957Packed 1957 r1957Den 2560 128 8 := @join r1957Packed 1957 r1957Den 2560 64 64 4 4 r1957S2560N64 r1957S2624N64
private theorem r1957S2304N256 : Budget r1957Packed 1957 r1957Den 2304 256 16 := @join r1957Packed 1957 r1957Den 2304 128 128 8 8 r1957S2304N128 r1957S2432N128
private theorem r1957S2560N148 : Budget r1957Packed 1957 r1957Den 2560 148 9 := @join r1957Packed 1957 r1957Den 2560 128 20 8 1 r1957S2560N128 r1957S2688N20
private theorem r1957S2304N404 : Budget r1957Packed 1957 r1957Den 2304 404 25 := @join r1957Packed 1957 r1957Den 2304 256 148 16 9 r1957S2304N256 r1957S2560N148
theorem r1957Part3 : Budget r1957Packed 1957 r1957Den 2304 404 25 := r1957S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
