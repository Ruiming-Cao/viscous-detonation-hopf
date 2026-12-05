import Round2uBatch2342Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2342G144 : Budget r2342Packed 2342 r2342Den 2304 16 3 := by decide +kernel
private theorem r2342G145 : Budget r2342Packed 2342 r2342Den 2320 16 19 := by decide +kernel
private theorem r2342G146 : Budget r2342Packed 2342 r2342Den 2336 16 29 := by decide +kernel
private theorem r2342G147 : Budget r2342Packed 2342 r2342Den 2352 16 32 := by decide +kernel
private theorem r2342G148 : Budget r2342Packed 2342 r2342Den 2368 16 31 := by decide +kernel
private theorem r2342G149 : Budget r2342Packed 2342 r2342Den 2384 16 17 := by decide +kernel
private theorem r2342G150 : Budget r2342Packed 2342 r2342Den 2400 16 14 := by decide +kernel
private theorem r2342G151 : Budget r2342Packed 2342 r2342Den 2416 16 6 := by decide +kernel
private theorem r2342G152 : Budget r2342Packed 2342 r2342Den 2432 16 11 := by decide +kernel
private theorem r2342G153 : Budget r2342Packed 2342 r2342Den 2448 16 7 := by decide +kernel
private theorem r2342G154 : Budget r2342Packed 2342 r2342Den 2464 16 7 := by decide +kernel
private theorem r2342G155 : Budget r2342Packed 2342 r2342Den 2480 16 8 := by decide +kernel
private theorem r2342G156 : Budget r2342Packed 2342 r2342Den 2496 16 8 := by decide +kernel
private theorem r2342G157 : Budget r2342Packed 2342 r2342Den 2512 16 6 := by decide +kernel
private theorem r2342G158 : Budget r2342Packed 2342 r2342Den 2528 16 11 := by decide +kernel
private theorem r2342G159 : Budget r2342Packed 2342 r2342Den 2544 16 12 := by decide +kernel
private theorem r2342G160 : Budget r2342Packed 2342 r2342Den 2560 16 27 := by decide +kernel
private theorem r2342G161 : Budget r2342Packed 2342 r2342Den 2576 16 21 := by decide +kernel
private theorem r2342G162 : Budget r2342Packed 2342 r2342Den 2592 16 21 := by decide +kernel
private theorem r2342G163 : Budget r2342Packed 2342 r2342Den 2608 16 28 := by decide +kernel
private theorem r2342G164 : Budget r2342Packed 2342 r2342Den 2624 16 34 := by decide +kernel
private theorem r2342G165 : Budget r2342Packed 2342 r2342Den 2640 16 46 := by decide +kernel
private theorem r2342G166 : Budget r2342Packed 2342 r2342Den 2656 16 82 := by decide +kernel
private theorem r2342G167 : Budget r2342Packed 2342 r2342Den 2672 16 67 := by decide +kernel
private theorem r2342G168 : Budget r2342Packed 2342 r2342Den 2688 16 2 := by decide +kernel
private theorem r2342G169 : Budget r2342Packed 2342 r2342Den 2704 4 0 := by decide +kernel
private theorem r2342S2304N32 : Budget r2342Packed 2342 r2342Den 2304 32 22 := @join r2342Packed 2342 r2342Den 2304 16 16 3 19 r2342G144 r2342G145
private theorem r2342S2336N32 : Budget r2342Packed 2342 r2342Den 2336 32 61 := @join r2342Packed 2342 r2342Den 2336 16 16 29 32 r2342G146 r2342G147
private theorem r2342S2368N32 : Budget r2342Packed 2342 r2342Den 2368 32 48 := @join r2342Packed 2342 r2342Den 2368 16 16 31 17 r2342G148 r2342G149
private theorem r2342S2400N32 : Budget r2342Packed 2342 r2342Den 2400 32 20 := @join r2342Packed 2342 r2342Den 2400 16 16 14 6 r2342G150 r2342G151
private theorem r2342S2432N32 : Budget r2342Packed 2342 r2342Den 2432 32 18 := @join r2342Packed 2342 r2342Den 2432 16 16 11 7 r2342G152 r2342G153
private theorem r2342S2464N32 : Budget r2342Packed 2342 r2342Den 2464 32 15 := @join r2342Packed 2342 r2342Den 2464 16 16 7 8 r2342G154 r2342G155
private theorem r2342S2496N32 : Budget r2342Packed 2342 r2342Den 2496 32 14 := @join r2342Packed 2342 r2342Den 2496 16 16 8 6 r2342G156 r2342G157
private theorem r2342S2528N32 : Budget r2342Packed 2342 r2342Den 2528 32 23 := @join r2342Packed 2342 r2342Den 2528 16 16 11 12 r2342G158 r2342G159
private theorem r2342S2560N32 : Budget r2342Packed 2342 r2342Den 2560 32 48 := @join r2342Packed 2342 r2342Den 2560 16 16 27 21 r2342G160 r2342G161
private theorem r2342S2592N32 : Budget r2342Packed 2342 r2342Den 2592 32 49 := @join r2342Packed 2342 r2342Den 2592 16 16 21 28 r2342G162 r2342G163
private theorem r2342S2624N32 : Budget r2342Packed 2342 r2342Den 2624 32 80 := @join r2342Packed 2342 r2342Den 2624 16 16 34 46 r2342G164 r2342G165
private theorem r2342S2656N32 : Budget r2342Packed 2342 r2342Den 2656 32 149 := @join r2342Packed 2342 r2342Den 2656 16 16 82 67 r2342G166 r2342G167
private theorem r2342S2688N20 : Budget r2342Packed 2342 r2342Den 2688 20 2 := @join r2342Packed 2342 r2342Den 2688 16 4 2 0 r2342G168 r2342G169
private theorem r2342S2304N64 : Budget r2342Packed 2342 r2342Den 2304 64 83 := @join r2342Packed 2342 r2342Den 2304 32 32 22 61 r2342S2304N32 r2342S2336N32
private theorem r2342S2368N64 : Budget r2342Packed 2342 r2342Den 2368 64 68 := @join r2342Packed 2342 r2342Den 2368 32 32 48 20 r2342S2368N32 r2342S2400N32
private theorem r2342S2432N64 : Budget r2342Packed 2342 r2342Den 2432 64 33 := @join r2342Packed 2342 r2342Den 2432 32 32 18 15 r2342S2432N32 r2342S2464N32
private theorem r2342S2496N64 : Budget r2342Packed 2342 r2342Den 2496 64 37 := @join r2342Packed 2342 r2342Den 2496 32 32 14 23 r2342S2496N32 r2342S2528N32
private theorem r2342S2560N64 : Budget r2342Packed 2342 r2342Den 2560 64 97 := @join r2342Packed 2342 r2342Den 2560 32 32 48 49 r2342S2560N32 r2342S2592N32
private theorem r2342S2624N64 : Budget r2342Packed 2342 r2342Den 2624 64 229 := @join r2342Packed 2342 r2342Den 2624 32 32 80 149 r2342S2624N32 r2342S2656N32
private theorem r2342S2304N128 : Budget r2342Packed 2342 r2342Den 2304 128 151 := @join r2342Packed 2342 r2342Den 2304 64 64 83 68 r2342S2304N64 r2342S2368N64
private theorem r2342S2432N128 : Budget r2342Packed 2342 r2342Den 2432 128 70 := @join r2342Packed 2342 r2342Den 2432 64 64 33 37 r2342S2432N64 r2342S2496N64
private theorem r2342S2560N128 : Budget r2342Packed 2342 r2342Den 2560 128 326 := @join r2342Packed 2342 r2342Den 2560 64 64 97 229 r2342S2560N64 r2342S2624N64
private theorem r2342S2304N256 : Budget r2342Packed 2342 r2342Den 2304 256 221 := @join r2342Packed 2342 r2342Den 2304 128 128 151 70 r2342S2304N128 r2342S2432N128
private theorem r2342S2560N148 : Budget r2342Packed 2342 r2342Den 2560 148 328 := @join r2342Packed 2342 r2342Den 2560 128 20 326 2 r2342S2560N128 r2342S2688N20
private theorem r2342S2304N404 : Budget r2342Packed 2342 r2342Den 2304 404 549 := @join r2342Packed 2342 r2342Den 2304 256 148 221 328 r2342S2304N256 r2342S2560N148
theorem r2342Part3 : Budget r2342Packed 2342 r2342Den 2304 404 549 := r2342S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
