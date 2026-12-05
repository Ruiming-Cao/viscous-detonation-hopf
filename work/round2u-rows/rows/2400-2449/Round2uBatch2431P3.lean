import Round2uBatch2431Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2431G144 : Budget r2431Packed 2431 r2431Den 2304 16 1 := by decide +kernel
private theorem r2431G145 : Budget r2431Packed 2431 r2431Den 2320 16 1 := by decide +kernel
private theorem r2431G146 : Budget r2431Packed 2431 r2431Den 2336 16 1 := by decide +kernel
private theorem r2431G147 : Budget r2431Packed 2431 r2431Den 2352 16 1 := by decide +kernel
private theorem r2431G148 : Budget r2431Packed 2431 r2431Den 2368 16 1 := by decide +kernel
private theorem r2431G149 : Budget r2431Packed 2431 r2431Den 2384 16 44 := by decide +kernel
private theorem r2431G150 : Budget r2431Packed 2431 r2431Den 2400 16 23 := by decide +kernel
private theorem r2431G151 : Budget r2431Packed 2431 r2431Den 2416 16 26 := by decide +kernel
private theorem r2431G152 : Budget r2431Packed 2431 r2431Den 2432 16 17 := by decide +kernel
private theorem r2431G153 : Budget r2431Packed 2431 r2431Den 2448 16 21 := by decide +kernel
private theorem r2431G154 : Budget r2431Packed 2431 r2431Den 2464 16 11 := by decide +kernel
private theorem r2431G155 : Budget r2431Packed 2431 r2431Den 2480 16 17 := by decide +kernel
private theorem r2431G156 : Budget r2431Packed 2431 r2431Den 2496 16 14 := by decide +kernel
private theorem r2431G157 : Budget r2431Packed 2431 r2431Den 2512 16 11 := by decide +kernel
private theorem r2431G158 : Budget r2431Packed 2431 r2431Den 2528 16 20 := by decide +kernel
private theorem r2431G159 : Budget r2431Packed 2431 r2431Den 2544 16 45 := by decide +kernel
private theorem r2431G160 : Budget r2431Packed 2431 r2431Den 2560 16 43 := by decide +kernel
private theorem r2431G161 : Budget r2431Packed 2431 r2431Den 2576 16 54 := by decide +kernel
private theorem r2431G162 : Budget r2431Packed 2431 r2431Den 2592 16 82 := by decide +kernel
private theorem r2431G163 : Budget r2431Packed 2431 r2431Den 2608 16 59 := by decide +kernel
private theorem r2431G164 : Budget r2431Packed 2431 r2431Den 2624 16 62 := by decide +kernel
private theorem r2431G165 : Budget r2431Packed 2431 r2431Den 2640 16 200 := by decide +kernel
private theorem r2431G166 : Budget r2431Packed 2431 r2431Den 2656 16 133 := by decide +kernel
private theorem r2431G167 : Budget r2431Packed 2431 r2431Den 2672 16 298 := by decide +kernel
private theorem r2431G168 : Budget r2431Packed 2431 r2431Den 2688 16 5 := by decide +kernel
private theorem r2431G169 : Budget r2431Packed 2431 r2431Den 2704 4 0 := by decide +kernel
private theorem r2431S2304N32 : Budget r2431Packed 2431 r2431Den 2304 32 2 := @join r2431Packed 2431 r2431Den 2304 16 16 1 1 r2431G144 r2431G145
private theorem r2431S2336N32 : Budget r2431Packed 2431 r2431Den 2336 32 2 := @join r2431Packed 2431 r2431Den 2336 16 16 1 1 r2431G146 r2431G147
private theorem r2431S2368N32 : Budget r2431Packed 2431 r2431Den 2368 32 45 := @join r2431Packed 2431 r2431Den 2368 16 16 1 44 r2431G148 r2431G149
private theorem r2431S2400N32 : Budget r2431Packed 2431 r2431Den 2400 32 49 := @join r2431Packed 2431 r2431Den 2400 16 16 23 26 r2431G150 r2431G151
private theorem r2431S2432N32 : Budget r2431Packed 2431 r2431Den 2432 32 38 := @join r2431Packed 2431 r2431Den 2432 16 16 17 21 r2431G152 r2431G153
private theorem r2431S2464N32 : Budget r2431Packed 2431 r2431Den 2464 32 28 := @join r2431Packed 2431 r2431Den 2464 16 16 11 17 r2431G154 r2431G155
private theorem r2431S2496N32 : Budget r2431Packed 2431 r2431Den 2496 32 25 := @join r2431Packed 2431 r2431Den 2496 16 16 14 11 r2431G156 r2431G157
private theorem r2431S2528N32 : Budget r2431Packed 2431 r2431Den 2528 32 65 := @join r2431Packed 2431 r2431Den 2528 16 16 20 45 r2431G158 r2431G159
private theorem r2431S2560N32 : Budget r2431Packed 2431 r2431Den 2560 32 97 := @join r2431Packed 2431 r2431Den 2560 16 16 43 54 r2431G160 r2431G161
private theorem r2431S2592N32 : Budget r2431Packed 2431 r2431Den 2592 32 141 := @join r2431Packed 2431 r2431Den 2592 16 16 82 59 r2431G162 r2431G163
private theorem r2431S2624N32 : Budget r2431Packed 2431 r2431Den 2624 32 262 := @join r2431Packed 2431 r2431Den 2624 16 16 62 200 r2431G164 r2431G165
private theorem r2431S2656N32 : Budget r2431Packed 2431 r2431Den 2656 32 431 := @join r2431Packed 2431 r2431Den 2656 16 16 133 298 r2431G166 r2431G167
private theorem r2431S2688N20 : Budget r2431Packed 2431 r2431Den 2688 20 5 := @join r2431Packed 2431 r2431Den 2688 16 4 5 0 r2431G168 r2431G169
private theorem r2431S2304N64 : Budget r2431Packed 2431 r2431Den 2304 64 4 := @join r2431Packed 2431 r2431Den 2304 32 32 2 2 r2431S2304N32 r2431S2336N32
private theorem r2431S2368N64 : Budget r2431Packed 2431 r2431Den 2368 64 94 := @join r2431Packed 2431 r2431Den 2368 32 32 45 49 r2431S2368N32 r2431S2400N32
private theorem r2431S2432N64 : Budget r2431Packed 2431 r2431Den 2432 64 66 := @join r2431Packed 2431 r2431Den 2432 32 32 38 28 r2431S2432N32 r2431S2464N32
private theorem r2431S2496N64 : Budget r2431Packed 2431 r2431Den 2496 64 90 := @join r2431Packed 2431 r2431Den 2496 32 32 25 65 r2431S2496N32 r2431S2528N32
private theorem r2431S2560N64 : Budget r2431Packed 2431 r2431Den 2560 64 238 := @join r2431Packed 2431 r2431Den 2560 32 32 97 141 r2431S2560N32 r2431S2592N32
private theorem r2431S2624N64 : Budget r2431Packed 2431 r2431Den 2624 64 693 := @join r2431Packed 2431 r2431Den 2624 32 32 262 431 r2431S2624N32 r2431S2656N32
private theorem r2431S2304N128 : Budget r2431Packed 2431 r2431Den 2304 128 98 := @join r2431Packed 2431 r2431Den 2304 64 64 4 94 r2431S2304N64 r2431S2368N64
private theorem r2431S2432N128 : Budget r2431Packed 2431 r2431Den 2432 128 156 := @join r2431Packed 2431 r2431Den 2432 64 64 66 90 r2431S2432N64 r2431S2496N64
private theorem r2431S2560N128 : Budget r2431Packed 2431 r2431Den 2560 128 931 := @join r2431Packed 2431 r2431Den 2560 64 64 238 693 r2431S2560N64 r2431S2624N64
private theorem r2431S2304N256 : Budget r2431Packed 2431 r2431Den 2304 256 254 := @join r2431Packed 2431 r2431Den 2304 128 128 98 156 r2431S2304N128 r2431S2432N128
private theorem r2431S2560N148 : Budget r2431Packed 2431 r2431Den 2560 148 936 := @join r2431Packed 2431 r2431Den 2560 128 20 931 5 r2431S2560N128 r2431S2688N20
private theorem r2431S2304N404 : Budget r2431Packed 2431 r2431Den 2304 404 1190 := @join r2431Packed 2431 r2431Den 2304 256 148 254 936 r2431S2304N256 r2431S2560N148
theorem r2431Part3 : Budget r2431Packed 2431 r2431Den 2304 404 1190 := r2431S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
