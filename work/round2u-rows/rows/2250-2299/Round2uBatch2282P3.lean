import Round2uBatch2282Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2282G144 : Budget r2282Packed 2282 r2282Den 2304 16 28 := by decide +kernel
private theorem r2282G145 : Budget r2282Packed 2282 r2282Den 2320 16 21 := by decide +kernel
private theorem r2282G146 : Budget r2282Packed 2282 r2282Den 2336 16 10 := by decide +kernel
private theorem r2282G147 : Budget r2282Packed 2282 r2282Den 2352 16 7 := by decide +kernel
private theorem r2282G148 : Budget r2282Packed 2282 r2282Den 2368 16 4 := by decide +kernel
private theorem r2282G149 : Budget r2282Packed 2282 r2282Den 2384 16 4 := by decide +kernel
private theorem r2282G150 : Budget r2282Packed 2282 r2282Den 2400 16 2 := by decide +kernel
private theorem r2282G151 : Budget r2282Packed 2282 r2282Den 2416 16 3 := by decide +kernel
private theorem r2282G152 : Budget r2282Packed 2282 r2282Den 2432 16 3 := by decide +kernel
private theorem r2282G153 : Budget r2282Packed 2282 r2282Den 2448 16 2 := by decide +kernel
private theorem r2282G154 : Budget r2282Packed 2282 r2282Den 2464 16 2 := by decide +kernel
private theorem r2282G155 : Budget r2282Packed 2282 r2282Den 2480 16 1 := by decide +kernel
private theorem r2282G156 : Budget r2282Packed 2282 r2282Den 2496 16 3 := by decide +kernel
private theorem r2282G157 : Budget r2282Packed 2282 r2282Den 2512 16 2 := by decide +kernel
private theorem r2282G158 : Budget r2282Packed 2282 r2282Den 2528 16 2 := by decide +kernel
private theorem r2282G159 : Budget r2282Packed 2282 r2282Den 2544 16 3 := by decide +kernel
private theorem r2282G160 : Budget r2282Packed 2282 r2282Den 2560 16 5 := by decide +kernel
private theorem r2282G161 : Budget r2282Packed 2282 r2282Den 2576 16 6 := by decide +kernel
private theorem r2282G162 : Budget r2282Packed 2282 r2282Den 2592 16 6 := by decide +kernel
private theorem r2282G163 : Budget r2282Packed 2282 r2282Den 2608 16 8 := by decide +kernel
private theorem r2282G164 : Budget r2282Packed 2282 r2282Den 2624 16 13 := by decide +kernel
private theorem r2282G165 : Budget r2282Packed 2282 r2282Den 2640 16 20 := by decide +kernel
private theorem r2282G166 : Budget r2282Packed 2282 r2282Den 2656 16 15 := by decide +kernel
private theorem r2282G167 : Budget r2282Packed 2282 r2282Den 2672 16 10 := by decide +kernel
private theorem r2282G168 : Budget r2282Packed 2282 r2282Den 2688 16 1 := by decide +kernel
private theorem r2282G169 : Budget r2282Packed 2282 r2282Den 2704 4 0 := by decide +kernel
private theorem r2282S2304N32 : Budget r2282Packed 2282 r2282Den 2304 32 49 := @join r2282Packed 2282 r2282Den 2304 16 16 28 21 r2282G144 r2282G145
private theorem r2282S2336N32 : Budget r2282Packed 2282 r2282Den 2336 32 17 := @join r2282Packed 2282 r2282Den 2336 16 16 10 7 r2282G146 r2282G147
private theorem r2282S2368N32 : Budget r2282Packed 2282 r2282Den 2368 32 8 := @join r2282Packed 2282 r2282Den 2368 16 16 4 4 r2282G148 r2282G149
private theorem r2282S2400N32 : Budget r2282Packed 2282 r2282Den 2400 32 5 := @join r2282Packed 2282 r2282Den 2400 16 16 2 3 r2282G150 r2282G151
private theorem r2282S2432N32 : Budget r2282Packed 2282 r2282Den 2432 32 5 := @join r2282Packed 2282 r2282Den 2432 16 16 3 2 r2282G152 r2282G153
private theorem r2282S2464N32 : Budget r2282Packed 2282 r2282Den 2464 32 3 := @join r2282Packed 2282 r2282Den 2464 16 16 2 1 r2282G154 r2282G155
private theorem r2282S2496N32 : Budget r2282Packed 2282 r2282Den 2496 32 5 := @join r2282Packed 2282 r2282Den 2496 16 16 3 2 r2282G156 r2282G157
private theorem r2282S2528N32 : Budget r2282Packed 2282 r2282Den 2528 32 5 := @join r2282Packed 2282 r2282Den 2528 16 16 2 3 r2282G158 r2282G159
private theorem r2282S2560N32 : Budget r2282Packed 2282 r2282Den 2560 32 11 := @join r2282Packed 2282 r2282Den 2560 16 16 5 6 r2282G160 r2282G161
private theorem r2282S2592N32 : Budget r2282Packed 2282 r2282Den 2592 32 14 := @join r2282Packed 2282 r2282Den 2592 16 16 6 8 r2282G162 r2282G163
private theorem r2282S2624N32 : Budget r2282Packed 2282 r2282Den 2624 32 33 := @join r2282Packed 2282 r2282Den 2624 16 16 13 20 r2282G164 r2282G165
private theorem r2282S2656N32 : Budget r2282Packed 2282 r2282Den 2656 32 25 := @join r2282Packed 2282 r2282Den 2656 16 16 15 10 r2282G166 r2282G167
private theorem r2282S2688N20 : Budget r2282Packed 2282 r2282Den 2688 20 1 := @join r2282Packed 2282 r2282Den 2688 16 4 1 0 r2282G168 r2282G169
private theorem r2282S2304N64 : Budget r2282Packed 2282 r2282Den 2304 64 66 := @join r2282Packed 2282 r2282Den 2304 32 32 49 17 r2282S2304N32 r2282S2336N32
private theorem r2282S2368N64 : Budget r2282Packed 2282 r2282Den 2368 64 13 := @join r2282Packed 2282 r2282Den 2368 32 32 8 5 r2282S2368N32 r2282S2400N32
private theorem r2282S2432N64 : Budget r2282Packed 2282 r2282Den 2432 64 8 := @join r2282Packed 2282 r2282Den 2432 32 32 5 3 r2282S2432N32 r2282S2464N32
private theorem r2282S2496N64 : Budget r2282Packed 2282 r2282Den 2496 64 10 := @join r2282Packed 2282 r2282Den 2496 32 32 5 5 r2282S2496N32 r2282S2528N32
private theorem r2282S2560N64 : Budget r2282Packed 2282 r2282Den 2560 64 25 := @join r2282Packed 2282 r2282Den 2560 32 32 11 14 r2282S2560N32 r2282S2592N32
private theorem r2282S2624N64 : Budget r2282Packed 2282 r2282Den 2624 64 58 := @join r2282Packed 2282 r2282Den 2624 32 32 33 25 r2282S2624N32 r2282S2656N32
private theorem r2282S2304N128 : Budget r2282Packed 2282 r2282Den 2304 128 79 := @join r2282Packed 2282 r2282Den 2304 64 64 66 13 r2282S2304N64 r2282S2368N64
private theorem r2282S2432N128 : Budget r2282Packed 2282 r2282Den 2432 128 18 := @join r2282Packed 2282 r2282Den 2432 64 64 8 10 r2282S2432N64 r2282S2496N64
private theorem r2282S2560N128 : Budget r2282Packed 2282 r2282Den 2560 128 83 := @join r2282Packed 2282 r2282Den 2560 64 64 25 58 r2282S2560N64 r2282S2624N64
private theorem r2282S2304N256 : Budget r2282Packed 2282 r2282Den 2304 256 97 := @join r2282Packed 2282 r2282Den 2304 128 128 79 18 r2282S2304N128 r2282S2432N128
private theorem r2282S2560N148 : Budget r2282Packed 2282 r2282Den 2560 148 84 := @join r2282Packed 2282 r2282Den 2560 128 20 83 1 r2282S2560N128 r2282S2688N20
private theorem r2282S2304N404 : Budget r2282Packed 2282 r2282Den 2304 404 181 := @join r2282Packed 2282 r2282Den 2304 256 148 97 84 r2282S2304N256 r2282S2560N148
theorem r2282Part3 : Budget r2282Packed 2282 r2282Den 2304 404 181 := r2282S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
