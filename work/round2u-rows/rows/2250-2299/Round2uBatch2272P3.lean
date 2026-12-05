import Round2uBatch2272Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2272G144 : Budget r2272Packed 2272 r2272Den 2304 16 3 := by decide +kernel
private theorem r2272G145 : Budget r2272Packed 2272 r2272Den 2320 16 5 := by decide +kernel
private theorem r2272G146 : Budget r2272Packed 2272 r2272Den 2336 16 2 := by decide +kernel
private theorem r2272G147 : Budget r2272Packed 2272 r2272Den 2352 16 3 := by decide +kernel
private theorem r2272G148 : Budget r2272Packed 2272 r2272Den 2368 16 1 := by decide +kernel
private theorem r2272G149 : Budget r2272Packed 2272 r2272Den 2384 16 1 := by decide +kernel
private theorem r2272G150 : Budget r2272Packed 2272 r2272Den 2400 16 1 := by decide +kernel
private theorem r2272G151 : Budget r2272Packed 2272 r2272Den 2416 16 1 := by decide +kernel
private theorem r2272G152 : Budget r2272Packed 2272 r2272Den 2432 16 1 := by decide +kernel
private theorem r2272G153 : Budget r2272Packed 2272 r2272Den 2448 16 1 := by decide +kernel
private theorem r2272G154 : Budget r2272Packed 2272 r2272Den 2464 16 1 := by decide +kernel
private theorem r2272G155 : Budget r2272Packed 2272 r2272Den 2480 16 1 := by decide +kernel
private theorem r2272G156 : Budget r2272Packed 2272 r2272Den 2496 16 1 := by decide +kernel
private theorem r2272G157 : Budget r2272Packed 2272 r2272Den 2512 16 1 := by decide +kernel
private theorem r2272G158 : Budget r2272Packed 2272 r2272Den 2528 16 1 := by decide +kernel
private theorem r2272G159 : Budget r2272Packed 2272 r2272Den 2544 16 1 := by decide +kernel
private theorem r2272G160 : Budget r2272Packed 2272 r2272Den 2560 16 1 := by decide +kernel
private theorem r2272G161 : Budget r2272Packed 2272 r2272Den 2576 16 1 := by decide +kernel
private theorem r2272G162 : Budget r2272Packed 2272 r2272Den 2592 16 2 := by decide +kernel
private theorem r2272G163 : Budget r2272Packed 2272 r2272Den 2608 16 1 := by decide +kernel
private theorem r2272G164 : Budget r2272Packed 2272 r2272Den 2624 16 2 := by decide +kernel
private theorem r2272G165 : Budget r2272Packed 2272 r2272Den 2640 16 3 := by decide +kernel
private theorem r2272G166 : Budget r2272Packed 2272 r2272Den 2656 16 4 := by decide +kernel
private theorem r2272G167 : Budget r2272Packed 2272 r2272Den 2672 16 5 := by decide +kernel
private theorem r2272G168 : Budget r2272Packed 2272 r2272Den 2688 16 1 := by decide +kernel
private theorem r2272G169 : Budget r2272Packed 2272 r2272Den 2704 4 0 := by decide +kernel
private theorem r2272S2304N32 : Budget r2272Packed 2272 r2272Den 2304 32 8 := @join r2272Packed 2272 r2272Den 2304 16 16 3 5 r2272G144 r2272G145
private theorem r2272S2336N32 : Budget r2272Packed 2272 r2272Den 2336 32 5 := @join r2272Packed 2272 r2272Den 2336 16 16 2 3 r2272G146 r2272G147
private theorem r2272S2368N32 : Budget r2272Packed 2272 r2272Den 2368 32 2 := @join r2272Packed 2272 r2272Den 2368 16 16 1 1 r2272G148 r2272G149
private theorem r2272S2400N32 : Budget r2272Packed 2272 r2272Den 2400 32 2 := @join r2272Packed 2272 r2272Den 2400 16 16 1 1 r2272G150 r2272G151
private theorem r2272S2432N32 : Budget r2272Packed 2272 r2272Den 2432 32 2 := @join r2272Packed 2272 r2272Den 2432 16 16 1 1 r2272G152 r2272G153
private theorem r2272S2464N32 : Budget r2272Packed 2272 r2272Den 2464 32 2 := @join r2272Packed 2272 r2272Den 2464 16 16 1 1 r2272G154 r2272G155
private theorem r2272S2496N32 : Budget r2272Packed 2272 r2272Den 2496 32 2 := @join r2272Packed 2272 r2272Den 2496 16 16 1 1 r2272G156 r2272G157
private theorem r2272S2528N32 : Budget r2272Packed 2272 r2272Den 2528 32 2 := @join r2272Packed 2272 r2272Den 2528 16 16 1 1 r2272G158 r2272G159
private theorem r2272S2560N32 : Budget r2272Packed 2272 r2272Den 2560 32 2 := @join r2272Packed 2272 r2272Den 2560 16 16 1 1 r2272G160 r2272G161
private theorem r2272S2592N32 : Budget r2272Packed 2272 r2272Den 2592 32 3 := @join r2272Packed 2272 r2272Den 2592 16 16 2 1 r2272G162 r2272G163
private theorem r2272S2624N32 : Budget r2272Packed 2272 r2272Den 2624 32 5 := @join r2272Packed 2272 r2272Den 2624 16 16 2 3 r2272G164 r2272G165
private theorem r2272S2656N32 : Budget r2272Packed 2272 r2272Den 2656 32 9 := @join r2272Packed 2272 r2272Den 2656 16 16 4 5 r2272G166 r2272G167
private theorem r2272S2688N20 : Budget r2272Packed 2272 r2272Den 2688 20 1 := @join r2272Packed 2272 r2272Den 2688 16 4 1 0 r2272G168 r2272G169
private theorem r2272S2304N64 : Budget r2272Packed 2272 r2272Den 2304 64 13 := @join r2272Packed 2272 r2272Den 2304 32 32 8 5 r2272S2304N32 r2272S2336N32
private theorem r2272S2368N64 : Budget r2272Packed 2272 r2272Den 2368 64 4 := @join r2272Packed 2272 r2272Den 2368 32 32 2 2 r2272S2368N32 r2272S2400N32
private theorem r2272S2432N64 : Budget r2272Packed 2272 r2272Den 2432 64 4 := @join r2272Packed 2272 r2272Den 2432 32 32 2 2 r2272S2432N32 r2272S2464N32
private theorem r2272S2496N64 : Budget r2272Packed 2272 r2272Den 2496 64 4 := @join r2272Packed 2272 r2272Den 2496 32 32 2 2 r2272S2496N32 r2272S2528N32
private theorem r2272S2560N64 : Budget r2272Packed 2272 r2272Den 2560 64 5 := @join r2272Packed 2272 r2272Den 2560 32 32 2 3 r2272S2560N32 r2272S2592N32
private theorem r2272S2624N64 : Budget r2272Packed 2272 r2272Den 2624 64 14 := @join r2272Packed 2272 r2272Den 2624 32 32 5 9 r2272S2624N32 r2272S2656N32
private theorem r2272S2304N128 : Budget r2272Packed 2272 r2272Den 2304 128 17 := @join r2272Packed 2272 r2272Den 2304 64 64 13 4 r2272S2304N64 r2272S2368N64
private theorem r2272S2432N128 : Budget r2272Packed 2272 r2272Den 2432 128 8 := @join r2272Packed 2272 r2272Den 2432 64 64 4 4 r2272S2432N64 r2272S2496N64
private theorem r2272S2560N128 : Budget r2272Packed 2272 r2272Den 2560 128 19 := @join r2272Packed 2272 r2272Den 2560 64 64 5 14 r2272S2560N64 r2272S2624N64
private theorem r2272S2304N256 : Budget r2272Packed 2272 r2272Den 2304 256 25 := @join r2272Packed 2272 r2272Den 2304 128 128 17 8 r2272S2304N128 r2272S2432N128
private theorem r2272S2560N148 : Budget r2272Packed 2272 r2272Den 2560 148 20 := @join r2272Packed 2272 r2272Den 2560 128 20 19 1 r2272S2560N128 r2272S2688N20
private theorem r2272S2304N404 : Budget r2272Packed 2272 r2272Den 2304 404 45 := @join r2272Packed 2272 r2272Den 2304 256 148 25 20 r2272S2304N256 r2272S2560N148
theorem r2272Part3 : Budget r2272Packed 2272 r2272Den 2304 404 45 := r2272S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
