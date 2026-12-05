import Round2uBatch2472Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2472G144 : Budget r2472Packed 2472 r2472Den 2304 16 1 := by decide +kernel
private theorem r2472G145 : Budget r2472Packed 2472 r2472Den 2320 16 1 := by decide +kernel
private theorem r2472G146 : Budget r2472Packed 2472 r2472Den 2336 16 1 := by decide +kernel
private theorem r2472G147 : Budget r2472Packed 2472 r2472Den 2352 16 1 := by decide +kernel
private theorem r2472G148 : Budget r2472Packed 2472 r2472Den 2368 16 1 := by decide +kernel
private theorem r2472G149 : Budget r2472Packed 2472 r2472Den 2384 16 33 := by decide +kernel
private theorem r2472G150 : Budget r2472Packed 2472 r2472Den 2400 16 32 := by decide +kernel
private theorem r2472G151 : Budget r2472Packed 2472 r2472Den 2416 16 46 := by decide +kernel
private theorem r2472G152 : Budget r2472Packed 2472 r2472Den 2432 16 19 := by decide +kernel
private theorem r2472G153 : Budget r2472Packed 2472 r2472Den 2448 16 22 := by decide +kernel
private theorem r2472G154 : Budget r2472Packed 2472 r2472Den 2464 16 23 := by decide +kernel
private theorem r2472G155 : Budget r2472Packed 2472 r2472Den 2480 16 12 := by decide +kernel
private theorem r2472G156 : Budget r2472Packed 2472 r2472Den 2496 16 25 := by decide +kernel
private theorem r2472G157 : Budget r2472Packed 2472 r2472Den 2512 16 14 := by decide +kernel
private theorem r2472G158 : Budget r2472Packed 2472 r2472Den 2528 16 20 := by decide +kernel
private theorem r2472G159 : Budget r2472Packed 2472 r2472Den 2544 16 52 := by decide +kernel
private theorem r2472G160 : Budget r2472Packed 2472 r2472Den 2560 16 45 := by decide +kernel
private theorem r2472G161 : Budget r2472Packed 2472 r2472Den 2576 16 32 := by decide +kernel
private theorem r2472G162 : Budget r2472Packed 2472 r2472Den 2592 16 53 := by decide +kernel
private theorem r2472G163 : Budget r2472Packed 2472 r2472Den 2608 16 69 := by decide +kernel
private theorem r2472G164 : Budget r2472Packed 2472 r2472Den 2624 16 113 := by decide +kernel
private theorem r2472G165 : Budget r2472Packed 2472 r2472Den 2640 16 112 := by decide +kernel
private theorem r2472G166 : Budget r2472Packed 2472 r2472Den 2656 16 236 := by decide +kernel
private theorem r2472G167 : Budget r2472Packed 2472 r2472Den 2672 16 228 := by decide +kernel
private theorem r2472G168 : Budget r2472Packed 2472 r2472Den 2688 16 4 := by decide +kernel
private theorem r2472G169 : Budget r2472Packed 2472 r2472Den 2704 4 0 := by decide +kernel
private theorem r2472S2304N32 : Budget r2472Packed 2472 r2472Den 2304 32 2 := @join r2472Packed 2472 r2472Den 2304 16 16 1 1 r2472G144 r2472G145
private theorem r2472S2336N32 : Budget r2472Packed 2472 r2472Den 2336 32 2 := @join r2472Packed 2472 r2472Den 2336 16 16 1 1 r2472G146 r2472G147
private theorem r2472S2368N32 : Budget r2472Packed 2472 r2472Den 2368 32 34 := @join r2472Packed 2472 r2472Den 2368 16 16 1 33 r2472G148 r2472G149
private theorem r2472S2400N32 : Budget r2472Packed 2472 r2472Den 2400 32 78 := @join r2472Packed 2472 r2472Den 2400 16 16 32 46 r2472G150 r2472G151
private theorem r2472S2432N32 : Budget r2472Packed 2472 r2472Den 2432 32 41 := @join r2472Packed 2472 r2472Den 2432 16 16 19 22 r2472G152 r2472G153
private theorem r2472S2464N32 : Budget r2472Packed 2472 r2472Den 2464 32 35 := @join r2472Packed 2472 r2472Den 2464 16 16 23 12 r2472G154 r2472G155
private theorem r2472S2496N32 : Budget r2472Packed 2472 r2472Den 2496 32 39 := @join r2472Packed 2472 r2472Den 2496 16 16 25 14 r2472G156 r2472G157
private theorem r2472S2528N32 : Budget r2472Packed 2472 r2472Den 2528 32 72 := @join r2472Packed 2472 r2472Den 2528 16 16 20 52 r2472G158 r2472G159
private theorem r2472S2560N32 : Budget r2472Packed 2472 r2472Den 2560 32 77 := @join r2472Packed 2472 r2472Den 2560 16 16 45 32 r2472G160 r2472G161
private theorem r2472S2592N32 : Budget r2472Packed 2472 r2472Den 2592 32 122 := @join r2472Packed 2472 r2472Den 2592 16 16 53 69 r2472G162 r2472G163
private theorem r2472S2624N32 : Budget r2472Packed 2472 r2472Den 2624 32 225 := @join r2472Packed 2472 r2472Den 2624 16 16 113 112 r2472G164 r2472G165
private theorem r2472S2656N32 : Budget r2472Packed 2472 r2472Den 2656 32 464 := @join r2472Packed 2472 r2472Den 2656 16 16 236 228 r2472G166 r2472G167
private theorem r2472S2688N20 : Budget r2472Packed 2472 r2472Den 2688 20 4 := @join r2472Packed 2472 r2472Den 2688 16 4 4 0 r2472G168 r2472G169
private theorem r2472S2304N64 : Budget r2472Packed 2472 r2472Den 2304 64 4 := @join r2472Packed 2472 r2472Den 2304 32 32 2 2 r2472S2304N32 r2472S2336N32
private theorem r2472S2368N64 : Budget r2472Packed 2472 r2472Den 2368 64 112 := @join r2472Packed 2472 r2472Den 2368 32 32 34 78 r2472S2368N32 r2472S2400N32
private theorem r2472S2432N64 : Budget r2472Packed 2472 r2472Den 2432 64 76 := @join r2472Packed 2472 r2472Den 2432 32 32 41 35 r2472S2432N32 r2472S2464N32
private theorem r2472S2496N64 : Budget r2472Packed 2472 r2472Den 2496 64 111 := @join r2472Packed 2472 r2472Den 2496 32 32 39 72 r2472S2496N32 r2472S2528N32
private theorem r2472S2560N64 : Budget r2472Packed 2472 r2472Den 2560 64 199 := @join r2472Packed 2472 r2472Den 2560 32 32 77 122 r2472S2560N32 r2472S2592N32
private theorem r2472S2624N64 : Budget r2472Packed 2472 r2472Den 2624 64 689 := @join r2472Packed 2472 r2472Den 2624 32 32 225 464 r2472S2624N32 r2472S2656N32
private theorem r2472S2304N128 : Budget r2472Packed 2472 r2472Den 2304 128 116 := @join r2472Packed 2472 r2472Den 2304 64 64 4 112 r2472S2304N64 r2472S2368N64
private theorem r2472S2432N128 : Budget r2472Packed 2472 r2472Den 2432 128 187 := @join r2472Packed 2472 r2472Den 2432 64 64 76 111 r2472S2432N64 r2472S2496N64
private theorem r2472S2560N128 : Budget r2472Packed 2472 r2472Den 2560 128 888 := @join r2472Packed 2472 r2472Den 2560 64 64 199 689 r2472S2560N64 r2472S2624N64
private theorem r2472S2304N256 : Budget r2472Packed 2472 r2472Den 2304 256 303 := @join r2472Packed 2472 r2472Den 2304 128 128 116 187 r2472S2304N128 r2472S2432N128
private theorem r2472S2560N148 : Budget r2472Packed 2472 r2472Den 2560 148 892 := @join r2472Packed 2472 r2472Den 2560 128 20 888 4 r2472S2560N128 r2472S2688N20
private theorem r2472S2304N404 : Budget r2472Packed 2472 r2472Den 2304 404 1195 := @join r2472Packed 2472 r2472Den 2304 256 148 303 892 r2472S2304N256 r2472S2560N148
theorem r2472Part3 : Budget r2472Packed 2472 r2472Den 2304 404 1195 := r2472S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
