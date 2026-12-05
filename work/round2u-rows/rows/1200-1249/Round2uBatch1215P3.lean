import Round2uBatch1215Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1215G144 : Budget r1215Packed 1215 r1215Den 2304 16 1 := by decide +kernel
private theorem r1215G145 : Budget r1215Packed 1215 r1215Den 2320 16 1 := by decide +kernel
private theorem r1215G146 : Budget r1215Packed 1215 r1215Den 2336 16 1 := by decide +kernel
private theorem r1215G147 : Budget r1215Packed 1215 r1215Den 2352 16 1 := by decide +kernel
private theorem r1215G148 : Budget r1215Packed 1215 r1215Den 2368 16 1 := by decide +kernel
private theorem r1215G149 : Budget r1215Packed 1215 r1215Den 2384 16 1 := by decide +kernel
private theorem r1215G150 : Budget r1215Packed 1215 r1215Den 2400 16 1 := by decide +kernel
private theorem r1215G151 : Budget r1215Packed 1215 r1215Den 2416 16 1 := by decide +kernel
private theorem r1215G152 : Budget r1215Packed 1215 r1215Den 2432 16 1 := by decide +kernel
private theorem r1215G153 : Budget r1215Packed 1215 r1215Den 2448 16 1 := by decide +kernel
private theorem r1215G154 : Budget r1215Packed 1215 r1215Den 2464 16 1 := by decide +kernel
private theorem r1215G155 : Budget r1215Packed 1215 r1215Den 2480 16 1 := by decide +kernel
private theorem r1215G156 : Budget r1215Packed 1215 r1215Den 2496 16 1 := by decide +kernel
private theorem r1215G157 : Budget r1215Packed 1215 r1215Den 2512 16 1 := by decide +kernel
private theorem r1215G158 : Budget r1215Packed 1215 r1215Den 2528 16 1 := by decide +kernel
private theorem r1215G159 : Budget r1215Packed 1215 r1215Den 2544 16 1 := by decide +kernel
private theorem r1215G160 : Budget r1215Packed 1215 r1215Den 2560 16 1 := by decide +kernel
private theorem r1215G161 : Budget r1215Packed 1215 r1215Den 2576 16 1 := by decide +kernel
private theorem r1215G162 : Budget r1215Packed 1215 r1215Den 2592 16 1 := by decide +kernel
private theorem r1215G163 : Budget r1215Packed 1215 r1215Den 2608 16 1 := by decide +kernel
private theorem r1215G164 : Budget r1215Packed 1215 r1215Den 2624 16 1 := by decide +kernel
private theorem r1215G165 : Budget r1215Packed 1215 r1215Den 2640 16 1 := by decide +kernel
private theorem r1215G166 : Budget r1215Packed 1215 r1215Den 2656 16 1 := by decide +kernel
private theorem r1215G167 : Budget r1215Packed 1215 r1215Den 2672 16 1 := by decide +kernel
private theorem r1215G168 : Budget r1215Packed 1215 r1215Den 2688 16 1 := by decide +kernel
private theorem r1215G169 : Budget r1215Packed 1215 r1215Den 2704 4 0 := by decide +kernel
private theorem r1215S2304N32 : Budget r1215Packed 1215 r1215Den 2304 32 2 := @join r1215Packed 1215 r1215Den 2304 16 16 1 1 r1215G144 r1215G145
private theorem r1215S2336N32 : Budget r1215Packed 1215 r1215Den 2336 32 2 := @join r1215Packed 1215 r1215Den 2336 16 16 1 1 r1215G146 r1215G147
private theorem r1215S2368N32 : Budget r1215Packed 1215 r1215Den 2368 32 2 := @join r1215Packed 1215 r1215Den 2368 16 16 1 1 r1215G148 r1215G149
private theorem r1215S2400N32 : Budget r1215Packed 1215 r1215Den 2400 32 2 := @join r1215Packed 1215 r1215Den 2400 16 16 1 1 r1215G150 r1215G151
private theorem r1215S2432N32 : Budget r1215Packed 1215 r1215Den 2432 32 2 := @join r1215Packed 1215 r1215Den 2432 16 16 1 1 r1215G152 r1215G153
private theorem r1215S2464N32 : Budget r1215Packed 1215 r1215Den 2464 32 2 := @join r1215Packed 1215 r1215Den 2464 16 16 1 1 r1215G154 r1215G155
private theorem r1215S2496N32 : Budget r1215Packed 1215 r1215Den 2496 32 2 := @join r1215Packed 1215 r1215Den 2496 16 16 1 1 r1215G156 r1215G157
private theorem r1215S2528N32 : Budget r1215Packed 1215 r1215Den 2528 32 2 := @join r1215Packed 1215 r1215Den 2528 16 16 1 1 r1215G158 r1215G159
private theorem r1215S2560N32 : Budget r1215Packed 1215 r1215Den 2560 32 2 := @join r1215Packed 1215 r1215Den 2560 16 16 1 1 r1215G160 r1215G161
private theorem r1215S2592N32 : Budget r1215Packed 1215 r1215Den 2592 32 2 := @join r1215Packed 1215 r1215Den 2592 16 16 1 1 r1215G162 r1215G163
private theorem r1215S2624N32 : Budget r1215Packed 1215 r1215Den 2624 32 2 := @join r1215Packed 1215 r1215Den 2624 16 16 1 1 r1215G164 r1215G165
private theorem r1215S2656N32 : Budget r1215Packed 1215 r1215Den 2656 32 2 := @join r1215Packed 1215 r1215Den 2656 16 16 1 1 r1215G166 r1215G167
private theorem r1215S2688N20 : Budget r1215Packed 1215 r1215Den 2688 20 1 := @join r1215Packed 1215 r1215Den 2688 16 4 1 0 r1215G168 r1215G169
private theorem r1215S2304N64 : Budget r1215Packed 1215 r1215Den 2304 64 4 := @join r1215Packed 1215 r1215Den 2304 32 32 2 2 r1215S2304N32 r1215S2336N32
private theorem r1215S2368N64 : Budget r1215Packed 1215 r1215Den 2368 64 4 := @join r1215Packed 1215 r1215Den 2368 32 32 2 2 r1215S2368N32 r1215S2400N32
private theorem r1215S2432N64 : Budget r1215Packed 1215 r1215Den 2432 64 4 := @join r1215Packed 1215 r1215Den 2432 32 32 2 2 r1215S2432N32 r1215S2464N32
private theorem r1215S2496N64 : Budget r1215Packed 1215 r1215Den 2496 64 4 := @join r1215Packed 1215 r1215Den 2496 32 32 2 2 r1215S2496N32 r1215S2528N32
private theorem r1215S2560N64 : Budget r1215Packed 1215 r1215Den 2560 64 4 := @join r1215Packed 1215 r1215Den 2560 32 32 2 2 r1215S2560N32 r1215S2592N32
private theorem r1215S2624N64 : Budget r1215Packed 1215 r1215Den 2624 64 4 := @join r1215Packed 1215 r1215Den 2624 32 32 2 2 r1215S2624N32 r1215S2656N32
private theorem r1215S2304N128 : Budget r1215Packed 1215 r1215Den 2304 128 8 := @join r1215Packed 1215 r1215Den 2304 64 64 4 4 r1215S2304N64 r1215S2368N64
private theorem r1215S2432N128 : Budget r1215Packed 1215 r1215Den 2432 128 8 := @join r1215Packed 1215 r1215Den 2432 64 64 4 4 r1215S2432N64 r1215S2496N64
private theorem r1215S2560N128 : Budget r1215Packed 1215 r1215Den 2560 128 8 := @join r1215Packed 1215 r1215Den 2560 64 64 4 4 r1215S2560N64 r1215S2624N64
private theorem r1215S2304N256 : Budget r1215Packed 1215 r1215Den 2304 256 16 := @join r1215Packed 1215 r1215Den 2304 128 128 8 8 r1215S2304N128 r1215S2432N128
private theorem r1215S2560N148 : Budget r1215Packed 1215 r1215Den 2560 148 9 := @join r1215Packed 1215 r1215Den 2560 128 20 8 1 r1215S2560N128 r1215S2688N20
private theorem r1215S2304N404 : Budget r1215Packed 1215 r1215Den 2304 404 25 := @join r1215Packed 1215 r1215Den 2304 256 148 16 9 r1215S2304N256 r1215S2560N148
theorem r1215Part3 : Budget r1215Packed 1215 r1215Den 2304 404 25 := r1215S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
