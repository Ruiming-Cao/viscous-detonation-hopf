import Round2uBatch2577Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2577G144 : Budget r2577Packed 2577 r2577Den 2304 16 1 := by decide +kernel
private theorem r2577G145 : Budget r2577Packed 2577 r2577Den 2320 16 1 := by decide +kernel
private theorem r2577G146 : Budget r2577Packed 2577 r2577Den 2336 16 1 := by decide +kernel
private theorem r2577G147 : Budget r2577Packed 2577 r2577Den 2352 16 1 := by decide +kernel
private theorem r2577G148 : Budget r2577Packed 2577 r2577Den 2368 16 4 := by decide +kernel
private theorem r2577G149 : Budget r2577Packed 2577 r2577Den 2384 16 83 := by decide +kernel
private theorem r2577G150 : Budget r2577Packed 2577 r2577Den 2400 16 73 := by decide +kernel
private theorem r2577G151 : Budget r2577Packed 2577 r2577Den 2416 16 41 := by decide +kernel
private theorem r2577G152 : Budget r2577Packed 2577 r2577Den 2432 16 37 := by decide +kernel
private theorem r2577G153 : Budget r2577Packed 2577 r2577Den 2448 16 73 := by decide +kernel
private theorem r2577G154 : Budget r2577Packed 2577 r2577Den 2464 16 26 := by decide +kernel
private theorem r2577G155 : Budget r2577Packed 2577 r2577Den 2480 16 24 := by decide +kernel
private theorem r2577G156 : Budget r2577Packed 2577 r2577Den 2496 16 36 := by decide +kernel
private theorem r2577G157 : Budget r2577Packed 2577 r2577Den 2512 16 66 := by decide +kernel
private theorem r2577G158 : Budget r2577Packed 2577 r2577Den 2528 16 63 := by decide +kernel
private theorem r2577G159 : Budget r2577Packed 2577 r2577Den 2544 16 72 := by decide +kernel
private theorem r2577G160 : Budget r2577Packed 2577 r2577Den 2560 16 131 := by decide +kernel
private theorem r2577G161 : Budget r2577Packed 2577 r2577Den 2576 16 120 := by decide +kernel
private theorem r2577G162 : Budget r2577Packed 2577 r2577Den 2592 16 62 := by decide +kernel
private theorem r2577G163 : Budget r2577Packed 2577 r2577Den 2608 16 163 := by decide +kernel
private theorem r2577G164 : Budget r2577Packed 2577 r2577Den 2624 16 121 := by decide +kernel
private theorem r2577G165 : Budget r2577Packed 2577 r2577Den 2640 16 152 := by decide +kernel
private theorem r2577G166 : Budget r2577Packed 2577 r2577Den 2656 16 419 := by decide +kernel
private theorem r2577G167 : Budget r2577Packed 2577 r2577Den 2672 16 383 := by decide +kernel
private theorem r2577G168 : Budget r2577Packed 2577 r2577Den 2688 16 7 := by decide +kernel
private theorem r2577G169 : Budget r2577Packed 2577 r2577Den 2704 4 0 := by decide +kernel
private theorem r2577S2304N32 : Budget r2577Packed 2577 r2577Den 2304 32 2 := @join r2577Packed 2577 r2577Den 2304 16 16 1 1 r2577G144 r2577G145
private theorem r2577S2336N32 : Budget r2577Packed 2577 r2577Den 2336 32 2 := @join r2577Packed 2577 r2577Den 2336 16 16 1 1 r2577G146 r2577G147
private theorem r2577S2368N32 : Budget r2577Packed 2577 r2577Den 2368 32 87 := @join r2577Packed 2577 r2577Den 2368 16 16 4 83 r2577G148 r2577G149
private theorem r2577S2400N32 : Budget r2577Packed 2577 r2577Den 2400 32 114 := @join r2577Packed 2577 r2577Den 2400 16 16 73 41 r2577G150 r2577G151
private theorem r2577S2432N32 : Budget r2577Packed 2577 r2577Den 2432 32 110 := @join r2577Packed 2577 r2577Den 2432 16 16 37 73 r2577G152 r2577G153
private theorem r2577S2464N32 : Budget r2577Packed 2577 r2577Den 2464 32 50 := @join r2577Packed 2577 r2577Den 2464 16 16 26 24 r2577G154 r2577G155
private theorem r2577S2496N32 : Budget r2577Packed 2577 r2577Den 2496 32 102 := @join r2577Packed 2577 r2577Den 2496 16 16 36 66 r2577G156 r2577G157
private theorem r2577S2528N32 : Budget r2577Packed 2577 r2577Den 2528 32 135 := @join r2577Packed 2577 r2577Den 2528 16 16 63 72 r2577G158 r2577G159
private theorem r2577S2560N32 : Budget r2577Packed 2577 r2577Den 2560 32 251 := @join r2577Packed 2577 r2577Den 2560 16 16 131 120 r2577G160 r2577G161
private theorem r2577S2592N32 : Budget r2577Packed 2577 r2577Den 2592 32 225 := @join r2577Packed 2577 r2577Den 2592 16 16 62 163 r2577G162 r2577G163
private theorem r2577S2624N32 : Budget r2577Packed 2577 r2577Den 2624 32 273 := @join r2577Packed 2577 r2577Den 2624 16 16 121 152 r2577G164 r2577G165
private theorem r2577S2656N32 : Budget r2577Packed 2577 r2577Den 2656 32 802 := @join r2577Packed 2577 r2577Den 2656 16 16 419 383 r2577G166 r2577G167
private theorem r2577S2688N20 : Budget r2577Packed 2577 r2577Den 2688 20 7 := @join r2577Packed 2577 r2577Den 2688 16 4 7 0 r2577G168 r2577G169
private theorem r2577S2304N64 : Budget r2577Packed 2577 r2577Den 2304 64 4 := @join r2577Packed 2577 r2577Den 2304 32 32 2 2 r2577S2304N32 r2577S2336N32
private theorem r2577S2368N64 : Budget r2577Packed 2577 r2577Den 2368 64 201 := @join r2577Packed 2577 r2577Den 2368 32 32 87 114 r2577S2368N32 r2577S2400N32
private theorem r2577S2432N64 : Budget r2577Packed 2577 r2577Den 2432 64 160 := @join r2577Packed 2577 r2577Den 2432 32 32 110 50 r2577S2432N32 r2577S2464N32
private theorem r2577S2496N64 : Budget r2577Packed 2577 r2577Den 2496 64 237 := @join r2577Packed 2577 r2577Den 2496 32 32 102 135 r2577S2496N32 r2577S2528N32
private theorem r2577S2560N64 : Budget r2577Packed 2577 r2577Den 2560 64 476 := @join r2577Packed 2577 r2577Den 2560 32 32 251 225 r2577S2560N32 r2577S2592N32
private theorem r2577S2624N64 : Budget r2577Packed 2577 r2577Den 2624 64 1075 := @join r2577Packed 2577 r2577Den 2624 32 32 273 802 r2577S2624N32 r2577S2656N32
private theorem r2577S2304N128 : Budget r2577Packed 2577 r2577Den 2304 128 205 := @join r2577Packed 2577 r2577Den 2304 64 64 4 201 r2577S2304N64 r2577S2368N64
private theorem r2577S2432N128 : Budget r2577Packed 2577 r2577Den 2432 128 397 := @join r2577Packed 2577 r2577Den 2432 64 64 160 237 r2577S2432N64 r2577S2496N64
private theorem r2577S2560N128 : Budget r2577Packed 2577 r2577Den 2560 128 1551 := @join r2577Packed 2577 r2577Den 2560 64 64 476 1075 r2577S2560N64 r2577S2624N64
private theorem r2577S2304N256 : Budget r2577Packed 2577 r2577Den 2304 256 602 := @join r2577Packed 2577 r2577Den 2304 128 128 205 397 r2577S2304N128 r2577S2432N128
private theorem r2577S2560N148 : Budget r2577Packed 2577 r2577Den 2560 148 1558 := @join r2577Packed 2577 r2577Den 2560 128 20 1551 7 r2577S2560N128 r2577S2688N20
private theorem r2577S2304N404 : Budget r2577Packed 2577 r2577Den 2304 404 2160 := @join r2577Packed 2577 r2577Den 2304 256 148 602 1558 r2577S2304N256 r2577S2560N148
theorem r2577Part3 : Budget r2577Packed 2577 r2577Den 2304 404 2160 := r2577S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
