import Round2uBatch2671Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2671G144 : Budget r2671Packed 2671 r2671Den 2304 16 1 := by decide +kernel
private theorem r2671G145 : Budget r2671Packed 2671 r2671Den 2320 16 1 := by decide +kernel
private theorem r2671G146 : Budget r2671Packed 2671 r2671Den 2336 16 1 := by decide +kernel
private theorem r2671G147 : Budget r2671Packed 2671 r2671Den 2352 16 1 := by decide +kernel
private theorem r2671G148 : Budget r2671Packed 2671 r2671Den 2368 16 1 := by decide +kernel
private theorem r2671G149 : Budget r2671Packed 2671 r2671Den 2384 16 26 := by decide +kernel
private theorem r2671G150 : Budget r2671Packed 2671 r2671Den 2400 16 28 := by decide +kernel
private theorem r2671G151 : Budget r2671Packed 2671 r2671Den 2416 16 10 := by decide +kernel
private theorem r2671G152 : Budget r2671Packed 2671 r2671Den 2432 16 14 := by decide +kernel
private theorem r2671G153 : Budget r2671Packed 2671 r2671Den 2448 16 10 := by decide +kernel
private theorem r2671G154 : Budget r2671Packed 2671 r2671Den 2464 16 9 := by decide +kernel
private theorem r2671G155 : Budget r2671Packed 2671 r2671Den 2480 16 8 := by decide +kernel
private theorem r2671G156 : Budget r2671Packed 2671 r2671Den 2496 16 9 := by decide +kernel
private theorem r2671G157 : Budget r2671Packed 2671 r2671Den 2512 16 7 := by decide +kernel
private theorem r2671G158 : Budget r2671Packed 2671 r2671Den 2528 16 10 := by decide +kernel
private theorem r2671G159 : Budget r2671Packed 2671 r2671Den 2544 16 39 := by decide +kernel
private theorem r2671G160 : Budget r2671Packed 2671 r2671Den 2560 16 20 := by decide +kernel
private theorem r2671G161 : Budget r2671Packed 2671 r2671Den 2576 16 32 := by decide +kernel
private theorem r2671G162 : Budget r2671Packed 2671 r2671Den 2592 16 36 := by decide +kernel
private theorem r2671G163 : Budget r2671Packed 2671 r2671Den 2608 16 40 := by decide +kernel
private theorem r2671G164 : Budget r2671Packed 2671 r2671Den 2624 16 164 := by decide +kernel
private theorem r2671G165 : Budget r2671Packed 2671 r2671Den 2640 16 93 := by decide +kernel
private theorem r2671G166 : Budget r2671Packed 2671 r2671Den 2656 16 397 := by decide +kernel
private theorem r2671G167 : Budget r2671Packed 2671 r2671Den 2672 16 83 := by decide +kernel
private theorem r2671G168 : Budget r2671Packed 2671 r2671Den 2688 16 3 := by decide +kernel
private theorem r2671G169 : Budget r2671Packed 2671 r2671Den 2704 4 0 := by decide +kernel
private theorem r2671S2304N32 : Budget r2671Packed 2671 r2671Den 2304 32 2 := @join r2671Packed 2671 r2671Den 2304 16 16 1 1 r2671G144 r2671G145
private theorem r2671S2336N32 : Budget r2671Packed 2671 r2671Den 2336 32 2 := @join r2671Packed 2671 r2671Den 2336 16 16 1 1 r2671G146 r2671G147
private theorem r2671S2368N32 : Budget r2671Packed 2671 r2671Den 2368 32 27 := @join r2671Packed 2671 r2671Den 2368 16 16 1 26 r2671G148 r2671G149
private theorem r2671S2400N32 : Budget r2671Packed 2671 r2671Den 2400 32 38 := @join r2671Packed 2671 r2671Den 2400 16 16 28 10 r2671G150 r2671G151
private theorem r2671S2432N32 : Budget r2671Packed 2671 r2671Den 2432 32 24 := @join r2671Packed 2671 r2671Den 2432 16 16 14 10 r2671G152 r2671G153
private theorem r2671S2464N32 : Budget r2671Packed 2671 r2671Den 2464 32 17 := @join r2671Packed 2671 r2671Den 2464 16 16 9 8 r2671G154 r2671G155
private theorem r2671S2496N32 : Budget r2671Packed 2671 r2671Den 2496 32 16 := @join r2671Packed 2671 r2671Den 2496 16 16 9 7 r2671G156 r2671G157
private theorem r2671S2528N32 : Budget r2671Packed 2671 r2671Den 2528 32 49 := @join r2671Packed 2671 r2671Den 2528 16 16 10 39 r2671G158 r2671G159
private theorem r2671S2560N32 : Budget r2671Packed 2671 r2671Den 2560 32 52 := @join r2671Packed 2671 r2671Den 2560 16 16 20 32 r2671G160 r2671G161
private theorem r2671S2592N32 : Budget r2671Packed 2671 r2671Den 2592 32 76 := @join r2671Packed 2671 r2671Den 2592 16 16 36 40 r2671G162 r2671G163
private theorem r2671S2624N32 : Budget r2671Packed 2671 r2671Den 2624 32 257 := @join r2671Packed 2671 r2671Den 2624 16 16 164 93 r2671G164 r2671G165
private theorem r2671S2656N32 : Budget r2671Packed 2671 r2671Den 2656 32 480 := @join r2671Packed 2671 r2671Den 2656 16 16 397 83 r2671G166 r2671G167
private theorem r2671S2688N20 : Budget r2671Packed 2671 r2671Den 2688 20 3 := @join r2671Packed 2671 r2671Den 2688 16 4 3 0 r2671G168 r2671G169
private theorem r2671S2304N64 : Budget r2671Packed 2671 r2671Den 2304 64 4 := @join r2671Packed 2671 r2671Den 2304 32 32 2 2 r2671S2304N32 r2671S2336N32
private theorem r2671S2368N64 : Budget r2671Packed 2671 r2671Den 2368 64 65 := @join r2671Packed 2671 r2671Den 2368 32 32 27 38 r2671S2368N32 r2671S2400N32
private theorem r2671S2432N64 : Budget r2671Packed 2671 r2671Den 2432 64 41 := @join r2671Packed 2671 r2671Den 2432 32 32 24 17 r2671S2432N32 r2671S2464N32
private theorem r2671S2496N64 : Budget r2671Packed 2671 r2671Den 2496 64 65 := @join r2671Packed 2671 r2671Den 2496 32 32 16 49 r2671S2496N32 r2671S2528N32
private theorem r2671S2560N64 : Budget r2671Packed 2671 r2671Den 2560 64 128 := @join r2671Packed 2671 r2671Den 2560 32 32 52 76 r2671S2560N32 r2671S2592N32
private theorem r2671S2624N64 : Budget r2671Packed 2671 r2671Den 2624 64 737 := @join r2671Packed 2671 r2671Den 2624 32 32 257 480 r2671S2624N32 r2671S2656N32
private theorem r2671S2304N128 : Budget r2671Packed 2671 r2671Den 2304 128 69 := @join r2671Packed 2671 r2671Den 2304 64 64 4 65 r2671S2304N64 r2671S2368N64
private theorem r2671S2432N128 : Budget r2671Packed 2671 r2671Den 2432 128 106 := @join r2671Packed 2671 r2671Den 2432 64 64 41 65 r2671S2432N64 r2671S2496N64
private theorem r2671S2560N128 : Budget r2671Packed 2671 r2671Den 2560 128 865 := @join r2671Packed 2671 r2671Den 2560 64 64 128 737 r2671S2560N64 r2671S2624N64
private theorem r2671S2304N256 : Budget r2671Packed 2671 r2671Den 2304 256 175 := @join r2671Packed 2671 r2671Den 2304 128 128 69 106 r2671S2304N128 r2671S2432N128
private theorem r2671S2560N148 : Budget r2671Packed 2671 r2671Den 2560 148 868 := @join r2671Packed 2671 r2671Den 2560 128 20 865 3 r2671S2560N128 r2671S2688N20
private theorem r2671S2304N404 : Budget r2671Packed 2671 r2671Den 2304 404 1043 := @join r2671Packed 2671 r2671Den 2304 256 148 175 868 r2671S2304N256 r2671S2560N148
theorem r2671Part3 : Budget r2671Packed 2671 r2671Den 2304 404 1043 := r2671S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
