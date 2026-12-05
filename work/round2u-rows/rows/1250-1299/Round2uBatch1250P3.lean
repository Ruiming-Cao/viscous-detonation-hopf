import Round2uBatch1250Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1250G144 : Budget r1250Packed 1250 r1250Den 2304 16 1 := by decide +kernel
private theorem r1250G145 : Budget r1250Packed 1250 r1250Den 2320 16 1 := by decide +kernel
private theorem r1250G146 : Budget r1250Packed 1250 r1250Den 2336 16 1 := by decide +kernel
private theorem r1250G147 : Budget r1250Packed 1250 r1250Den 2352 16 1 := by decide +kernel
private theorem r1250G148 : Budget r1250Packed 1250 r1250Den 2368 16 1 := by decide +kernel
private theorem r1250G149 : Budget r1250Packed 1250 r1250Den 2384 16 1 := by decide +kernel
private theorem r1250G150 : Budget r1250Packed 1250 r1250Den 2400 16 1 := by decide +kernel
private theorem r1250G151 : Budget r1250Packed 1250 r1250Den 2416 16 1 := by decide +kernel
private theorem r1250G152 : Budget r1250Packed 1250 r1250Den 2432 16 1 := by decide +kernel
private theorem r1250G153 : Budget r1250Packed 1250 r1250Den 2448 16 1 := by decide +kernel
private theorem r1250G154 : Budget r1250Packed 1250 r1250Den 2464 16 1 := by decide +kernel
private theorem r1250G155 : Budget r1250Packed 1250 r1250Den 2480 16 1 := by decide +kernel
private theorem r1250G156 : Budget r1250Packed 1250 r1250Den 2496 16 1 := by decide +kernel
private theorem r1250G157 : Budget r1250Packed 1250 r1250Den 2512 16 1 := by decide +kernel
private theorem r1250G158 : Budget r1250Packed 1250 r1250Den 2528 16 1 := by decide +kernel
private theorem r1250G159 : Budget r1250Packed 1250 r1250Den 2544 16 1 := by decide +kernel
private theorem r1250G160 : Budget r1250Packed 1250 r1250Den 2560 16 1 := by decide +kernel
private theorem r1250G161 : Budget r1250Packed 1250 r1250Den 2576 16 1 := by decide +kernel
private theorem r1250G162 : Budget r1250Packed 1250 r1250Den 2592 16 1 := by decide +kernel
private theorem r1250G163 : Budget r1250Packed 1250 r1250Den 2608 16 1 := by decide +kernel
private theorem r1250G164 : Budget r1250Packed 1250 r1250Den 2624 16 1 := by decide +kernel
private theorem r1250G165 : Budget r1250Packed 1250 r1250Den 2640 16 1 := by decide +kernel
private theorem r1250G166 : Budget r1250Packed 1250 r1250Den 2656 16 1 := by decide +kernel
private theorem r1250G167 : Budget r1250Packed 1250 r1250Den 2672 16 1 := by decide +kernel
private theorem r1250G168 : Budget r1250Packed 1250 r1250Den 2688 16 1 := by decide +kernel
private theorem r1250G169 : Budget r1250Packed 1250 r1250Den 2704 4 0 := by decide +kernel
private theorem r1250S2304N32 : Budget r1250Packed 1250 r1250Den 2304 32 2 := @join r1250Packed 1250 r1250Den 2304 16 16 1 1 r1250G144 r1250G145
private theorem r1250S2336N32 : Budget r1250Packed 1250 r1250Den 2336 32 2 := @join r1250Packed 1250 r1250Den 2336 16 16 1 1 r1250G146 r1250G147
private theorem r1250S2368N32 : Budget r1250Packed 1250 r1250Den 2368 32 2 := @join r1250Packed 1250 r1250Den 2368 16 16 1 1 r1250G148 r1250G149
private theorem r1250S2400N32 : Budget r1250Packed 1250 r1250Den 2400 32 2 := @join r1250Packed 1250 r1250Den 2400 16 16 1 1 r1250G150 r1250G151
private theorem r1250S2432N32 : Budget r1250Packed 1250 r1250Den 2432 32 2 := @join r1250Packed 1250 r1250Den 2432 16 16 1 1 r1250G152 r1250G153
private theorem r1250S2464N32 : Budget r1250Packed 1250 r1250Den 2464 32 2 := @join r1250Packed 1250 r1250Den 2464 16 16 1 1 r1250G154 r1250G155
private theorem r1250S2496N32 : Budget r1250Packed 1250 r1250Den 2496 32 2 := @join r1250Packed 1250 r1250Den 2496 16 16 1 1 r1250G156 r1250G157
private theorem r1250S2528N32 : Budget r1250Packed 1250 r1250Den 2528 32 2 := @join r1250Packed 1250 r1250Den 2528 16 16 1 1 r1250G158 r1250G159
private theorem r1250S2560N32 : Budget r1250Packed 1250 r1250Den 2560 32 2 := @join r1250Packed 1250 r1250Den 2560 16 16 1 1 r1250G160 r1250G161
private theorem r1250S2592N32 : Budget r1250Packed 1250 r1250Den 2592 32 2 := @join r1250Packed 1250 r1250Den 2592 16 16 1 1 r1250G162 r1250G163
private theorem r1250S2624N32 : Budget r1250Packed 1250 r1250Den 2624 32 2 := @join r1250Packed 1250 r1250Den 2624 16 16 1 1 r1250G164 r1250G165
private theorem r1250S2656N32 : Budget r1250Packed 1250 r1250Den 2656 32 2 := @join r1250Packed 1250 r1250Den 2656 16 16 1 1 r1250G166 r1250G167
private theorem r1250S2688N20 : Budget r1250Packed 1250 r1250Den 2688 20 1 := @join r1250Packed 1250 r1250Den 2688 16 4 1 0 r1250G168 r1250G169
private theorem r1250S2304N64 : Budget r1250Packed 1250 r1250Den 2304 64 4 := @join r1250Packed 1250 r1250Den 2304 32 32 2 2 r1250S2304N32 r1250S2336N32
private theorem r1250S2368N64 : Budget r1250Packed 1250 r1250Den 2368 64 4 := @join r1250Packed 1250 r1250Den 2368 32 32 2 2 r1250S2368N32 r1250S2400N32
private theorem r1250S2432N64 : Budget r1250Packed 1250 r1250Den 2432 64 4 := @join r1250Packed 1250 r1250Den 2432 32 32 2 2 r1250S2432N32 r1250S2464N32
private theorem r1250S2496N64 : Budget r1250Packed 1250 r1250Den 2496 64 4 := @join r1250Packed 1250 r1250Den 2496 32 32 2 2 r1250S2496N32 r1250S2528N32
private theorem r1250S2560N64 : Budget r1250Packed 1250 r1250Den 2560 64 4 := @join r1250Packed 1250 r1250Den 2560 32 32 2 2 r1250S2560N32 r1250S2592N32
private theorem r1250S2624N64 : Budget r1250Packed 1250 r1250Den 2624 64 4 := @join r1250Packed 1250 r1250Den 2624 32 32 2 2 r1250S2624N32 r1250S2656N32
private theorem r1250S2304N128 : Budget r1250Packed 1250 r1250Den 2304 128 8 := @join r1250Packed 1250 r1250Den 2304 64 64 4 4 r1250S2304N64 r1250S2368N64
private theorem r1250S2432N128 : Budget r1250Packed 1250 r1250Den 2432 128 8 := @join r1250Packed 1250 r1250Den 2432 64 64 4 4 r1250S2432N64 r1250S2496N64
private theorem r1250S2560N128 : Budget r1250Packed 1250 r1250Den 2560 128 8 := @join r1250Packed 1250 r1250Den 2560 64 64 4 4 r1250S2560N64 r1250S2624N64
private theorem r1250S2304N256 : Budget r1250Packed 1250 r1250Den 2304 256 16 := @join r1250Packed 1250 r1250Den 2304 128 128 8 8 r1250S2304N128 r1250S2432N128
private theorem r1250S2560N148 : Budget r1250Packed 1250 r1250Den 2560 148 9 := @join r1250Packed 1250 r1250Den 2560 128 20 8 1 r1250S2560N128 r1250S2688N20
private theorem r1250S2304N404 : Budget r1250Packed 1250 r1250Den 2304 404 25 := @join r1250Packed 1250 r1250Den 2304 256 148 16 9 r1250S2304N256 r1250S2560N148
theorem r1250Part3 : Budget r1250Packed 1250 r1250Den 2304 404 25 := r1250S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
