import Round2uBatch2009Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2009G144 : Budget r2009Packed 2009 r2009Den 2304 16 1 := by decide +kernel
private theorem r2009G145 : Budget r2009Packed 2009 r2009Den 2320 16 1 := by decide +kernel
private theorem r2009G146 : Budget r2009Packed 2009 r2009Den 2336 16 1 := by decide +kernel
private theorem r2009G147 : Budget r2009Packed 2009 r2009Den 2352 16 1 := by decide +kernel
private theorem r2009G148 : Budget r2009Packed 2009 r2009Den 2368 16 1 := by decide +kernel
private theorem r2009G149 : Budget r2009Packed 2009 r2009Den 2384 16 1 := by decide +kernel
private theorem r2009G150 : Budget r2009Packed 2009 r2009Den 2400 16 1 := by decide +kernel
private theorem r2009G151 : Budget r2009Packed 2009 r2009Den 2416 16 1 := by decide +kernel
private theorem r2009G152 : Budget r2009Packed 2009 r2009Den 2432 16 1 := by decide +kernel
private theorem r2009G153 : Budget r2009Packed 2009 r2009Den 2448 16 1 := by decide +kernel
private theorem r2009G154 : Budget r2009Packed 2009 r2009Den 2464 16 1 := by decide +kernel
private theorem r2009G155 : Budget r2009Packed 2009 r2009Den 2480 16 1 := by decide +kernel
private theorem r2009G156 : Budget r2009Packed 2009 r2009Den 2496 16 1 := by decide +kernel
private theorem r2009G157 : Budget r2009Packed 2009 r2009Den 2512 16 1 := by decide +kernel
private theorem r2009G158 : Budget r2009Packed 2009 r2009Den 2528 16 1 := by decide +kernel
private theorem r2009G159 : Budget r2009Packed 2009 r2009Den 2544 16 1 := by decide +kernel
private theorem r2009G160 : Budget r2009Packed 2009 r2009Den 2560 16 1 := by decide +kernel
private theorem r2009G161 : Budget r2009Packed 2009 r2009Den 2576 16 1 := by decide +kernel
private theorem r2009G162 : Budget r2009Packed 2009 r2009Den 2592 16 1 := by decide +kernel
private theorem r2009G163 : Budget r2009Packed 2009 r2009Den 2608 16 1 := by decide +kernel
private theorem r2009G164 : Budget r2009Packed 2009 r2009Den 2624 16 1 := by decide +kernel
private theorem r2009G165 : Budget r2009Packed 2009 r2009Den 2640 16 1 := by decide +kernel
private theorem r2009G166 : Budget r2009Packed 2009 r2009Den 2656 16 1 := by decide +kernel
private theorem r2009G167 : Budget r2009Packed 2009 r2009Den 2672 16 1 := by decide +kernel
private theorem r2009G168 : Budget r2009Packed 2009 r2009Den 2688 16 1 := by decide +kernel
private theorem r2009G169 : Budget r2009Packed 2009 r2009Den 2704 4 0 := by decide +kernel
private theorem r2009S2304N32 : Budget r2009Packed 2009 r2009Den 2304 32 2 := @join r2009Packed 2009 r2009Den 2304 16 16 1 1 r2009G144 r2009G145
private theorem r2009S2336N32 : Budget r2009Packed 2009 r2009Den 2336 32 2 := @join r2009Packed 2009 r2009Den 2336 16 16 1 1 r2009G146 r2009G147
private theorem r2009S2368N32 : Budget r2009Packed 2009 r2009Den 2368 32 2 := @join r2009Packed 2009 r2009Den 2368 16 16 1 1 r2009G148 r2009G149
private theorem r2009S2400N32 : Budget r2009Packed 2009 r2009Den 2400 32 2 := @join r2009Packed 2009 r2009Den 2400 16 16 1 1 r2009G150 r2009G151
private theorem r2009S2432N32 : Budget r2009Packed 2009 r2009Den 2432 32 2 := @join r2009Packed 2009 r2009Den 2432 16 16 1 1 r2009G152 r2009G153
private theorem r2009S2464N32 : Budget r2009Packed 2009 r2009Den 2464 32 2 := @join r2009Packed 2009 r2009Den 2464 16 16 1 1 r2009G154 r2009G155
private theorem r2009S2496N32 : Budget r2009Packed 2009 r2009Den 2496 32 2 := @join r2009Packed 2009 r2009Den 2496 16 16 1 1 r2009G156 r2009G157
private theorem r2009S2528N32 : Budget r2009Packed 2009 r2009Den 2528 32 2 := @join r2009Packed 2009 r2009Den 2528 16 16 1 1 r2009G158 r2009G159
private theorem r2009S2560N32 : Budget r2009Packed 2009 r2009Den 2560 32 2 := @join r2009Packed 2009 r2009Den 2560 16 16 1 1 r2009G160 r2009G161
private theorem r2009S2592N32 : Budget r2009Packed 2009 r2009Den 2592 32 2 := @join r2009Packed 2009 r2009Den 2592 16 16 1 1 r2009G162 r2009G163
private theorem r2009S2624N32 : Budget r2009Packed 2009 r2009Den 2624 32 2 := @join r2009Packed 2009 r2009Den 2624 16 16 1 1 r2009G164 r2009G165
private theorem r2009S2656N32 : Budget r2009Packed 2009 r2009Den 2656 32 2 := @join r2009Packed 2009 r2009Den 2656 16 16 1 1 r2009G166 r2009G167
private theorem r2009S2688N20 : Budget r2009Packed 2009 r2009Den 2688 20 1 := @join r2009Packed 2009 r2009Den 2688 16 4 1 0 r2009G168 r2009G169
private theorem r2009S2304N64 : Budget r2009Packed 2009 r2009Den 2304 64 4 := @join r2009Packed 2009 r2009Den 2304 32 32 2 2 r2009S2304N32 r2009S2336N32
private theorem r2009S2368N64 : Budget r2009Packed 2009 r2009Den 2368 64 4 := @join r2009Packed 2009 r2009Den 2368 32 32 2 2 r2009S2368N32 r2009S2400N32
private theorem r2009S2432N64 : Budget r2009Packed 2009 r2009Den 2432 64 4 := @join r2009Packed 2009 r2009Den 2432 32 32 2 2 r2009S2432N32 r2009S2464N32
private theorem r2009S2496N64 : Budget r2009Packed 2009 r2009Den 2496 64 4 := @join r2009Packed 2009 r2009Den 2496 32 32 2 2 r2009S2496N32 r2009S2528N32
private theorem r2009S2560N64 : Budget r2009Packed 2009 r2009Den 2560 64 4 := @join r2009Packed 2009 r2009Den 2560 32 32 2 2 r2009S2560N32 r2009S2592N32
private theorem r2009S2624N64 : Budget r2009Packed 2009 r2009Den 2624 64 4 := @join r2009Packed 2009 r2009Den 2624 32 32 2 2 r2009S2624N32 r2009S2656N32
private theorem r2009S2304N128 : Budget r2009Packed 2009 r2009Den 2304 128 8 := @join r2009Packed 2009 r2009Den 2304 64 64 4 4 r2009S2304N64 r2009S2368N64
private theorem r2009S2432N128 : Budget r2009Packed 2009 r2009Den 2432 128 8 := @join r2009Packed 2009 r2009Den 2432 64 64 4 4 r2009S2432N64 r2009S2496N64
private theorem r2009S2560N128 : Budget r2009Packed 2009 r2009Den 2560 128 8 := @join r2009Packed 2009 r2009Den 2560 64 64 4 4 r2009S2560N64 r2009S2624N64
private theorem r2009S2304N256 : Budget r2009Packed 2009 r2009Den 2304 256 16 := @join r2009Packed 2009 r2009Den 2304 128 128 8 8 r2009S2304N128 r2009S2432N128
private theorem r2009S2560N148 : Budget r2009Packed 2009 r2009Den 2560 148 9 := @join r2009Packed 2009 r2009Den 2560 128 20 8 1 r2009S2560N128 r2009S2688N20
private theorem r2009S2304N404 : Budget r2009Packed 2009 r2009Den 2304 404 25 := @join r2009Packed 2009 r2009Den 2304 256 148 16 9 r2009S2304N256 r2009S2560N148
theorem r2009Part3 : Budget r2009Packed 2009 r2009Den 2304 404 25 := r2009S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
