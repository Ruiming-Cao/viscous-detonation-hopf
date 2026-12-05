import Round2uBatch2425Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2425G144 : Budget r2425Packed 2425 r2425Den 2304 16 1 := by decide +kernel
private theorem r2425G145 : Budget r2425Packed 2425 r2425Den 2320 16 1 := by decide +kernel
private theorem r2425G146 : Budget r2425Packed 2425 r2425Den 2336 16 1 := by decide +kernel
private theorem r2425G147 : Budget r2425Packed 2425 r2425Den 2352 16 1 := by decide +kernel
private theorem r2425G148 : Budget r2425Packed 2425 r2425Den 2368 16 3 := by decide +kernel
private theorem r2425G149 : Budget r2425Packed 2425 r2425Den 2384 16 87 := by decide +kernel
private theorem r2425G150 : Budget r2425Packed 2425 r2425Den 2400 16 53 := by decide +kernel
private theorem r2425G151 : Budget r2425Packed 2425 r2425Den 2416 16 35 := by decide +kernel
private theorem r2425G152 : Budget r2425Packed 2425 r2425Den 2432 16 33 := by decide +kernel
private theorem r2425G153 : Budget r2425Packed 2425 r2425Den 2448 16 34 := by decide +kernel
private theorem r2425G154 : Budget r2425Packed 2425 r2425Den 2464 16 32 := by decide +kernel
private theorem r2425G155 : Budget r2425Packed 2425 r2425Den 2480 16 21 := by decide +kernel
private theorem r2425G156 : Budget r2425Packed 2425 r2425Den 2496 16 26 := by decide +kernel
private theorem r2425G157 : Budget r2425Packed 2425 r2425Den 2512 16 28 := by decide +kernel
private theorem r2425G158 : Budget r2425Packed 2425 r2425Den 2528 16 25 := by decide +kernel
private theorem r2425G159 : Budget r2425Packed 2425 r2425Den 2544 16 89 := by decide +kernel
private theorem r2425G160 : Budget r2425Packed 2425 r2425Den 2560 16 85 := by decide +kernel
private theorem r2425G161 : Budget r2425Packed 2425 r2425Den 2576 16 92 := by decide +kernel
private theorem r2425G162 : Budget r2425Packed 2425 r2425Den 2592 16 150 := by decide +kernel
private theorem r2425G163 : Budget r2425Packed 2425 r2425Den 2608 16 121 := by decide +kernel
private theorem r2425G164 : Budget r2425Packed 2425 r2425Den 2624 16 131 := by decide +kernel
private theorem r2425G165 : Budget r2425Packed 2425 r2425Den 2640 16 171 := by decide +kernel
private theorem r2425G166 : Budget r2425Packed 2425 r2425Den 2656 16 322 := by decide +kernel
private theorem r2425G167 : Budget r2425Packed 2425 r2425Den 2672 16 207 := by decide +kernel
private theorem r2425G168 : Budget r2425Packed 2425 r2425Den 2688 16 9 := by decide +kernel
private theorem r2425G169 : Budget r2425Packed 2425 r2425Den 2704 4 0 := by decide +kernel
private theorem r2425S2304N32 : Budget r2425Packed 2425 r2425Den 2304 32 2 := @join r2425Packed 2425 r2425Den 2304 16 16 1 1 r2425G144 r2425G145
private theorem r2425S2336N32 : Budget r2425Packed 2425 r2425Den 2336 32 2 := @join r2425Packed 2425 r2425Den 2336 16 16 1 1 r2425G146 r2425G147
private theorem r2425S2368N32 : Budget r2425Packed 2425 r2425Den 2368 32 90 := @join r2425Packed 2425 r2425Den 2368 16 16 3 87 r2425G148 r2425G149
private theorem r2425S2400N32 : Budget r2425Packed 2425 r2425Den 2400 32 88 := @join r2425Packed 2425 r2425Den 2400 16 16 53 35 r2425G150 r2425G151
private theorem r2425S2432N32 : Budget r2425Packed 2425 r2425Den 2432 32 67 := @join r2425Packed 2425 r2425Den 2432 16 16 33 34 r2425G152 r2425G153
private theorem r2425S2464N32 : Budget r2425Packed 2425 r2425Den 2464 32 53 := @join r2425Packed 2425 r2425Den 2464 16 16 32 21 r2425G154 r2425G155
private theorem r2425S2496N32 : Budget r2425Packed 2425 r2425Den 2496 32 54 := @join r2425Packed 2425 r2425Den 2496 16 16 26 28 r2425G156 r2425G157
private theorem r2425S2528N32 : Budget r2425Packed 2425 r2425Den 2528 32 114 := @join r2425Packed 2425 r2425Den 2528 16 16 25 89 r2425G158 r2425G159
private theorem r2425S2560N32 : Budget r2425Packed 2425 r2425Den 2560 32 177 := @join r2425Packed 2425 r2425Den 2560 16 16 85 92 r2425G160 r2425G161
private theorem r2425S2592N32 : Budget r2425Packed 2425 r2425Den 2592 32 271 := @join r2425Packed 2425 r2425Den 2592 16 16 150 121 r2425G162 r2425G163
private theorem r2425S2624N32 : Budget r2425Packed 2425 r2425Den 2624 32 302 := @join r2425Packed 2425 r2425Den 2624 16 16 131 171 r2425G164 r2425G165
private theorem r2425S2656N32 : Budget r2425Packed 2425 r2425Den 2656 32 529 := @join r2425Packed 2425 r2425Den 2656 16 16 322 207 r2425G166 r2425G167
private theorem r2425S2688N20 : Budget r2425Packed 2425 r2425Den 2688 20 9 := @join r2425Packed 2425 r2425Den 2688 16 4 9 0 r2425G168 r2425G169
private theorem r2425S2304N64 : Budget r2425Packed 2425 r2425Den 2304 64 4 := @join r2425Packed 2425 r2425Den 2304 32 32 2 2 r2425S2304N32 r2425S2336N32
private theorem r2425S2368N64 : Budget r2425Packed 2425 r2425Den 2368 64 178 := @join r2425Packed 2425 r2425Den 2368 32 32 90 88 r2425S2368N32 r2425S2400N32
private theorem r2425S2432N64 : Budget r2425Packed 2425 r2425Den 2432 64 120 := @join r2425Packed 2425 r2425Den 2432 32 32 67 53 r2425S2432N32 r2425S2464N32
private theorem r2425S2496N64 : Budget r2425Packed 2425 r2425Den 2496 64 168 := @join r2425Packed 2425 r2425Den 2496 32 32 54 114 r2425S2496N32 r2425S2528N32
private theorem r2425S2560N64 : Budget r2425Packed 2425 r2425Den 2560 64 448 := @join r2425Packed 2425 r2425Den 2560 32 32 177 271 r2425S2560N32 r2425S2592N32
private theorem r2425S2624N64 : Budget r2425Packed 2425 r2425Den 2624 64 831 := @join r2425Packed 2425 r2425Den 2624 32 32 302 529 r2425S2624N32 r2425S2656N32
private theorem r2425S2304N128 : Budget r2425Packed 2425 r2425Den 2304 128 182 := @join r2425Packed 2425 r2425Den 2304 64 64 4 178 r2425S2304N64 r2425S2368N64
private theorem r2425S2432N128 : Budget r2425Packed 2425 r2425Den 2432 128 288 := @join r2425Packed 2425 r2425Den 2432 64 64 120 168 r2425S2432N64 r2425S2496N64
private theorem r2425S2560N128 : Budget r2425Packed 2425 r2425Den 2560 128 1279 := @join r2425Packed 2425 r2425Den 2560 64 64 448 831 r2425S2560N64 r2425S2624N64
private theorem r2425S2304N256 : Budget r2425Packed 2425 r2425Den 2304 256 470 := @join r2425Packed 2425 r2425Den 2304 128 128 182 288 r2425S2304N128 r2425S2432N128
private theorem r2425S2560N148 : Budget r2425Packed 2425 r2425Den 2560 148 1288 := @join r2425Packed 2425 r2425Den 2560 128 20 1279 9 r2425S2560N128 r2425S2688N20
private theorem r2425S2304N404 : Budget r2425Packed 2425 r2425Den 2304 404 1758 := @join r2425Packed 2425 r2425Den 2304 256 148 470 1288 r2425S2304N256 r2425S2560N148
theorem r2425Part3 : Budget r2425Packed 2425 r2425Den 2304 404 1758 := r2425S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
