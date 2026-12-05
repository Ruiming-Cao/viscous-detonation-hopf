import Round2uBatch1002Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1002G144 : Budget r1002Packed 1002 r1002Den 2304 16 2 := by decide +kernel
private theorem r1002G145 : Budget r1002Packed 1002 r1002Den 2320 16 2 := by decide +kernel
private theorem r1002G146 : Budget r1002Packed 1002 r1002Den 2336 16 1 := by decide +kernel
private theorem r1002G147 : Budget r1002Packed 1002 r1002Den 2352 16 1 := by decide +kernel
private theorem r1002G148 : Budget r1002Packed 1002 r1002Den 2368 16 1 := by decide +kernel
private theorem r1002G149 : Budget r1002Packed 1002 r1002Den 2384 16 1 := by decide +kernel
private theorem r1002G150 : Budget r1002Packed 1002 r1002Den 2400 16 1 := by decide +kernel
private theorem r1002G151 : Budget r1002Packed 1002 r1002Den 2416 16 1 := by decide +kernel
private theorem r1002G152 : Budget r1002Packed 1002 r1002Den 2432 16 1 := by decide +kernel
private theorem r1002G153 : Budget r1002Packed 1002 r1002Den 2448 16 1 := by decide +kernel
private theorem r1002G154 : Budget r1002Packed 1002 r1002Den 2464 16 1 := by decide +kernel
private theorem r1002G155 : Budget r1002Packed 1002 r1002Den 2480 16 1 := by decide +kernel
private theorem r1002G156 : Budget r1002Packed 1002 r1002Den 2496 16 1 := by decide +kernel
private theorem r1002G157 : Budget r1002Packed 1002 r1002Den 2512 16 1 := by decide +kernel
private theorem r1002G158 : Budget r1002Packed 1002 r1002Den 2528 16 1 := by decide +kernel
private theorem r1002G159 : Budget r1002Packed 1002 r1002Den 2544 16 1 := by decide +kernel
private theorem r1002G160 : Budget r1002Packed 1002 r1002Den 2560 16 1 := by decide +kernel
private theorem r1002G161 : Budget r1002Packed 1002 r1002Den 2576 16 1 := by decide +kernel
private theorem r1002G162 : Budget r1002Packed 1002 r1002Den 2592 16 1 := by decide +kernel
private theorem r1002G163 : Budget r1002Packed 1002 r1002Den 2608 16 1 := by decide +kernel
private theorem r1002G164 : Budget r1002Packed 1002 r1002Den 2624 16 1 := by decide +kernel
private theorem r1002G165 : Budget r1002Packed 1002 r1002Den 2640 16 1 := by decide +kernel
private theorem r1002G166 : Budget r1002Packed 1002 r1002Den 2656 16 1 := by decide +kernel
private theorem r1002G167 : Budget r1002Packed 1002 r1002Den 2672 16 1 := by decide +kernel
private theorem r1002G168 : Budget r1002Packed 1002 r1002Den 2688 16 1 := by decide +kernel
private theorem r1002G169 : Budget r1002Packed 1002 r1002Den 2704 4 0 := by decide +kernel
private theorem r1002S2304N32 : Budget r1002Packed 1002 r1002Den 2304 32 4 := @join r1002Packed 1002 r1002Den 2304 16 16 2 2 r1002G144 r1002G145
private theorem r1002S2336N32 : Budget r1002Packed 1002 r1002Den 2336 32 2 := @join r1002Packed 1002 r1002Den 2336 16 16 1 1 r1002G146 r1002G147
private theorem r1002S2368N32 : Budget r1002Packed 1002 r1002Den 2368 32 2 := @join r1002Packed 1002 r1002Den 2368 16 16 1 1 r1002G148 r1002G149
private theorem r1002S2400N32 : Budget r1002Packed 1002 r1002Den 2400 32 2 := @join r1002Packed 1002 r1002Den 2400 16 16 1 1 r1002G150 r1002G151
private theorem r1002S2432N32 : Budget r1002Packed 1002 r1002Den 2432 32 2 := @join r1002Packed 1002 r1002Den 2432 16 16 1 1 r1002G152 r1002G153
private theorem r1002S2464N32 : Budget r1002Packed 1002 r1002Den 2464 32 2 := @join r1002Packed 1002 r1002Den 2464 16 16 1 1 r1002G154 r1002G155
private theorem r1002S2496N32 : Budget r1002Packed 1002 r1002Den 2496 32 2 := @join r1002Packed 1002 r1002Den 2496 16 16 1 1 r1002G156 r1002G157
private theorem r1002S2528N32 : Budget r1002Packed 1002 r1002Den 2528 32 2 := @join r1002Packed 1002 r1002Den 2528 16 16 1 1 r1002G158 r1002G159
private theorem r1002S2560N32 : Budget r1002Packed 1002 r1002Den 2560 32 2 := @join r1002Packed 1002 r1002Den 2560 16 16 1 1 r1002G160 r1002G161
private theorem r1002S2592N32 : Budget r1002Packed 1002 r1002Den 2592 32 2 := @join r1002Packed 1002 r1002Den 2592 16 16 1 1 r1002G162 r1002G163
private theorem r1002S2624N32 : Budget r1002Packed 1002 r1002Den 2624 32 2 := @join r1002Packed 1002 r1002Den 2624 16 16 1 1 r1002G164 r1002G165
private theorem r1002S2656N32 : Budget r1002Packed 1002 r1002Den 2656 32 2 := @join r1002Packed 1002 r1002Den 2656 16 16 1 1 r1002G166 r1002G167
private theorem r1002S2688N20 : Budget r1002Packed 1002 r1002Den 2688 20 1 := @join r1002Packed 1002 r1002Den 2688 16 4 1 0 r1002G168 r1002G169
private theorem r1002S2304N64 : Budget r1002Packed 1002 r1002Den 2304 64 6 := @join r1002Packed 1002 r1002Den 2304 32 32 4 2 r1002S2304N32 r1002S2336N32
private theorem r1002S2368N64 : Budget r1002Packed 1002 r1002Den 2368 64 4 := @join r1002Packed 1002 r1002Den 2368 32 32 2 2 r1002S2368N32 r1002S2400N32
private theorem r1002S2432N64 : Budget r1002Packed 1002 r1002Den 2432 64 4 := @join r1002Packed 1002 r1002Den 2432 32 32 2 2 r1002S2432N32 r1002S2464N32
private theorem r1002S2496N64 : Budget r1002Packed 1002 r1002Den 2496 64 4 := @join r1002Packed 1002 r1002Den 2496 32 32 2 2 r1002S2496N32 r1002S2528N32
private theorem r1002S2560N64 : Budget r1002Packed 1002 r1002Den 2560 64 4 := @join r1002Packed 1002 r1002Den 2560 32 32 2 2 r1002S2560N32 r1002S2592N32
private theorem r1002S2624N64 : Budget r1002Packed 1002 r1002Den 2624 64 4 := @join r1002Packed 1002 r1002Den 2624 32 32 2 2 r1002S2624N32 r1002S2656N32
private theorem r1002S2304N128 : Budget r1002Packed 1002 r1002Den 2304 128 10 := @join r1002Packed 1002 r1002Den 2304 64 64 6 4 r1002S2304N64 r1002S2368N64
private theorem r1002S2432N128 : Budget r1002Packed 1002 r1002Den 2432 128 8 := @join r1002Packed 1002 r1002Den 2432 64 64 4 4 r1002S2432N64 r1002S2496N64
private theorem r1002S2560N128 : Budget r1002Packed 1002 r1002Den 2560 128 8 := @join r1002Packed 1002 r1002Den 2560 64 64 4 4 r1002S2560N64 r1002S2624N64
private theorem r1002S2304N256 : Budget r1002Packed 1002 r1002Den 2304 256 18 := @join r1002Packed 1002 r1002Den 2304 128 128 10 8 r1002S2304N128 r1002S2432N128
private theorem r1002S2560N148 : Budget r1002Packed 1002 r1002Den 2560 148 9 := @join r1002Packed 1002 r1002Den 2560 128 20 8 1 r1002S2560N128 r1002S2688N20
private theorem r1002S2304N404 : Budget r1002Packed 1002 r1002Den 2304 404 27 := @join r1002Packed 1002 r1002Den 2304 256 148 18 9 r1002S2304N256 r1002S2560N148
theorem r1002Part3 : Budget r1002Packed 1002 r1002Den 2304 404 27 := r1002S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
