import Round2uBatch2625Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2625G144 : Budget r2625Packed 2625 r2625Den 2304 16 1 := by decide +kernel
private theorem r2625G145 : Budget r2625Packed 2625 r2625Den 2320 16 1 := by decide +kernel
private theorem r2625G146 : Budget r2625Packed 2625 r2625Den 2336 16 1 := by decide +kernel
private theorem r2625G147 : Budget r2625Packed 2625 r2625Den 2352 16 1 := by decide +kernel
private theorem r2625G148 : Budget r2625Packed 2625 r2625Den 2368 16 1 := by decide +kernel
private theorem r2625G149 : Budget r2625Packed 2625 r2625Den 2384 16 85 := by decide +kernel
private theorem r2625G150 : Budget r2625Packed 2625 r2625Den 2400 16 29 := by decide +kernel
private theorem r2625G151 : Budget r2625Packed 2625 r2625Den 2416 16 23 := by decide +kernel
private theorem r2625G152 : Budget r2625Packed 2625 r2625Den 2432 16 24 := by decide +kernel
private theorem r2625G153 : Budget r2625Packed 2625 r2625Den 2448 16 25 := by decide +kernel
private theorem r2625G154 : Budget r2625Packed 2625 r2625Den 2464 16 29 := by decide +kernel
private theorem r2625G155 : Budget r2625Packed 2625 r2625Den 2480 16 33 := by decide +kernel
private theorem r2625G156 : Budget r2625Packed 2625 r2625Den 2496 16 44 := by decide +kernel
private theorem r2625G157 : Budget r2625Packed 2625 r2625Den 2512 16 37 := by decide +kernel
private theorem r2625G158 : Budget r2625Packed 2625 r2625Den 2528 16 61 := by decide +kernel
private theorem r2625G159 : Budget r2625Packed 2625 r2625Den 2544 16 60 := by decide +kernel
private theorem r2625G160 : Budget r2625Packed 2625 r2625Den 2560 16 58 := by decide +kernel
private theorem r2625G161 : Budget r2625Packed 2625 r2625Den 2576 16 76 := by decide +kernel
private theorem r2625G162 : Budget r2625Packed 2625 r2625Den 2592 16 96 := by decide +kernel
private theorem r2625G163 : Budget r2625Packed 2625 r2625Den 2608 16 88 := by decide +kernel
private theorem r2625G164 : Budget r2625Packed 2625 r2625Den 2624 16 114 := by decide +kernel
private theorem r2625G165 : Budget r2625Packed 2625 r2625Den 2640 16 251 := by decide +kernel
private theorem r2625G166 : Budget r2625Packed 2625 r2625Den 2656 16 318 := by decide +kernel
private theorem r2625G167 : Budget r2625Packed 2625 r2625Den 2672 16 194 := by decide +kernel
private theorem r2625G168 : Budget r2625Packed 2625 r2625Den 2688 16 5 := by decide +kernel
private theorem r2625G169 : Budget r2625Packed 2625 r2625Den 2704 4 0 := by decide +kernel
private theorem r2625S2304N32 : Budget r2625Packed 2625 r2625Den 2304 32 2 := @join r2625Packed 2625 r2625Den 2304 16 16 1 1 r2625G144 r2625G145
private theorem r2625S2336N32 : Budget r2625Packed 2625 r2625Den 2336 32 2 := @join r2625Packed 2625 r2625Den 2336 16 16 1 1 r2625G146 r2625G147
private theorem r2625S2368N32 : Budget r2625Packed 2625 r2625Den 2368 32 86 := @join r2625Packed 2625 r2625Den 2368 16 16 1 85 r2625G148 r2625G149
private theorem r2625S2400N32 : Budget r2625Packed 2625 r2625Den 2400 32 52 := @join r2625Packed 2625 r2625Den 2400 16 16 29 23 r2625G150 r2625G151
private theorem r2625S2432N32 : Budget r2625Packed 2625 r2625Den 2432 32 49 := @join r2625Packed 2625 r2625Den 2432 16 16 24 25 r2625G152 r2625G153
private theorem r2625S2464N32 : Budget r2625Packed 2625 r2625Den 2464 32 62 := @join r2625Packed 2625 r2625Den 2464 16 16 29 33 r2625G154 r2625G155
private theorem r2625S2496N32 : Budget r2625Packed 2625 r2625Den 2496 32 81 := @join r2625Packed 2625 r2625Den 2496 16 16 44 37 r2625G156 r2625G157
private theorem r2625S2528N32 : Budget r2625Packed 2625 r2625Den 2528 32 121 := @join r2625Packed 2625 r2625Den 2528 16 16 61 60 r2625G158 r2625G159
private theorem r2625S2560N32 : Budget r2625Packed 2625 r2625Den 2560 32 134 := @join r2625Packed 2625 r2625Den 2560 16 16 58 76 r2625G160 r2625G161
private theorem r2625S2592N32 : Budget r2625Packed 2625 r2625Den 2592 32 184 := @join r2625Packed 2625 r2625Den 2592 16 16 96 88 r2625G162 r2625G163
private theorem r2625S2624N32 : Budget r2625Packed 2625 r2625Den 2624 32 365 := @join r2625Packed 2625 r2625Den 2624 16 16 114 251 r2625G164 r2625G165
private theorem r2625S2656N32 : Budget r2625Packed 2625 r2625Den 2656 32 512 := @join r2625Packed 2625 r2625Den 2656 16 16 318 194 r2625G166 r2625G167
private theorem r2625S2688N20 : Budget r2625Packed 2625 r2625Den 2688 20 5 := @join r2625Packed 2625 r2625Den 2688 16 4 5 0 r2625G168 r2625G169
private theorem r2625S2304N64 : Budget r2625Packed 2625 r2625Den 2304 64 4 := @join r2625Packed 2625 r2625Den 2304 32 32 2 2 r2625S2304N32 r2625S2336N32
private theorem r2625S2368N64 : Budget r2625Packed 2625 r2625Den 2368 64 138 := @join r2625Packed 2625 r2625Den 2368 32 32 86 52 r2625S2368N32 r2625S2400N32
private theorem r2625S2432N64 : Budget r2625Packed 2625 r2625Den 2432 64 111 := @join r2625Packed 2625 r2625Den 2432 32 32 49 62 r2625S2432N32 r2625S2464N32
private theorem r2625S2496N64 : Budget r2625Packed 2625 r2625Den 2496 64 202 := @join r2625Packed 2625 r2625Den 2496 32 32 81 121 r2625S2496N32 r2625S2528N32
private theorem r2625S2560N64 : Budget r2625Packed 2625 r2625Den 2560 64 318 := @join r2625Packed 2625 r2625Den 2560 32 32 134 184 r2625S2560N32 r2625S2592N32
private theorem r2625S2624N64 : Budget r2625Packed 2625 r2625Den 2624 64 877 := @join r2625Packed 2625 r2625Den 2624 32 32 365 512 r2625S2624N32 r2625S2656N32
private theorem r2625S2304N128 : Budget r2625Packed 2625 r2625Den 2304 128 142 := @join r2625Packed 2625 r2625Den 2304 64 64 4 138 r2625S2304N64 r2625S2368N64
private theorem r2625S2432N128 : Budget r2625Packed 2625 r2625Den 2432 128 313 := @join r2625Packed 2625 r2625Den 2432 64 64 111 202 r2625S2432N64 r2625S2496N64
private theorem r2625S2560N128 : Budget r2625Packed 2625 r2625Den 2560 128 1195 := @join r2625Packed 2625 r2625Den 2560 64 64 318 877 r2625S2560N64 r2625S2624N64
private theorem r2625S2304N256 : Budget r2625Packed 2625 r2625Den 2304 256 455 := @join r2625Packed 2625 r2625Den 2304 128 128 142 313 r2625S2304N128 r2625S2432N128
private theorem r2625S2560N148 : Budget r2625Packed 2625 r2625Den 2560 148 1200 := @join r2625Packed 2625 r2625Den 2560 128 20 1195 5 r2625S2560N128 r2625S2688N20
private theorem r2625S2304N404 : Budget r2625Packed 2625 r2625Den 2304 404 1655 := @join r2625Packed 2625 r2625Den 2304 256 148 455 1200 r2625S2304N256 r2625S2560N148
theorem r2625Part3 : Budget r2625Packed 2625 r2625Den 2304 404 1655 := r2625S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
