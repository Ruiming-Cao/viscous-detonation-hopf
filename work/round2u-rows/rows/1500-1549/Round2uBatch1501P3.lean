import Round2uBatch1501Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1501G144 : Budget r1501Packed 1501 r1501Den 2304 16 1 := by decide +kernel
private theorem r1501G145 : Budget r1501Packed 1501 r1501Den 2320 16 1 := by decide +kernel
private theorem r1501G146 : Budget r1501Packed 1501 r1501Den 2336 16 1 := by decide +kernel
private theorem r1501G147 : Budget r1501Packed 1501 r1501Den 2352 16 1 := by decide +kernel
private theorem r1501G148 : Budget r1501Packed 1501 r1501Den 2368 16 1 := by decide +kernel
private theorem r1501G149 : Budget r1501Packed 1501 r1501Den 2384 16 1 := by decide +kernel
private theorem r1501G150 : Budget r1501Packed 1501 r1501Den 2400 16 1 := by decide +kernel
private theorem r1501G151 : Budget r1501Packed 1501 r1501Den 2416 16 1 := by decide +kernel
private theorem r1501G152 : Budget r1501Packed 1501 r1501Den 2432 16 1 := by decide +kernel
private theorem r1501G153 : Budget r1501Packed 1501 r1501Den 2448 16 1 := by decide +kernel
private theorem r1501G154 : Budget r1501Packed 1501 r1501Den 2464 16 1 := by decide +kernel
private theorem r1501G155 : Budget r1501Packed 1501 r1501Den 2480 16 1 := by decide +kernel
private theorem r1501G156 : Budget r1501Packed 1501 r1501Den 2496 16 1 := by decide +kernel
private theorem r1501G157 : Budget r1501Packed 1501 r1501Den 2512 16 1 := by decide +kernel
private theorem r1501G158 : Budget r1501Packed 1501 r1501Den 2528 16 1 := by decide +kernel
private theorem r1501G159 : Budget r1501Packed 1501 r1501Den 2544 16 1 := by decide +kernel
private theorem r1501G160 : Budget r1501Packed 1501 r1501Den 2560 16 1 := by decide +kernel
private theorem r1501G161 : Budget r1501Packed 1501 r1501Den 2576 16 1 := by decide +kernel
private theorem r1501G162 : Budget r1501Packed 1501 r1501Den 2592 16 1 := by decide +kernel
private theorem r1501G163 : Budget r1501Packed 1501 r1501Den 2608 16 1 := by decide +kernel
private theorem r1501G164 : Budget r1501Packed 1501 r1501Den 2624 16 1 := by decide +kernel
private theorem r1501G165 : Budget r1501Packed 1501 r1501Den 2640 16 1 := by decide +kernel
private theorem r1501G166 : Budget r1501Packed 1501 r1501Den 2656 16 1 := by decide +kernel
private theorem r1501G167 : Budget r1501Packed 1501 r1501Den 2672 16 1 := by decide +kernel
private theorem r1501G168 : Budget r1501Packed 1501 r1501Den 2688 16 1 := by decide +kernel
private theorem r1501G169 : Budget r1501Packed 1501 r1501Den 2704 4 0 := by decide +kernel
private theorem r1501S2304N32 : Budget r1501Packed 1501 r1501Den 2304 32 2 := @join r1501Packed 1501 r1501Den 2304 16 16 1 1 r1501G144 r1501G145
private theorem r1501S2336N32 : Budget r1501Packed 1501 r1501Den 2336 32 2 := @join r1501Packed 1501 r1501Den 2336 16 16 1 1 r1501G146 r1501G147
private theorem r1501S2368N32 : Budget r1501Packed 1501 r1501Den 2368 32 2 := @join r1501Packed 1501 r1501Den 2368 16 16 1 1 r1501G148 r1501G149
private theorem r1501S2400N32 : Budget r1501Packed 1501 r1501Den 2400 32 2 := @join r1501Packed 1501 r1501Den 2400 16 16 1 1 r1501G150 r1501G151
private theorem r1501S2432N32 : Budget r1501Packed 1501 r1501Den 2432 32 2 := @join r1501Packed 1501 r1501Den 2432 16 16 1 1 r1501G152 r1501G153
private theorem r1501S2464N32 : Budget r1501Packed 1501 r1501Den 2464 32 2 := @join r1501Packed 1501 r1501Den 2464 16 16 1 1 r1501G154 r1501G155
private theorem r1501S2496N32 : Budget r1501Packed 1501 r1501Den 2496 32 2 := @join r1501Packed 1501 r1501Den 2496 16 16 1 1 r1501G156 r1501G157
private theorem r1501S2528N32 : Budget r1501Packed 1501 r1501Den 2528 32 2 := @join r1501Packed 1501 r1501Den 2528 16 16 1 1 r1501G158 r1501G159
private theorem r1501S2560N32 : Budget r1501Packed 1501 r1501Den 2560 32 2 := @join r1501Packed 1501 r1501Den 2560 16 16 1 1 r1501G160 r1501G161
private theorem r1501S2592N32 : Budget r1501Packed 1501 r1501Den 2592 32 2 := @join r1501Packed 1501 r1501Den 2592 16 16 1 1 r1501G162 r1501G163
private theorem r1501S2624N32 : Budget r1501Packed 1501 r1501Den 2624 32 2 := @join r1501Packed 1501 r1501Den 2624 16 16 1 1 r1501G164 r1501G165
private theorem r1501S2656N32 : Budget r1501Packed 1501 r1501Den 2656 32 2 := @join r1501Packed 1501 r1501Den 2656 16 16 1 1 r1501G166 r1501G167
private theorem r1501S2688N20 : Budget r1501Packed 1501 r1501Den 2688 20 1 := @join r1501Packed 1501 r1501Den 2688 16 4 1 0 r1501G168 r1501G169
private theorem r1501S2304N64 : Budget r1501Packed 1501 r1501Den 2304 64 4 := @join r1501Packed 1501 r1501Den 2304 32 32 2 2 r1501S2304N32 r1501S2336N32
private theorem r1501S2368N64 : Budget r1501Packed 1501 r1501Den 2368 64 4 := @join r1501Packed 1501 r1501Den 2368 32 32 2 2 r1501S2368N32 r1501S2400N32
private theorem r1501S2432N64 : Budget r1501Packed 1501 r1501Den 2432 64 4 := @join r1501Packed 1501 r1501Den 2432 32 32 2 2 r1501S2432N32 r1501S2464N32
private theorem r1501S2496N64 : Budget r1501Packed 1501 r1501Den 2496 64 4 := @join r1501Packed 1501 r1501Den 2496 32 32 2 2 r1501S2496N32 r1501S2528N32
private theorem r1501S2560N64 : Budget r1501Packed 1501 r1501Den 2560 64 4 := @join r1501Packed 1501 r1501Den 2560 32 32 2 2 r1501S2560N32 r1501S2592N32
private theorem r1501S2624N64 : Budget r1501Packed 1501 r1501Den 2624 64 4 := @join r1501Packed 1501 r1501Den 2624 32 32 2 2 r1501S2624N32 r1501S2656N32
private theorem r1501S2304N128 : Budget r1501Packed 1501 r1501Den 2304 128 8 := @join r1501Packed 1501 r1501Den 2304 64 64 4 4 r1501S2304N64 r1501S2368N64
private theorem r1501S2432N128 : Budget r1501Packed 1501 r1501Den 2432 128 8 := @join r1501Packed 1501 r1501Den 2432 64 64 4 4 r1501S2432N64 r1501S2496N64
private theorem r1501S2560N128 : Budget r1501Packed 1501 r1501Den 2560 128 8 := @join r1501Packed 1501 r1501Den 2560 64 64 4 4 r1501S2560N64 r1501S2624N64
private theorem r1501S2304N256 : Budget r1501Packed 1501 r1501Den 2304 256 16 := @join r1501Packed 1501 r1501Den 2304 128 128 8 8 r1501S2304N128 r1501S2432N128
private theorem r1501S2560N148 : Budget r1501Packed 1501 r1501Den 2560 148 9 := @join r1501Packed 1501 r1501Den 2560 128 20 8 1 r1501S2560N128 r1501S2688N20
private theorem r1501S2304N404 : Budget r1501Packed 1501 r1501Den 2304 404 25 := @join r1501Packed 1501 r1501Den 2304 256 148 16 9 r1501S2304N256 r1501S2560N148
theorem r1501Part3 : Budget r1501Packed 1501 r1501Den 2304 404 25 := r1501S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
