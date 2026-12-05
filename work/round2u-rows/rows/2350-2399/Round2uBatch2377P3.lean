import Round2uBatch2377Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2377G144 : Budget r2377Packed 2377 r2377Den 2304 16 1 := by decide +kernel
private theorem r2377G145 : Budget r2377Packed 2377 r2377Den 2320 16 1 := by decide +kernel
private theorem r2377G146 : Budget r2377Packed 2377 r2377Den 2336 16 1 := by decide +kernel
private theorem r2377G147 : Budget r2377Packed 2377 r2377Den 2352 16 3 := by decide +kernel
private theorem r2377G148 : Budget r2377Packed 2377 r2377Den 2368 16 21 := by decide +kernel
private theorem r2377G149 : Budget r2377Packed 2377 r2377Den 2384 16 24 := by decide +kernel
private theorem r2377G150 : Budget r2377Packed 2377 r2377Den 2400 16 21 := by decide +kernel
private theorem r2377G151 : Budget r2377Packed 2377 r2377Den 2416 16 15 := by decide +kernel
private theorem r2377G152 : Budget r2377Packed 2377 r2377Den 2432 16 18 := by decide +kernel
private theorem r2377G153 : Budget r2377Packed 2377 r2377Den 2448 16 13 := by decide +kernel
private theorem r2377G154 : Budget r2377Packed 2377 r2377Den 2464 16 9 := by decide +kernel
private theorem r2377G155 : Budget r2377Packed 2377 r2377Den 2480 16 6 := by decide +kernel
private theorem r2377G156 : Budget r2377Packed 2377 r2377Den 2496 16 12 := by decide +kernel
private theorem r2377G157 : Budget r2377Packed 2377 r2377Den 2512 16 11 := by decide +kernel
private theorem r2377G158 : Budget r2377Packed 2377 r2377Den 2528 16 15 := by decide +kernel
private theorem r2377G159 : Budget r2377Packed 2377 r2377Den 2544 16 16 := by decide +kernel
private theorem r2377G160 : Budget r2377Packed 2377 r2377Den 2560 16 32 := by decide +kernel
private theorem r2377G161 : Budget r2377Packed 2377 r2377Den 2576 16 25 := by decide +kernel
private theorem r2377G162 : Budget r2377Packed 2377 r2377Den 2592 16 28 := by decide +kernel
private theorem r2377G163 : Budget r2377Packed 2377 r2377Den 2608 16 80 := by decide +kernel
private theorem r2377G164 : Budget r2377Packed 2377 r2377Den 2624 16 53 := by decide +kernel
private theorem r2377G165 : Budget r2377Packed 2377 r2377Den 2640 16 79 := by decide +kernel
private theorem r2377G166 : Budget r2377Packed 2377 r2377Den 2656 16 134 := by decide +kernel
private theorem r2377G167 : Budget r2377Packed 2377 r2377Den 2672 16 93 := by decide +kernel
private theorem r2377G168 : Budget r2377Packed 2377 r2377Den 2688 16 3 := by decide +kernel
private theorem r2377G169 : Budget r2377Packed 2377 r2377Den 2704 4 0 := by decide +kernel
private theorem r2377S2304N32 : Budget r2377Packed 2377 r2377Den 2304 32 2 := @join r2377Packed 2377 r2377Den 2304 16 16 1 1 r2377G144 r2377G145
private theorem r2377S2336N32 : Budget r2377Packed 2377 r2377Den 2336 32 4 := @join r2377Packed 2377 r2377Den 2336 16 16 1 3 r2377G146 r2377G147
private theorem r2377S2368N32 : Budget r2377Packed 2377 r2377Den 2368 32 45 := @join r2377Packed 2377 r2377Den 2368 16 16 21 24 r2377G148 r2377G149
private theorem r2377S2400N32 : Budget r2377Packed 2377 r2377Den 2400 32 36 := @join r2377Packed 2377 r2377Den 2400 16 16 21 15 r2377G150 r2377G151
private theorem r2377S2432N32 : Budget r2377Packed 2377 r2377Den 2432 32 31 := @join r2377Packed 2377 r2377Den 2432 16 16 18 13 r2377G152 r2377G153
private theorem r2377S2464N32 : Budget r2377Packed 2377 r2377Den 2464 32 15 := @join r2377Packed 2377 r2377Den 2464 16 16 9 6 r2377G154 r2377G155
private theorem r2377S2496N32 : Budget r2377Packed 2377 r2377Den 2496 32 23 := @join r2377Packed 2377 r2377Den 2496 16 16 12 11 r2377G156 r2377G157
private theorem r2377S2528N32 : Budget r2377Packed 2377 r2377Den 2528 32 31 := @join r2377Packed 2377 r2377Den 2528 16 16 15 16 r2377G158 r2377G159
private theorem r2377S2560N32 : Budget r2377Packed 2377 r2377Den 2560 32 57 := @join r2377Packed 2377 r2377Den 2560 16 16 32 25 r2377G160 r2377G161
private theorem r2377S2592N32 : Budget r2377Packed 2377 r2377Den 2592 32 108 := @join r2377Packed 2377 r2377Den 2592 16 16 28 80 r2377G162 r2377G163
private theorem r2377S2624N32 : Budget r2377Packed 2377 r2377Den 2624 32 132 := @join r2377Packed 2377 r2377Den 2624 16 16 53 79 r2377G164 r2377G165
private theorem r2377S2656N32 : Budget r2377Packed 2377 r2377Den 2656 32 227 := @join r2377Packed 2377 r2377Den 2656 16 16 134 93 r2377G166 r2377G167
private theorem r2377S2688N20 : Budget r2377Packed 2377 r2377Den 2688 20 3 := @join r2377Packed 2377 r2377Den 2688 16 4 3 0 r2377G168 r2377G169
private theorem r2377S2304N64 : Budget r2377Packed 2377 r2377Den 2304 64 6 := @join r2377Packed 2377 r2377Den 2304 32 32 2 4 r2377S2304N32 r2377S2336N32
private theorem r2377S2368N64 : Budget r2377Packed 2377 r2377Den 2368 64 81 := @join r2377Packed 2377 r2377Den 2368 32 32 45 36 r2377S2368N32 r2377S2400N32
private theorem r2377S2432N64 : Budget r2377Packed 2377 r2377Den 2432 64 46 := @join r2377Packed 2377 r2377Den 2432 32 32 31 15 r2377S2432N32 r2377S2464N32
private theorem r2377S2496N64 : Budget r2377Packed 2377 r2377Den 2496 64 54 := @join r2377Packed 2377 r2377Den 2496 32 32 23 31 r2377S2496N32 r2377S2528N32
private theorem r2377S2560N64 : Budget r2377Packed 2377 r2377Den 2560 64 165 := @join r2377Packed 2377 r2377Den 2560 32 32 57 108 r2377S2560N32 r2377S2592N32
private theorem r2377S2624N64 : Budget r2377Packed 2377 r2377Den 2624 64 359 := @join r2377Packed 2377 r2377Den 2624 32 32 132 227 r2377S2624N32 r2377S2656N32
private theorem r2377S2304N128 : Budget r2377Packed 2377 r2377Den 2304 128 87 := @join r2377Packed 2377 r2377Den 2304 64 64 6 81 r2377S2304N64 r2377S2368N64
private theorem r2377S2432N128 : Budget r2377Packed 2377 r2377Den 2432 128 100 := @join r2377Packed 2377 r2377Den 2432 64 64 46 54 r2377S2432N64 r2377S2496N64
private theorem r2377S2560N128 : Budget r2377Packed 2377 r2377Den 2560 128 524 := @join r2377Packed 2377 r2377Den 2560 64 64 165 359 r2377S2560N64 r2377S2624N64
private theorem r2377S2304N256 : Budget r2377Packed 2377 r2377Den 2304 256 187 := @join r2377Packed 2377 r2377Den 2304 128 128 87 100 r2377S2304N128 r2377S2432N128
private theorem r2377S2560N148 : Budget r2377Packed 2377 r2377Den 2560 148 527 := @join r2377Packed 2377 r2377Den 2560 128 20 524 3 r2377S2560N128 r2377S2688N20
private theorem r2377S2304N404 : Budget r2377Packed 2377 r2377Den 2304 404 714 := @join r2377Packed 2377 r2377Den 2304 256 148 187 527 r2377S2304N256 r2377S2560N148
theorem r2377Part3 : Budget r2377Packed 2377 r2377Den 2304 404 714 := r2377S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
