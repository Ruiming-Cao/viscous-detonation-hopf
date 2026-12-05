import Round2uBatch2565Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2565G144 : Budget r2565Packed 2565 r2565Den 2304 16 1 := by decide +kernel
private theorem r2565G145 : Budget r2565Packed 2565 r2565Den 2320 16 1 := by decide +kernel
private theorem r2565G146 : Budget r2565Packed 2565 r2565Den 2336 16 1 := by decide +kernel
private theorem r2565G147 : Budget r2565Packed 2565 r2565Den 2352 16 1 := by decide +kernel
private theorem r2565G148 : Budget r2565Packed 2565 r2565Den 2368 16 1 := by decide +kernel
private theorem r2565G149 : Budget r2565Packed 2565 r2565Den 2384 16 110 := by decide +kernel
private theorem r2565G150 : Budget r2565Packed 2565 r2565Den 2400 16 58 := by decide +kernel
private theorem r2565G151 : Budget r2565Packed 2565 r2565Den 2416 16 93 := by decide +kernel
private theorem r2565G152 : Budget r2565Packed 2565 r2565Den 2432 16 48 := by decide +kernel
private theorem r2565G153 : Budget r2565Packed 2565 r2565Den 2448 16 50 := by decide +kernel
private theorem r2565G154 : Budget r2565Packed 2565 r2565Den 2464 16 29 := by decide +kernel
private theorem r2565G155 : Budget r2565Packed 2565 r2565Den 2480 16 37 := by decide +kernel
private theorem r2565G156 : Budget r2565Packed 2565 r2565Den 2496 16 55 := by decide +kernel
private theorem r2565G157 : Budget r2565Packed 2565 r2565Den 2512 16 80 := by decide +kernel
private theorem r2565G158 : Budget r2565Packed 2565 r2565Den 2528 16 66 := by decide +kernel
private theorem r2565G159 : Budget r2565Packed 2565 r2565Den 2544 16 140 := by decide +kernel
private theorem r2565G160 : Budget r2565Packed 2565 r2565Den 2560 16 50 := by decide +kernel
private theorem r2565G161 : Budget r2565Packed 2565 r2565Den 2576 16 122 := by decide +kernel
private theorem r2565G162 : Budget r2565Packed 2565 r2565Den 2592 16 163 := by decide +kernel
private theorem r2565G163 : Budget r2565Packed 2565 r2565Den 2608 16 270 := by decide +kernel
private theorem r2565G164 : Budget r2565Packed 2565 r2565Den 2624 16 197 := by decide +kernel
private theorem r2565G165 : Budget r2565Packed 2565 r2565Den 2640 16 416 := by decide +kernel
private theorem r2565G166 : Budget r2565Packed 2565 r2565Den 2656 16 431 := by decide +kernel
private theorem r2565G167 : Budget r2565Packed 2565 r2565Den 2672 16 357 := by decide +kernel
private theorem r2565G168 : Budget r2565Packed 2565 r2565Den 2688 16 11 := by decide +kernel
private theorem r2565G169 : Budget r2565Packed 2565 r2565Den 2704 4 0 := by decide +kernel
private theorem r2565S2304N32 : Budget r2565Packed 2565 r2565Den 2304 32 2 := @join r2565Packed 2565 r2565Den 2304 16 16 1 1 r2565G144 r2565G145
private theorem r2565S2336N32 : Budget r2565Packed 2565 r2565Den 2336 32 2 := @join r2565Packed 2565 r2565Den 2336 16 16 1 1 r2565G146 r2565G147
private theorem r2565S2368N32 : Budget r2565Packed 2565 r2565Den 2368 32 111 := @join r2565Packed 2565 r2565Den 2368 16 16 1 110 r2565G148 r2565G149
private theorem r2565S2400N32 : Budget r2565Packed 2565 r2565Den 2400 32 151 := @join r2565Packed 2565 r2565Den 2400 16 16 58 93 r2565G150 r2565G151
private theorem r2565S2432N32 : Budget r2565Packed 2565 r2565Den 2432 32 98 := @join r2565Packed 2565 r2565Den 2432 16 16 48 50 r2565G152 r2565G153
private theorem r2565S2464N32 : Budget r2565Packed 2565 r2565Den 2464 32 66 := @join r2565Packed 2565 r2565Den 2464 16 16 29 37 r2565G154 r2565G155
private theorem r2565S2496N32 : Budget r2565Packed 2565 r2565Den 2496 32 135 := @join r2565Packed 2565 r2565Den 2496 16 16 55 80 r2565G156 r2565G157
private theorem r2565S2528N32 : Budget r2565Packed 2565 r2565Den 2528 32 206 := @join r2565Packed 2565 r2565Den 2528 16 16 66 140 r2565G158 r2565G159
private theorem r2565S2560N32 : Budget r2565Packed 2565 r2565Den 2560 32 172 := @join r2565Packed 2565 r2565Den 2560 16 16 50 122 r2565G160 r2565G161
private theorem r2565S2592N32 : Budget r2565Packed 2565 r2565Den 2592 32 433 := @join r2565Packed 2565 r2565Den 2592 16 16 163 270 r2565G162 r2565G163
private theorem r2565S2624N32 : Budget r2565Packed 2565 r2565Den 2624 32 613 := @join r2565Packed 2565 r2565Den 2624 16 16 197 416 r2565G164 r2565G165
private theorem r2565S2656N32 : Budget r2565Packed 2565 r2565Den 2656 32 788 := @join r2565Packed 2565 r2565Den 2656 16 16 431 357 r2565G166 r2565G167
private theorem r2565S2688N20 : Budget r2565Packed 2565 r2565Den 2688 20 11 := @join r2565Packed 2565 r2565Den 2688 16 4 11 0 r2565G168 r2565G169
private theorem r2565S2304N64 : Budget r2565Packed 2565 r2565Den 2304 64 4 := @join r2565Packed 2565 r2565Den 2304 32 32 2 2 r2565S2304N32 r2565S2336N32
private theorem r2565S2368N64 : Budget r2565Packed 2565 r2565Den 2368 64 262 := @join r2565Packed 2565 r2565Den 2368 32 32 111 151 r2565S2368N32 r2565S2400N32
private theorem r2565S2432N64 : Budget r2565Packed 2565 r2565Den 2432 64 164 := @join r2565Packed 2565 r2565Den 2432 32 32 98 66 r2565S2432N32 r2565S2464N32
private theorem r2565S2496N64 : Budget r2565Packed 2565 r2565Den 2496 64 341 := @join r2565Packed 2565 r2565Den 2496 32 32 135 206 r2565S2496N32 r2565S2528N32
private theorem r2565S2560N64 : Budget r2565Packed 2565 r2565Den 2560 64 605 := @join r2565Packed 2565 r2565Den 2560 32 32 172 433 r2565S2560N32 r2565S2592N32
private theorem r2565S2624N64 : Budget r2565Packed 2565 r2565Den 2624 64 1401 := @join r2565Packed 2565 r2565Den 2624 32 32 613 788 r2565S2624N32 r2565S2656N32
private theorem r2565S2304N128 : Budget r2565Packed 2565 r2565Den 2304 128 266 := @join r2565Packed 2565 r2565Den 2304 64 64 4 262 r2565S2304N64 r2565S2368N64
private theorem r2565S2432N128 : Budget r2565Packed 2565 r2565Den 2432 128 505 := @join r2565Packed 2565 r2565Den 2432 64 64 164 341 r2565S2432N64 r2565S2496N64
private theorem r2565S2560N128 : Budget r2565Packed 2565 r2565Den 2560 128 2006 := @join r2565Packed 2565 r2565Den 2560 64 64 605 1401 r2565S2560N64 r2565S2624N64
private theorem r2565S2304N256 : Budget r2565Packed 2565 r2565Den 2304 256 771 := @join r2565Packed 2565 r2565Den 2304 128 128 266 505 r2565S2304N128 r2565S2432N128
private theorem r2565S2560N148 : Budget r2565Packed 2565 r2565Den 2560 148 2017 := @join r2565Packed 2565 r2565Den 2560 128 20 2006 11 r2565S2560N128 r2565S2688N20
private theorem r2565S2304N404 : Budget r2565Packed 2565 r2565Den 2304 404 2788 := @join r2565Packed 2565 r2565Den 2304 256 148 771 2017 r2565S2304N256 r2565S2560N148
theorem r2565Part3 : Budget r2565Packed 2565 r2565Den 2304 404 2788 := r2565S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
