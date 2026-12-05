import Round2uBatch2440Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2440G144 : Budget r2440Packed 2440 r2440Den 2304 16 1 := by decide +kernel
private theorem r2440G145 : Budget r2440Packed 2440 r2440Den 2320 16 1 := by decide +kernel
private theorem r2440G146 : Budget r2440Packed 2440 r2440Den 2336 16 1 := by decide +kernel
private theorem r2440G147 : Budget r2440Packed 2440 r2440Den 2352 16 1 := by decide +kernel
private theorem r2440G148 : Budget r2440Packed 2440 r2440Den 2368 16 1 := by decide +kernel
private theorem r2440G149 : Budget r2440Packed 2440 r2440Den 2384 16 31 := by decide +kernel
private theorem r2440G150 : Budget r2440Packed 2440 r2440Den 2400 16 25 := by decide +kernel
private theorem r2440G151 : Budget r2440Packed 2440 r2440Den 2416 16 15 := by decide +kernel
private theorem r2440G152 : Budget r2440Packed 2440 r2440Den 2432 16 21 := by decide +kernel
private theorem r2440G153 : Budget r2440Packed 2440 r2440Den 2448 16 7 := by decide +kernel
private theorem r2440G154 : Budget r2440Packed 2440 r2440Den 2464 16 11 := by decide +kernel
private theorem r2440G155 : Budget r2440Packed 2440 r2440Den 2480 16 8 := by decide +kernel
private theorem r2440G156 : Budget r2440Packed 2440 r2440Den 2496 16 12 := by decide +kernel
private theorem r2440G157 : Budget r2440Packed 2440 r2440Den 2512 16 13 := by decide +kernel
private theorem r2440G158 : Budget r2440Packed 2440 r2440Den 2528 16 14 := by decide +kernel
private theorem r2440G159 : Budget r2440Packed 2440 r2440Den 2544 16 53 := by decide +kernel
private theorem r2440G160 : Budget r2440Packed 2440 r2440Den 2560 16 46 := by decide +kernel
private theorem r2440G161 : Budget r2440Packed 2440 r2440Den 2576 16 42 := by decide +kernel
private theorem r2440G162 : Budget r2440Packed 2440 r2440Den 2592 16 55 := by decide +kernel
private theorem r2440G163 : Budget r2440Packed 2440 r2440Den 2608 16 90 := by decide +kernel
private theorem r2440G164 : Budget r2440Packed 2440 r2440Den 2624 16 133 := by decide +kernel
private theorem r2440G165 : Budget r2440Packed 2440 r2440Den 2640 16 82 := by decide +kernel
private theorem r2440G166 : Budget r2440Packed 2440 r2440Den 2656 16 161 := by decide +kernel
private theorem r2440G167 : Budget r2440Packed 2440 r2440Den 2672 16 65 := by decide +kernel
private theorem r2440G168 : Budget r2440Packed 2440 r2440Den 2688 16 4 := by decide +kernel
private theorem r2440G169 : Budget r2440Packed 2440 r2440Den 2704 4 0 := by decide +kernel
private theorem r2440S2304N32 : Budget r2440Packed 2440 r2440Den 2304 32 2 := @join r2440Packed 2440 r2440Den 2304 16 16 1 1 r2440G144 r2440G145
private theorem r2440S2336N32 : Budget r2440Packed 2440 r2440Den 2336 32 2 := @join r2440Packed 2440 r2440Den 2336 16 16 1 1 r2440G146 r2440G147
private theorem r2440S2368N32 : Budget r2440Packed 2440 r2440Den 2368 32 32 := @join r2440Packed 2440 r2440Den 2368 16 16 1 31 r2440G148 r2440G149
private theorem r2440S2400N32 : Budget r2440Packed 2440 r2440Den 2400 32 40 := @join r2440Packed 2440 r2440Den 2400 16 16 25 15 r2440G150 r2440G151
private theorem r2440S2432N32 : Budget r2440Packed 2440 r2440Den 2432 32 28 := @join r2440Packed 2440 r2440Den 2432 16 16 21 7 r2440G152 r2440G153
private theorem r2440S2464N32 : Budget r2440Packed 2440 r2440Den 2464 32 19 := @join r2440Packed 2440 r2440Den 2464 16 16 11 8 r2440G154 r2440G155
private theorem r2440S2496N32 : Budget r2440Packed 2440 r2440Den 2496 32 25 := @join r2440Packed 2440 r2440Den 2496 16 16 12 13 r2440G156 r2440G157
private theorem r2440S2528N32 : Budget r2440Packed 2440 r2440Den 2528 32 67 := @join r2440Packed 2440 r2440Den 2528 16 16 14 53 r2440G158 r2440G159
private theorem r2440S2560N32 : Budget r2440Packed 2440 r2440Den 2560 32 88 := @join r2440Packed 2440 r2440Den 2560 16 16 46 42 r2440G160 r2440G161
private theorem r2440S2592N32 : Budget r2440Packed 2440 r2440Den 2592 32 145 := @join r2440Packed 2440 r2440Den 2592 16 16 55 90 r2440G162 r2440G163
private theorem r2440S2624N32 : Budget r2440Packed 2440 r2440Den 2624 32 215 := @join r2440Packed 2440 r2440Den 2624 16 16 133 82 r2440G164 r2440G165
private theorem r2440S2656N32 : Budget r2440Packed 2440 r2440Den 2656 32 226 := @join r2440Packed 2440 r2440Den 2656 16 16 161 65 r2440G166 r2440G167
private theorem r2440S2688N20 : Budget r2440Packed 2440 r2440Den 2688 20 4 := @join r2440Packed 2440 r2440Den 2688 16 4 4 0 r2440G168 r2440G169
private theorem r2440S2304N64 : Budget r2440Packed 2440 r2440Den 2304 64 4 := @join r2440Packed 2440 r2440Den 2304 32 32 2 2 r2440S2304N32 r2440S2336N32
private theorem r2440S2368N64 : Budget r2440Packed 2440 r2440Den 2368 64 72 := @join r2440Packed 2440 r2440Den 2368 32 32 32 40 r2440S2368N32 r2440S2400N32
private theorem r2440S2432N64 : Budget r2440Packed 2440 r2440Den 2432 64 47 := @join r2440Packed 2440 r2440Den 2432 32 32 28 19 r2440S2432N32 r2440S2464N32
private theorem r2440S2496N64 : Budget r2440Packed 2440 r2440Den 2496 64 92 := @join r2440Packed 2440 r2440Den 2496 32 32 25 67 r2440S2496N32 r2440S2528N32
private theorem r2440S2560N64 : Budget r2440Packed 2440 r2440Den 2560 64 233 := @join r2440Packed 2440 r2440Den 2560 32 32 88 145 r2440S2560N32 r2440S2592N32
private theorem r2440S2624N64 : Budget r2440Packed 2440 r2440Den 2624 64 441 := @join r2440Packed 2440 r2440Den 2624 32 32 215 226 r2440S2624N32 r2440S2656N32
private theorem r2440S2304N128 : Budget r2440Packed 2440 r2440Den 2304 128 76 := @join r2440Packed 2440 r2440Den 2304 64 64 4 72 r2440S2304N64 r2440S2368N64
private theorem r2440S2432N128 : Budget r2440Packed 2440 r2440Den 2432 128 139 := @join r2440Packed 2440 r2440Den 2432 64 64 47 92 r2440S2432N64 r2440S2496N64
private theorem r2440S2560N128 : Budget r2440Packed 2440 r2440Den 2560 128 674 := @join r2440Packed 2440 r2440Den 2560 64 64 233 441 r2440S2560N64 r2440S2624N64
private theorem r2440S2304N256 : Budget r2440Packed 2440 r2440Den 2304 256 215 := @join r2440Packed 2440 r2440Den 2304 128 128 76 139 r2440S2304N128 r2440S2432N128
private theorem r2440S2560N148 : Budget r2440Packed 2440 r2440Den 2560 148 678 := @join r2440Packed 2440 r2440Den 2560 128 20 674 4 r2440S2560N128 r2440S2688N20
private theorem r2440S2304N404 : Budget r2440Packed 2440 r2440Den 2304 404 893 := @join r2440Packed 2440 r2440Den 2304 256 148 215 678 r2440S2304N256 r2440S2560N148
theorem r2440Part3 : Budget r2440Packed 2440 r2440Den 2304 404 893 := r2440S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
