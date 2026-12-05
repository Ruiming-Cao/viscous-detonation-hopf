import Round2uBatch1171Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1171G144 : Budget r1171Packed 1171 r1171Den 2304 16 1 := by decide +kernel
private theorem r1171G145 : Budget r1171Packed 1171 r1171Den 2320 16 1 := by decide +kernel
private theorem r1171G146 : Budget r1171Packed 1171 r1171Den 2336 16 1 := by decide +kernel
private theorem r1171G147 : Budget r1171Packed 1171 r1171Den 2352 16 1 := by decide +kernel
private theorem r1171G148 : Budget r1171Packed 1171 r1171Den 2368 16 1 := by decide +kernel
private theorem r1171G149 : Budget r1171Packed 1171 r1171Den 2384 16 1 := by decide +kernel
private theorem r1171G150 : Budget r1171Packed 1171 r1171Den 2400 16 1 := by decide +kernel
private theorem r1171G151 : Budget r1171Packed 1171 r1171Den 2416 16 1 := by decide +kernel
private theorem r1171G152 : Budget r1171Packed 1171 r1171Den 2432 16 1 := by decide +kernel
private theorem r1171G153 : Budget r1171Packed 1171 r1171Den 2448 16 1 := by decide +kernel
private theorem r1171G154 : Budget r1171Packed 1171 r1171Den 2464 16 1 := by decide +kernel
private theorem r1171G155 : Budget r1171Packed 1171 r1171Den 2480 16 1 := by decide +kernel
private theorem r1171G156 : Budget r1171Packed 1171 r1171Den 2496 16 1 := by decide +kernel
private theorem r1171G157 : Budget r1171Packed 1171 r1171Den 2512 16 1 := by decide +kernel
private theorem r1171G158 : Budget r1171Packed 1171 r1171Den 2528 16 1 := by decide +kernel
private theorem r1171G159 : Budget r1171Packed 1171 r1171Den 2544 16 1 := by decide +kernel
private theorem r1171G160 : Budget r1171Packed 1171 r1171Den 2560 16 1 := by decide +kernel
private theorem r1171G161 : Budget r1171Packed 1171 r1171Den 2576 16 1 := by decide +kernel
private theorem r1171G162 : Budget r1171Packed 1171 r1171Den 2592 16 1 := by decide +kernel
private theorem r1171G163 : Budget r1171Packed 1171 r1171Den 2608 16 1 := by decide +kernel
private theorem r1171G164 : Budget r1171Packed 1171 r1171Den 2624 16 1 := by decide +kernel
private theorem r1171G165 : Budget r1171Packed 1171 r1171Den 2640 16 1 := by decide +kernel
private theorem r1171G166 : Budget r1171Packed 1171 r1171Den 2656 16 1 := by decide +kernel
private theorem r1171G167 : Budget r1171Packed 1171 r1171Den 2672 16 1 := by decide +kernel
private theorem r1171G168 : Budget r1171Packed 1171 r1171Den 2688 16 1 := by decide +kernel
private theorem r1171G169 : Budget r1171Packed 1171 r1171Den 2704 4 0 := by decide +kernel
private theorem r1171S2304N32 : Budget r1171Packed 1171 r1171Den 2304 32 2 := @join r1171Packed 1171 r1171Den 2304 16 16 1 1 r1171G144 r1171G145
private theorem r1171S2336N32 : Budget r1171Packed 1171 r1171Den 2336 32 2 := @join r1171Packed 1171 r1171Den 2336 16 16 1 1 r1171G146 r1171G147
private theorem r1171S2368N32 : Budget r1171Packed 1171 r1171Den 2368 32 2 := @join r1171Packed 1171 r1171Den 2368 16 16 1 1 r1171G148 r1171G149
private theorem r1171S2400N32 : Budget r1171Packed 1171 r1171Den 2400 32 2 := @join r1171Packed 1171 r1171Den 2400 16 16 1 1 r1171G150 r1171G151
private theorem r1171S2432N32 : Budget r1171Packed 1171 r1171Den 2432 32 2 := @join r1171Packed 1171 r1171Den 2432 16 16 1 1 r1171G152 r1171G153
private theorem r1171S2464N32 : Budget r1171Packed 1171 r1171Den 2464 32 2 := @join r1171Packed 1171 r1171Den 2464 16 16 1 1 r1171G154 r1171G155
private theorem r1171S2496N32 : Budget r1171Packed 1171 r1171Den 2496 32 2 := @join r1171Packed 1171 r1171Den 2496 16 16 1 1 r1171G156 r1171G157
private theorem r1171S2528N32 : Budget r1171Packed 1171 r1171Den 2528 32 2 := @join r1171Packed 1171 r1171Den 2528 16 16 1 1 r1171G158 r1171G159
private theorem r1171S2560N32 : Budget r1171Packed 1171 r1171Den 2560 32 2 := @join r1171Packed 1171 r1171Den 2560 16 16 1 1 r1171G160 r1171G161
private theorem r1171S2592N32 : Budget r1171Packed 1171 r1171Den 2592 32 2 := @join r1171Packed 1171 r1171Den 2592 16 16 1 1 r1171G162 r1171G163
private theorem r1171S2624N32 : Budget r1171Packed 1171 r1171Den 2624 32 2 := @join r1171Packed 1171 r1171Den 2624 16 16 1 1 r1171G164 r1171G165
private theorem r1171S2656N32 : Budget r1171Packed 1171 r1171Den 2656 32 2 := @join r1171Packed 1171 r1171Den 2656 16 16 1 1 r1171G166 r1171G167
private theorem r1171S2688N20 : Budget r1171Packed 1171 r1171Den 2688 20 1 := @join r1171Packed 1171 r1171Den 2688 16 4 1 0 r1171G168 r1171G169
private theorem r1171S2304N64 : Budget r1171Packed 1171 r1171Den 2304 64 4 := @join r1171Packed 1171 r1171Den 2304 32 32 2 2 r1171S2304N32 r1171S2336N32
private theorem r1171S2368N64 : Budget r1171Packed 1171 r1171Den 2368 64 4 := @join r1171Packed 1171 r1171Den 2368 32 32 2 2 r1171S2368N32 r1171S2400N32
private theorem r1171S2432N64 : Budget r1171Packed 1171 r1171Den 2432 64 4 := @join r1171Packed 1171 r1171Den 2432 32 32 2 2 r1171S2432N32 r1171S2464N32
private theorem r1171S2496N64 : Budget r1171Packed 1171 r1171Den 2496 64 4 := @join r1171Packed 1171 r1171Den 2496 32 32 2 2 r1171S2496N32 r1171S2528N32
private theorem r1171S2560N64 : Budget r1171Packed 1171 r1171Den 2560 64 4 := @join r1171Packed 1171 r1171Den 2560 32 32 2 2 r1171S2560N32 r1171S2592N32
private theorem r1171S2624N64 : Budget r1171Packed 1171 r1171Den 2624 64 4 := @join r1171Packed 1171 r1171Den 2624 32 32 2 2 r1171S2624N32 r1171S2656N32
private theorem r1171S2304N128 : Budget r1171Packed 1171 r1171Den 2304 128 8 := @join r1171Packed 1171 r1171Den 2304 64 64 4 4 r1171S2304N64 r1171S2368N64
private theorem r1171S2432N128 : Budget r1171Packed 1171 r1171Den 2432 128 8 := @join r1171Packed 1171 r1171Den 2432 64 64 4 4 r1171S2432N64 r1171S2496N64
private theorem r1171S2560N128 : Budget r1171Packed 1171 r1171Den 2560 128 8 := @join r1171Packed 1171 r1171Den 2560 64 64 4 4 r1171S2560N64 r1171S2624N64
private theorem r1171S2304N256 : Budget r1171Packed 1171 r1171Den 2304 256 16 := @join r1171Packed 1171 r1171Den 2304 128 128 8 8 r1171S2304N128 r1171S2432N128
private theorem r1171S2560N148 : Budget r1171Packed 1171 r1171Den 2560 148 9 := @join r1171Packed 1171 r1171Den 2560 128 20 8 1 r1171S2560N128 r1171S2688N20
private theorem r1171S2304N404 : Budget r1171Packed 1171 r1171Den 2304 404 25 := @join r1171Packed 1171 r1171Den 2304 256 148 16 9 r1171S2304N256 r1171S2560N148
theorem r1171Part3 : Budget r1171Packed 1171 r1171Den 2304 404 25 := r1171S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
