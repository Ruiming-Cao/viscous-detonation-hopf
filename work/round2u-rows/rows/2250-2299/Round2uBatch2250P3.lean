import Round2uBatch2250Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2250G144 : Budget r2250Packed 2250 r2250Den 2304 16 9 := by decide +kernel
private theorem r2250G145 : Budget r2250Packed 2250 r2250Den 2320 16 9 := by decide +kernel
private theorem r2250G146 : Budget r2250Packed 2250 r2250Den 2336 16 3 := by decide +kernel
private theorem r2250G147 : Budget r2250Packed 2250 r2250Den 2352 16 6 := by decide +kernel
private theorem r2250G148 : Budget r2250Packed 2250 r2250Den 2368 16 3 := by decide +kernel
private theorem r2250G149 : Budget r2250Packed 2250 r2250Den 2384 16 2 := by decide +kernel
private theorem r2250G150 : Budget r2250Packed 2250 r2250Den 2400 16 2 := by decide +kernel
private theorem r2250G151 : Budget r2250Packed 2250 r2250Den 2416 16 1 := by decide +kernel
private theorem r2250G152 : Budget r2250Packed 2250 r2250Den 2432 16 1 := by decide +kernel
private theorem r2250G153 : Budget r2250Packed 2250 r2250Den 2448 16 1 := by decide +kernel
private theorem r2250G154 : Budget r2250Packed 2250 r2250Den 2464 16 1 := by decide +kernel
private theorem r2250G155 : Budget r2250Packed 2250 r2250Den 2480 16 1 := by decide +kernel
private theorem r2250G156 : Budget r2250Packed 2250 r2250Den 2496 16 1 := by decide +kernel
private theorem r2250G157 : Budget r2250Packed 2250 r2250Den 2512 16 1 := by decide +kernel
private theorem r2250G158 : Budget r2250Packed 2250 r2250Den 2528 16 1 := by decide +kernel
private theorem r2250G159 : Budget r2250Packed 2250 r2250Den 2544 16 1 := by decide +kernel
private theorem r2250G160 : Budget r2250Packed 2250 r2250Den 2560 16 2 := by decide +kernel
private theorem r2250G161 : Budget r2250Packed 2250 r2250Den 2576 16 2 := by decide +kernel
private theorem r2250G162 : Budget r2250Packed 2250 r2250Den 2592 16 2 := by decide +kernel
private theorem r2250G163 : Budget r2250Packed 2250 r2250Den 2608 16 3 := by decide +kernel
private theorem r2250G164 : Budget r2250Packed 2250 r2250Den 2624 16 3 := by decide +kernel
private theorem r2250G165 : Budget r2250Packed 2250 r2250Den 2640 16 8 := by decide +kernel
private theorem r2250G166 : Budget r2250Packed 2250 r2250Den 2656 16 9 := by decide +kernel
private theorem r2250G167 : Budget r2250Packed 2250 r2250Den 2672 16 5 := by decide +kernel
private theorem r2250G168 : Budget r2250Packed 2250 r2250Den 2688 16 1 := by decide +kernel
private theorem r2250G169 : Budget r2250Packed 2250 r2250Den 2704 4 0 := by decide +kernel
private theorem r2250S2304N32 : Budget r2250Packed 2250 r2250Den 2304 32 18 := @join r2250Packed 2250 r2250Den 2304 16 16 9 9 r2250G144 r2250G145
private theorem r2250S2336N32 : Budget r2250Packed 2250 r2250Den 2336 32 9 := @join r2250Packed 2250 r2250Den 2336 16 16 3 6 r2250G146 r2250G147
private theorem r2250S2368N32 : Budget r2250Packed 2250 r2250Den 2368 32 5 := @join r2250Packed 2250 r2250Den 2368 16 16 3 2 r2250G148 r2250G149
private theorem r2250S2400N32 : Budget r2250Packed 2250 r2250Den 2400 32 3 := @join r2250Packed 2250 r2250Den 2400 16 16 2 1 r2250G150 r2250G151
private theorem r2250S2432N32 : Budget r2250Packed 2250 r2250Den 2432 32 2 := @join r2250Packed 2250 r2250Den 2432 16 16 1 1 r2250G152 r2250G153
private theorem r2250S2464N32 : Budget r2250Packed 2250 r2250Den 2464 32 2 := @join r2250Packed 2250 r2250Den 2464 16 16 1 1 r2250G154 r2250G155
private theorem r2250S2496N32 : Budget r2250Packed 2250 r2250Den 2496 32 2 := @join r2250Packed 2250 r2250Den 2496 16 16 1 1 r2250G156 r2250G157
private theorem r2250S2528N32 : Budget r2250Packed 2250 r2250Den 2528 32 2 := @join r2250Packed 2250 r2250Den 2528 16 16 1 1 r2250G158 r2250G159
private theorem r2250S2560N32 : Budget r2250Packed 2250 r2250Den 2560 32 4 := @join r2250Packed 2250 r2250Den 2560 16 16 2 2 r2250G160 r2250G161
private theorem r2250S2592N32 : Budget r2250Packed 2250 r2250Den 2592 32 5 := @join r2250Packed 2250 r2250Den 2592 16 16 2 3 r2250G162 r2250G163
private theorem r2250S2624N32 : Budget r2250Packed 2250 r2250Den 2624 32 11 := @join r2250Packed 2250 r2250Den 2624 16 16 3 8 r2250G164 r2250G165
private theorem r2250S2656N32 : Budget r2250Packed 2250 r2250Den 2656 32 14 := @join r2250Packed 2250 r2250Den 2656 16 16 9 5 r2250G166 r2250G167
private theorem r2250S2688N20 : Budget r2250Packed 2250 r2250Den 2688 20 1 := @join r2250Packed 2250 r2250Den 2688 16 4 1 0 r2250G168 r2250G169
private theorem r2250S2304N64 : Budget r2250Packed 2250 r2250Den 2304 64 27 := @join r2250Packed 2250 r2250Den 2304 32 32 18 9 r2250S2304N32 r2250S2336N32
private theorem r2250S2368N64 : Budget r2250Packed 2250 r2250Den 2368 64 8 := @join r2250Packed 2250 r2250Den 2368 32 32 5 3 r2250S2368N32 r2250S2400N32
private theorem r2250S2432N64 : Budget r2250Packed 2250 r2250Den 2432 64 4 := @join r2250Packed 2250 r2250Den 2432 32 32 2 2 r2250S2432N32 r2250S2464N32
private theorem r2250S2496N64 : Budget r2250Packed 2250 r2250Den 2496 64 4 := @join r2250Packed 2250 r2250Den 2496 32 32 2 2 r2250S2496N32 r2250S2528N32
private theorem r2250S2560N64 : Budget r2250Packed 2250 r2250Den 2560 64 9 := @join r2250Packed 2250 r2250Den 2560 32 32 4 5 r2250S2560N32 r2250S2592N32
private theorem r2250S2624N64 : Budget r2250Packed 2250 r2250Den 2624 64 25 := @join r2250Packed 2250 r2250Den 2624 32 32 11 14 r2250S2624N32 r2250S2656N32
private theorem r2250S2304N128 : Budget r2250Packed 2250 r2250Den 2304 128 35 := @join r2250Packed 2250 r2250Den 2304 64 64 27 8 r2250S2304N64 r2250S2368N64
private theorem r2250S2432N128 : Budget r2250Packed 2250 r2250Den 2432 128 8 := @join r2250Packed 2250 r2250Den 2432 64 64 4 4 r2250S2432N64 r2250S2496N64
private theorem r2250S2560N128 : Budget r2250Packed 2250 r2250Den 2560 128 34 := @join r2250Packed 2250 r2250Den 2560 64 64 9 25 r2250S2560N64 r2250S2624N64
private theorem r2250S2304N256 : Budget r2250Packed 2250 r2250Den 2304 256 43 := @join r2250Packed 2250 r2250Den 2304 128 128 35 8 r2250S2304N128 r2250S2432N128
private theorem r2250S2560N148 : Budget r2250Packed 2250 r2250Den 2560 148 35 := @join r2250Packed 2250 r2250Den 2560 128 20 34 1 r2250S2560N128 r2250S2688N20
private theorem r2250S2304N404 : Budget r2250Packed 2250 r2250Den 2304 404 78 := @join r2250Packed 2250 r2250Den 2304 256 148 43 35 r2250S2304N256 r2250S2560N148
theorem r2250Part3 : Budget r2250Packed 2250 r2250Den 2304 404 78 := r2250S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
