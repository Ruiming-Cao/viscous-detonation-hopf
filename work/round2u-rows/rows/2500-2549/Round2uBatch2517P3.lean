import Round2uBatch2517Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2517G144 : Budget r2517Packed 2517 r2517Den 2304 16 1 := by decide +kernel
private theorem r2517G145 : Budget r2517Packed 2517 r2517Den 2320 16 1 := by decide +kernel
private theorem r2517G146 : Budget r2517Packed 2517 r2517Den 2336 16 1 := by decide +kernel
private theorem r2517G147 : Budget r2517Packed 2517 r2517Den 2352 16 1 := by decide +kernel
private theorem r2517G148 : Budget r2517Packed 2517 r2517Den 2368 16 4 := by decide +kernel
private theorem r2517G149 : Budget r2517Packed 2517 r2517Den 2384 16 87 := by decide +kernel
private theorem r2517G150 : Budget r2517Packed 2517 r2517Den 2400 16 156 := by decide +kernel
private theorem r2517G151 : Budget r2517Packed 2517 r2517Den 2416 16 113 := by decide +kernel
private theorem r2517G152 : Budget r2517Packed 2517 r2517Den 2432 16 100 := by decide +kernel
private theorem r2517G153 : Budget r2517Packed 2517 r2517Den 2448 16 60 := by decide +kernel
private theorem r2517G154 : Budget r2517Packed 2517 r2517Den 2464 16 53 := by decide +kernel
private theorem r2517G155 : Budget r2517Packed 2517 r2517Den 2480 16 71 := by decide +kernel
private theorem r2517G156 : Budget r2517Packed 2517 r2517Den 2496 16 53 := by decide +kernel
private theorem r2517G157 : Budget r2517Packed 2517 r2517Den 2512 16 74 := by decide +kernel
private theorem r2517G158 : Budget r2517Packed 2517 r2517Den 2528 16 94 := by decide +kernel
private theorem r2517G159 : Budget r2517Packed 2517 r2517Den 2544 16 104 := by decide +kernel
private theorem r2517G160 : Budget r2517Packed 2517 r2517Den 2560 16 144 := by decide +kernel
private theorem r2517G161 : Budget r2517Packed 2517 r2517Den 2576 16 146 := by decide +kernel
private theorem r2517G162 : Budget r2517Packed 2517 r2517Den 2592 16 139 := by decide +kernel
private theorem r2517G163 : Budget r2517Packed 2517 r2517Den 2608 16 404 := by decide +kernel
private theorem r2517G164 : Budget r2517Packed 2517 r2517Den 2624 16 136 := by decide +kernel
private theorem r2517G165 : Budget r2517Packed 2517 r2517Den 2640 16 358 := by decide +kernel
private theorem r2517G166 : Budget r2517Packed 2517 r2517Den 2656 16 703 := by decide +kernel
private theorem r2517G167 : Budget r2517Packed 2517 r2517Den 2672 16 212 := by decide +kernel
private theorem r2517G168 : Budget r2517Packed 2517 r2517Den 2688 16 23 := by decide +kernel
private theorem r2517G169 : Budget r2517Packed 2517 r2517Den 2704 4 0 := by decide +kernel
private theorem r2517S2304N32 : Budget r2517Packed 2517 r2517Den 2304 32 2 := @join r2517Packed 2517 r2517Den 2304 16 16 1 1 r2517G144 r2517G145
private theorem r2517S2336N32 : Budget r2517Packed 2517 r2517Den 2336 32 2 := @join r2517Packed 2517 r2517Den 2336 16 16 1 1 r2517G146 r2517G147
private theorem r2517S2368N32 : Budget r2517Packed 2517 r2517Den 2368 32 91 := @join r2517Packed 2517 r2517Den 2368 16 16 4 87 r2517G148 r2517G149
private theorem r2517S2400N32 : Budget r2517Packed 2517 r2517Den 2400 32 269 := @join r2517Packed 2517 r2517Den 2400 16 16 156 113 r2517G150 r2517G151
private theorem r2517S2432N32 : Budget r2517Packed 2517 r2517Den 2432 32 160 := @join r2517Packed 2517 r2517Den 2432 16 16 100 60 r2517G152 r2517G153
private theorem r2517S2464N32 : Budget r2517Packed 2517 r2517Den 2464 32 124 := @join r2517Packed 2517 r2517Den 2464 16 16 53 71 r2517G154 r2517G155
private theorem r2517S2496N32 : Budget r2517Packed 2517 r2517Den 2496 32 127 := @join r2517Packed 2517 r2517Den 2496 16 16 53 74 r2517G156 r2517G157
private theorem r2517S2528N32 : Budget r2517Packed 2517 r2517Den 2528 32 198 := @join r2517Packed 2517 r2517Den 2528 16 16 94 104 r2517G158 r2517G159
private theorem r2517S2560N32 : Budget r2517Packed 2517 r2517Den 2560 32 290 := @join r2517Packed 2517 r2517Den 2560 16 16 144 146 r2517G160 r2517G161
private theorem r2517S2592N32 : Budget r2517Packed 2517 r2517Den 2592 32 543 := @join r2517Packed 2517 r2517Den 2592 16 16 139 404 r2517G162 r2517G163
private theorem r2517S2624N32 : Budget r2517Packed 2517 r2517Den 2624 32 494 := @join r2517Packed 2517 r2517Den 2624 16 16 136 358 r2517G164 r2517G165
private theorem r2517S2656N32 : Budget r2517Packed 2517 r2517Den 2656 32 915 := @join r2517Packed 2517 r2517Den 2656 16 16 703 212 r2517G166 r2517G167
private theorem r2517S2688N20 : Budget r2517Packed 2517 r2517Den 2688 20 23 := @join r2517Packed 2517 r2517Den 2688 16 4 23 0 r2517G168 r2517G169
private theorem r2517S2304N64 : Budget r2517Packed 2517 r2517Den 2304 64 4 := @join r2517Packed 2517 r2517Den 2304 32 32 2 2 r2517S2304N32 r2517S2336N32
private theorem r2517S2368N64 : Budget r2517Packed 2517 r2517Den 2368 64 360 := @join r2517Packed 2517 r2517Den 2368 32 32 91 269 r2517S2368N32 r2517S2400N32
private theorem r2517S2432N64 : Budget r2517Packed 2517 r2517Den 2432 64 284 := @join r2517Packed 2517 r2517Den 2432 32 32 160 124 r2517S2432N32 r2517S2464N32
private theorem r2517S2496N64 : Budget r2517Packed 2517 r2517Den 2496 64 325 := @join r2517Packed 2517 r2517Den 2496 32 32 127 198 r2517S2496N32 r2517S2528N32
private theorem r2517S2560N64 : Budget r2517Packed 2517 r2517Den 2560 64 833 := @join r2517Packed 2517 r2517Den 2560 32 32 290 543 r2517S2560N32 r2517S2592N32
private theorem r2517S2624N64 : Budget r2517Packed 2517 r2517Den 2624 64 1409 := @join r2517Packed 2517 r2517Den 2624 32 32 494 915 r2517S2624N32 r2517S2656N32
private theorem r2517S2304N128 : Budget r2517Packed 2517 r2517Den 2304 128 364 := @join r2517Packed 2517 r2517Den 2304 64 64 4 360 r2517S2304N64 r2517S2368N64
private theorem r2517S2432N128 : Budget r2517Packed 2517 r2517Den 2432 128 609 := @join r2517Packed 2517 r2517Den 2432 64 64 284 325 r2517S2432N64 r2517S2496N64
private theorem r2517S2560N128 : Budget r2517Packed 2517 r2517Den 2560 128 2242 := @join r2517Packed 2517 r2517Den 2560 64 64 833 1409 r2517S2560N64 r2517S2624N64
private theorem r2517S2304N256 : Budget r2517Packed 2517 r2517Den 2304 256 973 := @join r2517Packed 2517 r2517Den 2304 128 128 364 609 r2517S2304N128 r2517S2432N128
private theorem r2517S2560N148 : Budget r2517Packed 2517 r2517Den 2560 148 2265 := @join r2517Packed 2517 r2517Den 2560 128 20 2242 23 r2517S2560N128 r2517S2688N20
private theorem r2517S2304N404 : Budget r2517Packed 2517 r2517Den 2304 404 3238 := @join r2517Packed 2517 r2517Den 2304 256 148 973 2265 r2517S2304N256 r2517S2560N148
theorem r2517Part3 : Budget r2517Packed 2517 r2517Den 2304 404 3238 := r2517S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
