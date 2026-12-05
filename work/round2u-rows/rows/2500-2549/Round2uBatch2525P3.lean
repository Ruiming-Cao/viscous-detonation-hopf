import Round2uBatch2525Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2525G144 : Budget r2525Packed 2525 r2525Den 2304 16 1 := by decide +kernel
private theorem r2525G145 : Budget r2525Packed 2525 r2525Den 2320 16 1 := by decide +kernel
private theorem r2525G146 : Budget r2525Packed 2525 r2525Den 2336 16 1 := by decide +kernel
private theorem r2525G147 : Budget r2525Packed 2525 r2525Den 2352 16 1 := by decide +kernel
private theorem r2525G148 : Budget r2525Packed 2525 r2525Den 2368 16 7 := by decide +kernel
private theorem r2525G149 : Budget r2525Packed 2525 r2525Den 2384 16 200 := by decide +kernel
private theorem r2525G150 : Budget r2525Packed 2525 r2525Den 2400 16 82 := by decide +kernel
private theorem r2525G151 : Budget r2525Packed 2525 r2525Den 2416 16 129 := by decide +kernel
private theorem r2525G152 : Budget r2525Packed 2525 r2525Den 2432 16 103 := by decide +kernel
private theorem r2525G153 : Budget r2525Packed 2525 r2525Den 2448 16 50 := by decide +kernel
private theorem r2525G154 : Budget r2525Packed 2525 r2525Den 2464 16 31 := by decide +kernel
private theorem r2525G155 : Budget r2525Packed 2525 r2525Den 2480 16 57 := by decide +kernel
private theorem r2525G156 : Budget r2525Packed 2525 r2525Den 2496 16 107 := by decide +kernel
private theorem r2525G157 : Budget r2525Packed 2525 r2525Den 2512 16 89 := by decide +kernel
private theorem r2525G158 : Budget r2525Packed 2525 r2525Den 2528 16 80 := by decide +kernel
private theorem r2525G159 : Budget r2525Packed 2525 r2525Den 2544 16 119 := by decide +kernel
private theorem r2525G160 : Budget r2525Packed 2525 r2525Den 2560 16 121 := by decide +kernel
private theorem r2525G161 : Budget r2525Packed 2525 r2525Den 2576 16 104 := by decide +kernel
private theorem r2525G162 : Budget r2525Packed 2525 r2525Den 2592 16 178 := by decide +kernel
private theorem r2525G163 : Budget r2525Packed 2525 r2525Den 2608 16 289 := by decide +kernel
private theorem r2525G164 : Budget r2525Packed 2525 r2525Den 2624 16 252 := by decide +kernel
private theorem r2525G165 : Budget r2525Packed 2525 r2525Den 2640 16 454 := by decide +kernel
private theorem r2525G166 : Budget r2525Packed 2525 r2525Den 2656 16 599 := by decide +kernel
private theorem r2525G167 : Budget r2525Packed 2525 r2525Den 2672 16 367 := by decide +kernel
private theorem r2525G168 : Budget r2525Packed 2525 r2525Den 2688 16 11 := by decide +kernel
private theorem r2525G169 : Budget r2525Packed 2525 r2525Den 2704 4 0 := by decide +kernel
private theorem r2525S2304N32 : Budget r2525Packed 2525 r2525Den 2304 32 2 := @join r2525Packed 2525 r2525Den 2304 16 16 1 1 r2525G144 r2525G145
private theorem r2525S2336N32 : Budget r2525Packed 2525 r2525Den 2336 32 2 := @join r2525Packed 2525 r2525Den 2336 16 16 1 1 r2525G146 r2525G147
private theorem r2525S2368N32 : Budget r2525Packed 2525 r2525Den 2368 32 207 := @join r2525Packed 2525 r2525Den 2368 16 16 7 200 r2525G148 r2525G149
private theorem r2525S2400N32 : Budget r2525Packed 2525 r2525Den 2400 32 211 := @join r2525Packed 2525 r2525Den 2400 16 16 82 129 r2525G150 r2525G151
private theorem r2525S2432N32 : Budget r2525Packed 2525 r2525Den 2432 32 153 := @join r2525Packed 2525 r2525Den 2432 16 16 103 50 r2525G152 r2525G153
private theorem r2525S2464N32 : Budget r2525Packed 2525 r2525Den 2464 32 88 := @join r2525Packed 2525 r2525Den 2464 16 16 31 57 r2525G154 r2525G155
private theorem r2525S2496N32 : Budget r2525Packed 2525 r2525Den 2496 32 196 := @join r2525Packed 2525 r2525Den 2496 16 16 107 89 r2525G156 r2525G157
private theorem r2525S2528N32 : Budget r2525Packed 2525 r2525Den 2528 32 199 := @join r2525Packed 2525 r2525Den 2528 16 16 80 119 r2525G158 r2525G159
private theorem r2525S2560N32 : Budget r2525Packed 2525 r2525Den 2560 32 225 := @join r2525Packed 2525 r2525Den 2560 16 16 121 104 r2525G160 r2525G161
private theorem r2525S2592N32 : Budget r2525Packed 2525 r2525Den 2592 32 467 := @join r2525Packed 2525 r2525Den 2592 16 16 178 289 r2525G162 r2525G163
private theorem r2525S2624N32 : Budget r2525Packed 2525 r2525Den 2624 32 706 := @join r2525Packed 2525 r2525Den 2624 16 16 252 454 r2525G164 r2525G165
private theorem r2525S2656N32 : Budget r2525Packed 2525 r2525Den 2656 32 966 := @join r2525Packed 2525 r2525Den 2656 16 16 599 367 r2525G166 r2525G167
private theorem r2525S2688N20 : Budget r2525Packed 2525 r2525Den 2688 20 11 := @join r2525Packed 2525 r2525Den 2688 16 4 11 0 r2525G168 r2525G169
private theorem r2525S2304N64 : Budget r2525Packed 2525 r2525Den 2304 64 4 := @join r2525Packed 2525 r2525Den 2304 32 32 2 2 r2525S2304N32 r2525S2336N32
private theorem r2525S2368N64 : Budget r2525Packed 2525 r2525Den 2368 64 418 := @join r2525Packed 2525 r2525Den 2368 32 32 207 211 r2525S2368N32 r2525S2400N32
private theorem r2525S2432N64 : Budget r2525Packed 2525 r2525Den 2432 64 241 := @join r2525Packed 2525 r2525Den 2432 32 32 153 88 r2525S2432N32 r2525S2464N32
private theorem r2525S2496N64 : Budget r2525Packed 2525 r2525Den 2496 64 395 := @join r2525Packed 2525 r2525Den 2496 32 32 196 199 r2525S2496N32 r2525S2528N32
private theorem r2525S2560N64 : Budget r2525Packed 2525 r2525Den 2560 64 692 := @join r2525Packed 2525 r2525Den 2560 32 32 225 467 r2525S2560N32 r2525S2592N32
private theorem r2525S2624N64 : Budget r2525Packed 2525 r2525Den 2624 64 1672 := @join r2525Packed 2525 r2525Den 2624 32 32 706 966 r2525S2624N32 r2525S2656N32
private theorem r2525S2304N128 : Budget r2525Packed 2525 r2525Den 2304 128 422 := @join r2525Packed 2525 r2525Den 2304 64 64 4 418 r2525S2304N64 r2525S2368N64
private theorem r2525S2432N128 : Budget r2525Packed 2525 r2525Den 2432 128 636 := @join r2525Packed 2525 r2525Den 2432 64 64 241 395 r2525S2432N64 r2525S2496N64
private theorem r2525S2560N128 : Budget r2525Packed 2525 r2525Den 2560 128 2364 := @join r2525Packed 2525 r2525Den 2560 64 64 692 1672 r2525S2560N64 r2525S2624N64
private theorem r2525S2304N256 : Budget r2525Packed 2525 r2525Den 2304 256 1058 := @join r2525Packed 2525 r2525Den 2304 128 128 422 636 r2525S2304N128 r2525S2432N128
private theorem r2525S2560N148 : Budget r2525Packed 2525 r2525Den 2560 148 2375 := @join r2525Packed 2525 r2525Den 2560 128 20 2364 11 r2525S2560N128 r2525S2688N20
private theorem r2525S2304N404 : Budget r2525Packed 2525 r2525Den 2304 404 3433 := @join r2525Packed 2525 r2525Den 2304 256 148 1058 2375 r2525S2304N256 r2525S2560N148
theorem r2525Part3 : Budget r2525Packed 2525 r2525Den 2304 404 3433 := r2525S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
