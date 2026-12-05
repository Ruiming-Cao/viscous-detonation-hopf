import Round2uBatch1584Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1584G144 : Budget r1584Packed 1584 r1584Den 2304 16 1 := by decide +kernel
private theorem r1584G145 : Budget r1584Packed 1584 r1584Den 2320 16 1 := by decide +kernel
private theorem r1584G146 : Budget r1584Packed 1584 r1584Den 2336 16 1 := by decide +kernel
private theorem r1584G147 : Budget r1584Packed 1584 r1584Den 2352 16 1 := by decide +kernel
private theorem r1584G148 : Budget r1584Packed 1584 r1584Den 2368 16 1 := by decide +kernel
private theorem r1584G149 : Budget r1584Packed 1584 r1584Den 2384 16 1 := by decide +kernel
private theorem r1584G150 : Budget r1584Packed 1584 r1584Den 2400 16 1 := by decide +kernel
private theorem r1584G151 : Budget r1584Packed 1584 r1584Den 2416 16 1 := by decide +kernel
private theorem r1584G152 : Budget r1584Packed 1584 r1584Den 2432 16 1 := by decide +kernel
private theorem r1584G153 : Budget r1584Packed 1584 r1584Den 2448 16 1 := by decide +kernel
private theorem r1584G154 : Budget r1584Packed 1584 r1584Den 2464 16 1 := by decide +kernel
private theorem r1584G155 : Budget r1584Packed 1584 r1584Den 2480 16 1 := by decide +kernel
private theorem r1584G156 : Budget r1584Packed 1584 r1584Den 2496 16 1 := by decide +kernel
private theorem r1584G157 : Budget r1584Packed 1584 r1584Den 2512 16 1 := by decide +kernel
private theorem r1584G158 : Budget r1584Packed 1584 r1584Den 2528 16 1 := by decide +kernel
private theorem r1584G159 : Budget r1584Packed 1584 r1584Den 2544 16 1 := by decide +kernel
private theorem r1584G160 : Budget r1584Packed 1584 r1584Den 2560 16 1 := by decide +kernel
private theorem r1584G161 : Budget r1584Packed 1584 r1584Den 2576 16 1 := by decide +kernel
private theorem r1584G162 : Budget r1584Packed 1584 r1584Den 2592 16 1 := by decide +kernel
private theorem r1584G163 : Budget r1584Packed 1584 r1584Den 2608 16 1 := by decide +kernel
private theorem r1584G164 : Budget r1584Packed 1584 r1584Den 2624 16 1 := by decide +kernel
private theorem r1584G165 : Budget r1584Packed 1584 r1584Den 2640 16 1 := by decide +kernel
private theorem r1584G166 : Budget r1584Packed 1584 r1584Den 2656 16 1 := by decide +kernel
private theorem r1584G167 : Budget r1584Packed 1584 r1584Den 2672 16 1 := by decide +kernel
private theorem r1584G168 : Budget r1584Packed 1584 r1584Den 2688 16 1 := by decide +kernel
private theorem r1584G169 : Budget r1584Packed 1584 r1584Den 2704 4 0 := by decide +kernel
private theorem r1584S2304N32 : Budget r1584Packed 1584 r1584Den 2304 32 2 := @join r1584Packed 1584 r1584Den 2304 16 16 1 1 r1584G144 r1584G145
private theorem r1584S2336N32 : Budget r1584Packed 1584 r1584Den 2336 32 2 := @join r1584Packed 1584 r1584Den 2336 16 16 1 1 r1584G146 r1584G147
private theorem r1584S2368N32 : Budget r1584Packed 1584 r1584Den 2368 32 2 := @join r1584Packed 1584 r1584Den 2368 16 16 1 1 r1584G148 r1584G149
private theorem r1584S2400N32 : Budget r1584Packed 1584 r1584Den 2400 32 2 := @join r1584Packed 1584 r1584Den 2400 16 16 1 1 r1584G150 r1584G151
private theorem r1584S2432N32 : Budget r1584Packed 1584 r1584Den 2432 32 2 := @join r1584Packed 1584 r1584Den 2432 16 16 1 1 r1584G152 r1584G153
private theorem r1584S2464N32 : Budget r1584Packed 1584 r1584Den 2464 32 2 := @join r1584Packed 1584 r1584Den 2464 16 16 1 1 r1584G154 r1584G155
private theorem r1584S2496N32 : Budget r1584Packed 1584 r1584Den 2496 32 2 := @join r1584Packed 1584 r1584Den 2496 16 16 1 1 r1584G156 r1584G157
private theorem r1584S2528N32 : Budget r1584Packed 1584 r1584Den 2528 32 2 := @join r1584Packed 1584 r1584Den 2528 16 16 1 1 r1584G158 r1584G159
private theorem r1584S2560N32 : Budget r1584Packed 1584 r1584Den 2560 32 2 := @join r1584Packed 1584 r1584Den 2560 16 16 1 1 r1584G160 r1584G161
private theorem r1584S2592N32 : Budget r1584Packed 1584 r1584Den 2592 32 2 := @join r1584Packed 1584 r1584Den 2592 16 16 1 1 r1584G162 r1584G163
private theorem r1584S2624N32 : Budget r1584Packed 1584 r1584Den 2624 32 2 := @join r1584Packed 1584 r1584Den 2624 16 16 1 1 r1584G164 r1584G165
private theorem r1584S2656N32 : Budget r1584Packed 1584 r1584Den 2656 32 2 := @join r1584Packed 1584 r1584Den 2656 16 16 1 1 r1584G166 r1584G167
private theorem r1584S2688N20 : Budget r1584Packed 1584 r1584Den 2688 20 1 := @join r1584Packed 1584 r1584Den 2688 16 4 1 0 r1584G168 r1584G169
private theorem r1584S2304N64 : Budget r1584Packed 1584 r1584Den 2304 64 4 := @join r1584Packed 1584 r1584Den 2304 32 32 2 2 r1584S2304N32 r1584S2336N32
private theorem r1584S2368N64 : Budget r1584Packed 1584 r1584Den 2368 64 4 := @join r1584Packed 1584 r1584Den 2368 32 32 2 2 r1584S2368N32 r1584S2400N32
private theorem r1584S2432N64 : Budget r1584Packed 1584 r1584Den 2432 64 4 := @join r1584Packed 1584 r1584Den 2432 32 32 2 2 r1584S2432N32 r1584S2464N32
private theorem r1584S2496N64 : Budget r1584Packed 1584 r1584Den 2496 64 4 := @join r1584Packed 1584 r1584Den 2496 32 32 2 2 r1584S2496N32 r1584S2528N32
private theorem r1584S2560N64 : Budget r1584Packed 1584 r1584Den 2560 64 4 := @join r1584Packed 1584 r1584Den 2560 32 32 2 2 r1584S2560N32 r1584S2592N32
private theorem r1584S2624N64 : Budget r1584Packed 1584 r1584Den 2624 64 4 := @join r1584Packed 1584 r1584Den 2624 32 32 2 2 r1584S2624N32 r1584S2656N32
private theorem r1584S2304N128 : Budget r1584Packed 1584 r1584Den 2304 128 8 := @join r1584Packed 1584 r1584Den 2304 64 64 4 4 r1584S2304N64 r1584S2368N64
private theorem r1584S2432N128 : Budget r1584Packed 1584 r1584Den 2432 128 8 := @join r1584Packed 1584 r1584Den 2432 64 64 4 4 r1584S2432N64 r1584S2496N64
private theorem r1584S2560N128 : Budget r1584Packed 1584 r1584Den 2560 128 8 := @join r1584Packed 1584 r1584Den 2560 64 64 4 4 r1584S2560N64 r1584S2624N64
private theorem r1584S2304N256 : Budget r1584Packed 1584 r1584Den 2304 256 16 := @join r1584Packed 1584 r1584Den 2304 128 128 8 8 r1584S2304N128 r1584S2432N128
private theorem r1584S2560N148 : Budget r1584Packed 1584 r1584Den 2560 148 9 := @join r1584Packed 1584 r1584Den 2560 128 20 8 1 r1584S2560N128 r1584S2688N20
private theorem r1584S2304N404 : Budget r1584Packed 1584 r1584Den 2304 404 25 := @join r1584Packed 1584 r1584Den 2304 256 148 16 9 r1584S2304N256 r1584S2560N148
theorem r1584Part3 : Budget r1584Packed 1584 r1584Den 2304 404 25 := r1584S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
