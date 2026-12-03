import Round2uBatch0616Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0616G144 : Budget r0616Packed 616 r0616Den 2304 16 1 := by decide +kernel
private theorem r0616G145 : Budget r0616Packed 616 r0616Den 2320 16 1 := by decide +kernel
private theorem r0616G146 : Budget r0616Packed 616 r0616Den 2336 16 1 := by decide +kernel
private theorem r0616G147 : Budget r0616Packed 616 r0616Den 2352 16 1 := by decide +kernel
private theorem r0616G148 : Budget r0616Packed 616 r0616Den 2368 16 1 := by decide +kernel
private theorem r0616G149 : Budget r0616Packed 616 r0616Den 2384 16 1 := by decide +kernel
private theorem r0616G150 : Budget r0616Packed 616 r0616Den 2400 16 1 := by decide +kernel
private theorem r0616G151 : Budget r0616Packed 616 r0616Den 2416 16 1 := by decide +kernel
private theorem r0616G152 : Budget r0616Packed 616 r0616Den 2432 16 1 := by decide +kernel
private theorem r0616G153 : Budget r0616Packed 616 r0616Den 2448 16 1 := by decide +kernel
private theorem r0616G154 : Budget r0616Packed 616 r0616Den 2464 16 1 := by decide +kernel
private theorem r0616G155 : Budget r0616Packed 616 r0616Den 2480 16 1 := by decide +kernel
private theorem r0616G156 : Budget r0616Packed 616 r0616Den 2496 16 1 := by decide +kernel
private theorem r0616G157 : Budget r0616Packed 616 r0616Den 2512 16 1 := by decide +kernel
private theorem r0616G158 : Budget r0616Packed 616 r0616Den 2528 16 1 := by decide +kernel
private theorem r0616G159 : Budget r0616Packed 616 r0616Den 2544 16 1 := by decide +kernel
private theorem r0616G160 : Budget r0616Packed 616 r0616Den 2560 16 1 := by decide +kernel
private theorem r0616G161 : Budget r0616Packed 616 r0616Den 2576 16 1 := by decide +kernel
private theorem r0616G162 : Budget r0616Packed 616 r0616Den 2592 16 1 := by decide +kernel
private theorem r0616G163 : Budget r0616Packed 616 r0616Den 2608 16 1 := by decide +kernel
private theorem r0616G164 : Budget r0616Packed 616 r0616Den 2624 16 1 := by decide +kernel
private theorem r0616G165 : Budget r0616Packed 616 r0616Den 2640 16 1 := by decide +kernel
private theorem r0616G166 : Budget r0616Packed 616 r0616Den 2656 16 1 := by decide +kernel
private theorem r0616G167 : Budget r0616Packed 616 r0616Den 2672 16 1 := by decide +kernel
private theorem r0616G168 : Budget r0616Packed 616 r0616Den 2688 16 1 := by decide +kernel
private theorem r0616G169 : Budget r0616Packed 616 r0616Den 2704 4 0 := by decide +kernel
private theorem r0616S2304N32 : Budget r0616Packed 616 r0616Den 2304 32 2 := @join r0616Packed 616 r0616Den 2304 16 16 1 1 r0616G144 r0616G145
private theorem r0616S2336N32 : Budget r0616Packed 616 r0616Den 2336 32 2 := @join r0616Packed 616 r0616Den 2336 16 16 1 1 r0616G146 r0616G147
private theorem r0616S2368N32 : Budget r0616Packed 616 r0616Den 2368 32 2 := @join r0616Packed 616 r0616Den 2368 16 16 1 1 r0616G148 r0616G149
private theorem r0616S2400N32 : Budget r0616Packed 616 r0616Den 2400 32 2 := @join r0616Packed 616 r0616Den 2400 16 16 1 1 r0616G150 r0616G151
private theorem r0616S2432N32 : Budget r0616Packed 616 r0616Den 2432 32 2 := @join r0616Packed 616 r0616Den 2432 16 16 1 1 r0616G152 r0616G153
private theorem r0616S2464N32 : Budget r0616Packed 616 r0616Den 2464 32 2 := @join r0616Packed 616 r0616Den 2464 16 16 1 1 r0616G154 r0616G155
private theorem r0616S2496N32 : Budget r0616Packed 616 r0616Den 2496 32 2 := @join r0616Packed 616 r0616Den 2496 16 16 1 1 r0616G156 r0616G157
private theorem r0616S2528N32 : Budget r0616Packed 616 r0616Den 2528 32 2 := @join r0616Packed 616 r0616Den 2528 16 16 1 1 r0616G158 r0616G159
private theorem r0616S2560N32 : Budget r0616Packed 616 r0616Den 2560 32 2 := @join r0616Packed 616 r0616Den 2560 16 16 1 1 r0616G160 r0616G161
private theorem r0616S2592N32 : Budget r0616Packed 616 r0616Den 2592 32 2 := @join r0616Packed 616 r0616Den 2592 16 16 1 1 r0616G162 r0616G163
private theorem r0616S2624N32 : Budget r0616Packed 616 r0616Den 2624 32 2 := @join r0616Packed 616 r0616Den 2624 16 16 1 1 r0616G164 r0616G165
private theorem r0616S2656N32 : Budget r0616Packed 616 r0616Den 2656 32 2 := @join r0616Packed 616 r0616Den 2656 16 16 1 1 r0616G166 r0616G167
private theorem r0616S2688N20 : Budget r0616Packed 616 r0616Den 2688 20 1 := @join r0616Packed 616 r0616Den 2688 16 4 1 0 r0616G168 r0616G169
private theorem r0616S2304N64 : Budget r0616Packed 616 r0616Den 2304 64 4 := @join r0616Packed 616 r0616Den 2304 32 32 2 2 r0616S2304N32 r0616S2336N32
private theorem r0616S2368N64 : Budget r0616Packed 616 r0616Den 2368 64 4 := @join r0616Packed 616 r0616Den 2368 32 32 2 2 r0616S2368N32 r0616S2400N32
private theorem r0616S2432N64 : Budget r0616Packed 616 r0616Den 2432 64 4 := @join r0616Packed 616 r0616Den 2432 32 32 2 2 r0616S2432N32 r0616S2464N32
private theorem r0616S2496N64 : Budget r0616Packed 616 r0616Den 2496 64 4 := @join r0616Packed 616 r0616Den 2496 32 32 2 2 r0616S2496N32 r0616S2528N32
private theorem r0616S2560N64 : Budget r0616Packed 616 r0616Den 2560 64 4 := @join r0616Packed 616 r0616Den 2560 32 32 2 2 r0616S2560N32 r0616S2592N32
private theorem r0616S2624N64 : Budget r0616Packed 616 r0616Den 2624 64 4 := @join r0616Packed 616 r0616Den 2624 32 32 2 2 r0616S2624N32 r0616S2656N32
private theorem r0616S2304N128 : Budget r0616Packed 616 r0616Den 2304 128 8 := @join r0616Packed 616 r0616Den 2304 64 64 4 4 r0616S2304N64 r0616S2368N64
private theorem r0616S2432N128 : Budget r0616Packed 616 r0616Den 2432 128 8 := @join r0616Packed 616 r0616Den 2432 64 64 4 4 r0616S2432N64 r0616S2496N64
private theorem r0616S2560N128 : Budget r0616Packed 616 r0616Den 2560 128 8 := @join r0616Packed 616 r0616Den 2560 64 64 4 4 r0616S2560N64 r0616S2624N64
private theorem r0616S2304N256 : Budget r0616Packed 616 r0616Den 2304 256 16 := @join r0616Packed 616 r0616Den 2304 128 128 8 8 r0616S2304N128 r0616S2432N128
private theorem r0616S2560N148 : Budget r0616Packed 616 r0616Den 2560 148 9 := @join r0616Packed 616 r0616Den 2560 128 20 8 1 r0616S2560N128 r0616S2688N20
private theorem r0616S2304N404 : Budget r0616Packed 616 r0616Den 2304 404 25 := @join r0616Packed 616 r0616Den 2304 256 148 16 9 r0616S2304N256 r0616S2560N148
theorem r0616Part3 : Budget r0616Packed 616 r0616Den 2304 404 25 := r0616S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
