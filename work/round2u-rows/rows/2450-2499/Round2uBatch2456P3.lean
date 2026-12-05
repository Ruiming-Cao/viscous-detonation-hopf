import Round2uBatch2456Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2456G144 : Budget r2456Packed 2456 r2456Den 2304 16 1 := by decide +kernel
private theorem r2456G145 : Budget r2456Packed 2456 r2456Den 2320 16 1 := by decide +kernel
private theorem r2456G146 : Budget r2456Packed 2456 r2456Den 2336 16 1 := by decide +kernel
private theorem r2456G147 : Budget r2456Packed 2456 r2456Den 2352 16 1 := by decide +kernel
private theorem r2456G148 : Budget r2456Packed 2456 r2456Den 2368 16 1 := by decide +kernel
private theorem r2456G149 : Budget r2456Packed 2456 r2456Den 2384 16 44 := by decide +kernel
private theorem r2456G150 : Budget r2456Packed 2456 r2456Den 2400 16 32 := by decide +kernel
private theorem r2456G151 : Budget r2456Packed 2456 r2456Den 2416 16 20 := by decide +kernel
private theorem r2456G152 : Budget r2456Packed 2456 r2456Den 2432 16 21 := by decide +kernel
private theorem r2456G153 : Budget r2456Packed 2456 r2456Den 2448 16 20 := by decide +kernel
private theorem r2456G154 : Budget r2456Packed 2456 r2456Den 2464 16 14 := by decide +kernel
private theorem r2456G155 : Budget r2456Packed 2456 r2456Den 2480 16 15 := by decide +kernel
private theorem r2456G156 : Budget r2456Packed 2456 r2456Den 2496 16 14 := by decide +kernel
private theorem r2456G157 : Budget r2456Packed 2456 r2456Den 2512 16 21 := by decide +kernel
private theorem r2456G158 : Budget r2456Packed 2456 r2456Den 2528 16 26 := by decide +kernel
private theorem r2456G159 : Budget r2456Packed 2456 r2456Den 2544 16 29 := by decide +kernel
private theorem r2456G160 : Budget r2456Packed 2456 r2456Den 2560 16 32 := by decide +kernel
private theorem r2456G161 : Budget r2456Packed 2456 r2456Den 2576 16 33 := by decide +kernel
private theorem r2456G162 : Budget r2456Packed 2456 r2456Den 2592 16 88 := by decide +kernel
private theorem r2456G163 : Budget r2456Packed 2456 r2456Den 2608 16 134 := by decide +kernel
private theorem r2456G164 : Budget r2456Packed 2456 r2456Den 2624 16 97 := by decide +kernel
private theorem r2456G165 : Budget r2456Packed 2456 r2456Den 2640 16 100 := by decide +kernel
private theorem r2456G166 : Budget r2456Packed 2456 r2456Den 2656 16 185 := by decide +kernel
private theorem r2456G167 : Budget r2456Packed 2456 r2456Den 2672 16 150 := by decide +kernel
private theorem r2456G168 : Budget r2456Packed 2456 r2456Den 2688 16 4 := by decide +kernel
private theorem r2456G169 : Budget r2456Packed 2456 r2456Den 2704 4 0 := by decide +kernel
private theorem r2456S2304N32 : Budget r2456Packed 2456 r2456Den 2304 32 2 := @join r2456Packed 2456 r2456Den 2304 16 16 1 1 r2456G144 r2456G145
private theorem r2456S2336N32 : Budget r2456Packed 2456 r2456Den 2336 32 2 := @join r2456Packed 2456 r2456Den 2336 16 16 1 1 r2456G146 r2456G147
private theorem r2456S2368N32 : Budget r2456Packed 2456 r2456Den 2368 32 45 := @join r2456Packed 2456 r2456Den 2368 16 16 1 44 r2456G148 r2456G149
private theorem r2456S2400N32 : Budget r2456Packed 2456 r2456Den 2400 32 52 := @join r2456Packed 2456 r2456Den 2400 16 16 32 20 r2456G150 r2456G151
private theorem r2456S2432N32 : Budget r2456Packed 2456 r2456Den 2432 32 41 := @join r2456Packed 2456 r2456Den 2432 16 16 21 20 r2456G152 r2456G153
private theorem r2456S2464N32 : Budget r2456Packed 2456 r2456Den 2464 32 29 := @join r2456Packed 2456 r2456Den 2464 16 16 14 15 r2456G154 r2456G155
private theorem r2456S2496N32 : Budget r2456Packed 2456 r2456Den 2496 32 35 := @join r2456Packed 2456 r2456Den 2496 16 16 14 21 r2456G156 r2456G157
private theorem r2456S2528N32 : Budget r2456Packed 2456 r2456Den 2528 32 55 := @join r2456Packed 2456 r2456Den 2528 16 16 26 29 r2456G158 r2456G159
private theorem r2456S2560N32 : Budget r2456Packed 2456 r2456Den 2560 32 65 := @join r2456Packed 2456 r2456Den 2560 16 16 32 33 r2456G160 r2456G161
private theorem r2456S2592N32 : Budget r2456Packed 2456 r2456Den 2592 32 222 := @join r2456Packed 2456 r2456Den 2592 16 16 88 134 r2456G162 r2456G163
private theorem r2456S2624N32 : Budget r2456Packed 2456 r2456Den 2624 32 197 := @join r2456Packed 2456 r2456Den 2624 16 16 97 100 r2456G164 r2456G165
private theorem r2456S2656N32 : Budget r2456Packed 2456 r2456Den 2656 32 335 := @join r2456Packed 2456 r2456Den 2656 16 16 185 150 r2456G166 r2456G167
private theorem r2456S2688N20 : Budget r2456Packed 2456 r2456Den 2688 20 4 := @join r2456Packed 2456 r2456Den 2688 16 4 4 0 r2456G168 r2456G169
private theorem r2456S2304N64 : Budget r2456Packed 2456 r2456Den 2304 64 4 := @join r2456Packed 2456 r2456Den 2304 32 32 2 2 r2456S2304N32 r2456S2336N32
private theorem r2456S2368N64 : Budget r2456Packed 2456 r2456Den 2368 64 97 := @join r2456Packed 2456 r2456Den 2368 32 32 45 52 r2456S2368N32 r2456S2400N32
private theorem r2456S2432N64 : Budget r2456Packed 2456 r2456Den 2432 64 70 := @join r2456Packed 2456 r2456Den 2432 32 32 41 29 r2456S2432N32 r2456S2464N32
private theorem r2456S2496N64 : Budget r2456Packed 2456 r2456Den 2496 64 90 := @join r2456Packed 2456 r2456Den 2496 32 32 35 55 r2456S2496N32 r2456S2528N32
private theorem r2456S2560N64 : Budget r2456Packed 2456 r2456Den 2560 64 287 := @join r2456Packed 2456 r2456Den 2560 32 32 65 222 r2456S2560N32 r2456S2592N32
private theorem r2456S2624N64 : Budget r2456Packed 2456 r2456Den 2624 64 532 := @join r2456Packed 2456 r2456Den 2624 32 32 197 335 r2456S2624N32 r2456S2656N32
private theorem r2456S2304N128 : Budget r2456Packed 2456 r2456Den 2304 128 101 := @join r2456Packed 2456 r2456Den 2304 64 64 4 97 r2456S2304N64 r2456S2368N64
private theorem r2456S2432N128 : Budget r2456Packed 2456 r2456Den 2432 128 160 := @join r2456Packed 2456 r2456Den 2432 64 64 70 90 r2456S2432N64 r2456S2496N64
private theorem r2456S2560N128 : Budget r2456Packed 2456 r2456Den 2560 128 819 := @join r2456Packed 2456 r2456Den 2560 64 64 287 532 r2456S2560N64 r2456S2624N64
private theorem r2456S2304N256 : Budget r2456Packed 2456 r2456Den 2304 256 261 := @join r2456Packed 2456 r2456Den 2304 128 128 101 160 r2456S2304N128 r2456S2432N128
private theorem r2456S2560N148 : Budget r2456Packed 2456 r2456Den 2560 148 823 := @join r2456Packed 2456 r2456Den 2560 128 20 819 4 r2456S2560N128 r2456S2688N20
private theorem r2456S2304N404 : Budget r2456Packed 2456 r2456Den 2304 404 1084 := @join r2456Packed 2456 r2456Den 2304 256 148 261 823 r2456S2304N256 r2456S2560N148
theorem r2456Part3 : Budget r2456Packed 2456 r2456Den 2304 404 1084 := r2456S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
