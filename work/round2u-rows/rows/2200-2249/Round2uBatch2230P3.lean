import Round2uBatch2230Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2230G144 : Budget r2230Packed 2230 r2230Den 2304 16 4 := by decide +kernel
private theorem r2230G145 : Budget r2230Packed 2230 r2230Den 2320 16 4 := by decide +kernel
private theorem r2230G146 : Budget r2230Packed 2230 r2230Den 2336 16 3 := by decide +kernel
private theorem r2230G147 : Budget r2230Packed 2230 r2230Den 2352 16 2 := by decide +kernel
private theorem r2230G148 : Budget r2230Packed 2230 r2230Den 2368 16 2 := by decide +kernel
private theorem r2230G149 : Budget r2230Packed 2230 r2230Den 2384 16 1 := by decide +kernel
private theorem r2230G150 : Budget r2230Packed 2230 r2230Den 2400 16 1 := by decide +kernel
private theorem r2230G151 : Budget r2230Packed 2230 r2230Den 2416 16 1 := by decide +kernel
private theorem r2230G152 : Budget r2230Packed 2230 r2230Den 2432 16 1 := by decide +kernel
private theorem r2230G153 : Budget r2230Packed 2230 r2230Den 2448 16 1 := by decide +kernel
private theorem r2230G154 : Budget r2230Packed 2230 r2230Den 2464 16 1 := by decide +kernel
private theorem r2230G155 : Budget r2230Packed 2230 r2230Den 2480 16 1 := by decide +kernel
private theorem r2230G156 : Budget r2230Packed 2230 r2230Den 2496 16 1 := by decide +kernel
private theorem r2230G157 : Budget r2230Packed 2230 r2230Den 2512 16 1 := by decide +kernel
private theorem r2230G158 : Budget r2230Packed 2230 r2230Den 2528 16 1 := by decide +kernel
private theorem r2230G159 : Budget r2230Packed 2230 r2230Den 2544 16 1 := by decide +kernel
private theorem r2230G160 : Budget r2230Packed 2230 r2230Den 2560 16 1 := by decide +kernel
private theorem r2230G161 : Budget r2230Packed 2230 r2230Den 2576 16 2 := by decide +kernel
private theorem r2230G162 : Budget r2230Packed 2230 r2230Den 2592 16 2 := by decide +kernel
private theorem r2230G163 : Budget r2230Packed 2230 r2230Den 2608 16 2 := by decide +kernel
private theorem r2230G164 : Budget r2230Packed 2230 r2230Den 2624 16 2 := by decide +kernel
private theorem r2230G165 : Budget r2230Packed 2230 r2230Den 2640 16 3 := by decide +kernel
private theorem r2230G166 : Budget r2230Packed 2230 r2230Den 2656 16 3 := by decide +kernel
private theorem r2230G167 : Budget r2230Packed 2230 r2230Den 2672 16 3 := by decide +kernel
private theorem r2230G168 : Budget r2230Packed 2230 r2230Den 2688 16 1 := by decide +kernel
private theorem r2230G169 : Budget r2230Packed 2230 r2230Den 2704 4 0 := by decide +kernel
private theorem r2230S2304N32 : Budget r2230Packed 2230 r2230Den 2304 32 8 := @join r2230Packed 2230 r2230Den 2304 16 16 4 4 r2230G144 r2230G145
private theorem r2230S2336N32 : Budget r2230Packed 2230 r2230Den 2336 32 5 := @join r2230Packed 2230 r2230Den 2336 16 16 3 2 r2230G146 r2230G147
private theorem r2230S2368N32 : Budget r2230Packed 2230 r2230Den 2368 32 3 := @join r2230Packed 2230 r2230Den 2368 16 16 2 1 r2230G148 r2230G149
private theorem r2230S2400N32 : Budget r2230Packed 2230 r2230Den 2400 32 2 := @join r2230Packed 2230 r2230Den 2400 16 16 1 1 r2230G150 r2230G151
private theorem r2230S2432N32 : Budget r2230Packed 2230 r2230Den 2432 32 2 := @join r2230Packed 2230 r2230Den 2432 16 16 1 1 r2230G152 r2230G153
private theorem r2230S2464N32 : Budget r2230Packed 2230 r2230Den 2464 32 2 := @join r2230Packed 2230 r2230Den 2464 16 16 1 1 r2230G154 r2230G155
private theorem r2230S2496N32 : Budget r2230Packed 2230 r2230Den 2496 32 2 := @join r2230Packed 2230 r2230Den 2496 16 16 1 1 r2230G156 r2230G157
private theorem r2230S2528N32 : Budget r2230Packed 2230 r2230Den 2528 32 2 := @join r2230Packed 2230 r2230Den 2528 16 16 1 1 r2230G158 r2230G159
private theorem r2230S2560N32 : Budget r2230Packed 2230 r2230Den 2560 32 3 := @join r2230Packed 2230 r2230Den 2560 16 16 1 2 r2230G160 r2230G161
private theorem r2230S2592N32 : Budget r2230Packed 2230 r2230Den 2592 32 4 := @join r2230Packed 2230 r2230Den 2592 16 16 2 2 r2230G162 r2230G163
private theorem r2230S2624N32 : Budget r2230Packed 2230 r2230Den 2624 32 5 := @join r2230Packed 2230 r2230Den 2624 16 16 2 3 r2230G164 r2230G165
private theorem r2230S2656N32 : Budget r2230Packed 2230 r2230Den 2656 32 6 := @join r2230Packed 2230 r2230Den 2656 16 16 3 3 r2230G166 r2230G167
private theorem r2230S2688N20 : Budget r2230Packed 2230 r2230Den 2688 20 1 := @join r2230Packed 2230 r2230Den 2688 16 4 1 0 r2230G168 r2230G169
private theorem r2230S2304N64 : Budget r2230Packed 2230 r2230Den 2304 64 13 := @join r2230Packed 2230 r2230Den 2304 32 32 8 5 r2230S2304N32 r2230S2336N32
private theorem r2230S2368N64 : Budget r2230Packed 2230 r2230Den 2368 64 5 := @join r2230Packed 2230 r2230Den 2368 32 32 3 2 r2230S2368N32 r2230S2400N32
private theorem r2230S2432N64 : Budget r2230Packed 2230 r2230Den 2432 64 4 := @join r2230Packed 2230 r2230Den 2432 32 32 2 2 r2230S2432N32 r2230S2464N32
private theorem r2230S2496N64 : Budget r2230Packed 2230 r2230Den 2496 64 4 := @join r2230Packed 2230 r2230Den 2496 32 32 2 2 r2230S2496N32 r2230S2528N32
private theorem r2230S2560N64 : Budget r2230Packed 2230 r2230Den 2560 64 7 := @join r2230Packed 2230 r2230Den 2560 32 32 3 4 r2230S2560N32 r2230S2592N32
private theorem r2230S2624N64 : Budget r2230Packed 2230 r2230Den 2624 64 11 := @join r2230Packed 2230 r2230Den 2624 32 32 5 6 r2230S2624N32 r2230S2656N32
private theorem r2230S2304N128 : Budget r2230Packed 2230 r2230Den 2304 128 18 := @join r2230Packed 2230 r2230Den 2304 64 64 13 5 r2230S2304N64 r2230S2368N64
private theorem r2230S2432N128 : Budget r2230Packed 2230 r2230Den 2432 128 8 := @join r2230Packed 2230 r2230Den 2432 64 64 4 4 r2230S2432N64 r2230S2496N64
private theorem r2230S2560N128 : Budget r2230Packed 2230 r2230Den 2560 128 18 := @join r2230Packed 2230 r2230Den 2560 64 64 7 11 r2230S2560N64 r2230S2624N64
private theorem r2230S2304N256 : Budget r2230Packed 2230 r2230Den 2304 256 26 := @join r2230Packed 2230 r2230Den 2304 128 128 18 8 r2230S2304N128 r2230S2432N128
private theorem r2230S2560N148 : Budget r2230Packed 2230 r2230Den 2560 148 19 := @join r2230Packed 2230 r2230Den 2560 128 20 18 1 r2230S2560N128 r2230S2688N20
private theorem r2230S2304N404 : Budget r2230Packed 2230 r2230Den 2304 404 45 := @join r2230Packed 2230 r2230Den 2304 256 148 26 19 r2230S2304N256 r2230S2560N148
theorem r2230Part3 : Budget r2230Packed 2230 r2230Den 2304 404 45 := r2230S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
