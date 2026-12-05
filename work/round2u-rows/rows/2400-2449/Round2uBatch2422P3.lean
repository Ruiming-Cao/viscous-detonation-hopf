import Round2uBatch2422Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2422G144 : Budget r2422Packed 2422 r2422Den 2304 16 1 := by decide +kernel
private theorem r2422G145 : Budget r2422Packed 2422 r2422Den 2320 16 1 := by decide +kernel
private theorem r2422G146 : Budget r2422Packed 2422 r2422Den 2336 16 1 := by decide +kernel
private theorem r2422G147 : Budget r2422Packed 2422 r2422Den 2352 16 1 := by decide +kernel
private theorem r2422G148 : Budget r2422Packed 2422 r2422Den 2368 16 2 := by decide +kernel
private theorem r2422G149 : Budget r2422Packed 2422 r2422Den 2384 16 137 := by decide +kernel
private theorem r2422G150 : Budget r2422Packed 2422 r2422Den 2400 16 54 := by decide +kernel
private theorem r2422G151 : Budget r2422Packed 2422 r2422Den 2416 16 72 := by decide +kernel
private theorem r2422G152 : Budget r2422Packed 2422 r2422Den 2432 16 37 := by decide +kernel
private theorem r2422G153 : Budget r2422Packed 2422 r2422Den 2448 16 40 := by decide +kernel
private theorem r2422G154 : Budget r2422Packed 2422 r2422Den 2464 16 55 := by decide +kernel
private theorem r2422G155 : Budget r2422Packed 2422 r2422Den 2480 16 46 := by decide +kernel
private theorem r2422G156 : Budget r2422Packed 2422 r2422Den 2496 16 62 := by decide +kernel
private theorem r2422G157 : Budget r2422Packed 2422 r2422Den 2512 16 62 := by decide +kernel
private theorem r2422G158 : Budget r2422Packed 2422 r2422Den 2528 16 67 := by decide +kernel
private theorem r2422G159 : Budget r2422Packed 2422 r2422Den 2544 16 53 := by decide +kernel
private theorem r2422G160 : Budget r2422Packed 2422 r2422Den 2560 16 78 := by decide +kernel
private theorem r2422G161 : Budget r2422Packed 2422 r2422Den 2576 16 96 := by decide +kernel
private theorem r2422G162 : Budget r2422Packed 2422 r2422Den 2592 16 190 := by decide +kernel
private theorem r2422G163 : Budget r2422Packed 2422 r2422Den 2608 16 137 := by decide +kernel
private theorem r2422G164 : Budget r2422Packed 2422 r2422Den 2624 16 356 := by decide +kernel
private theorem r2422G165 : Budget r2422Packed 2422 r2422Den 2640 16 345 := by decide +kernel
private theorem r2422G166 : Budget r2422Packed 2422 r2422Den 2656 16 412 := by decide +kernel
private theorem r2422G167 : Budget r2422Packed 2422 r2422Den 2672 16 376 := by decide +kernel
private theorem r2422G168 : Budget r2422Packed 2422 r2422Den 2688 16 10 := by decide +kernel
private theorem r2422G169 : Budget r2422Packed 2422 r2422Den 2704 4 0 := by decide +kernel
private theorem r2422S2304N32 : Budget r2422Packed 2422 r2422Den 2304 32 2 := @join r2422Packed 2422 r2422Den 2304 16 16 1 1 r2422G144 r2422G145
private theorem r2422S2336N32 : Budget r2422Packed 2422 r2422Den 2336 32 2 := @join r2422Packed 2422 r2422Den 2336 16 16 1 1 r2422G146 r2422G147
private theorem r2422S2368N32 : Budget r2422Packed 2422 r2422Den 2368 32 139 := @join r2422Packed 2422 r2422Den 2368 16 16 2 137 r2422G148 r2422G149
private theorem r2422S2400N32 : Budget r2422Packed 2422 r2422Den 2400 32 126 := @join r2422Packed 2422 r2422Den 2400 16 16 54 72 r2422G150 r2422G151
private theorem r2422S2432N32 : Budget r2422Packed 2422 r2422Den 2432 32 77 := @join r2422Packed 2422 r2422Den 2432 16 16 37 40 r2422G152 r2422G153
private theorem r2422S2464N32 : Budget r2422Packed 2422 r2422Den 2464 32 101 := @join r2422Packed 2422 r2422Den 2464 16 16 55 46 r2422G154 r2422G155
private theorem r2422S2496N32 : Budget r2422Packed 2422 r2422Den 2496 32 124 := @join r2422Packed 2422 r2422Den 2496 16 16 62 62 r2422G156 r2422G157
private theorem r2422S2528N32 : Budget r2422Packed 2422 r2422Den 2528 32 120 := @join r2422Packed 2422 r2422Den 2528 16 16 67 53 r2422G158 r2422G159
private theorem r2422S2560N32 : Budget r2422Packed 2422 r2422Den 2560 32 174 := @join r2422Packed 2422 r2422Den 2560 16 16 78 96 r2422G160 r2422G161
private theorem r2422S2592N32 : Budget r2422Packed 2422 r2422Den 2592 32 327 := @join r2422Packed 2422 r2422Den 2592 16 16 190 137 r2422G162 r2422G163
private theorem r2422S2624N32 : Budget r2422Packed 2422 r2422Den 2624 32 701 := @join r2422Packed 2422 r2422Den 2624 16 16 356 345 r2422G164 r2422G165
private theorem r2422S2656N32 : Budget r2422Packed 2422 r2422Den 2656 32 788 := @join r2422Packed 2422 r2422Den 2656 16 16 412 376 r2422G166 r2422G167
private theorem r2422S2688N20 : Budget r2422Packed 2422 r2422Den 2688 20 10 := @join r2422Packed 2422 r2422Den 2688 16 4 10 0 r2422G168 r2422G169
private theorem r2422S2304N64 : Budget r2422Packed 2422 r2422Den 2304 64 4 := @join r2422Packed 2422 r2422Den 2304 32 32 2 2 r2422S2304N32 r2422S2336N32
private theorem r2422S2368N64 : Budget r2422Packed 2422 r2422Den 2368 64 265 := @join r2422Packed 2422 r2422Den 2368 32 32 139 126 r2422S2368N32 r2422S2400N32
private theorem r2422S2432N64 : Budget r2422Packed 2422 r2422Den 2432 64 178 := @join r2422Packed 2422 r2422Den 2432 32 32 77 101 r2422S2432N32 r2422S2464N32
private theorem r2422S2496N64 : Budget r2422Packed 2422 r2422Den 2496 64 244 := @join r2422Packed 2422 r2422Den 2496 32 32 124 120 r2422S2496N32 r2422S2528N32
private theorem r2422S2560N64 : Budget r2422Packed 2422 r2422Den 2560 64 501 := @join r2422Packed 2422 r2422Den 2560 32 32 174 327 r2422S2560N32 r2422S2592N32
private theorem r2422S2624N64 : Budget r2422Packed 2422 r2422Den 2624 64 1489 := @join r2422Packed 2422 r2422Den 2624 32 32 701 788 r2422S2624N32 r2422S2656N32
private theorem r2422S2304N128 : Budget r2422Packed 2422 r2422Den 2304 128 269 := @join r2422Packed 2422 r2422Den 2304 64 64 4 265 r2422S2304N64 r2422S2368N64
private theorem r2422S2432N128 : Budget r2422Packed 2422 r2422Den 2432 128 422 := @join r2422Packed 2422 r2422Den 2432 64 64 178 244 r2422S2432N64 r2422S2496N64
private theorem r2422S2560N128 : Budget r2422Packed 2422 r2422Den 2560 128 1990 := @join r2422Packed 2422 r2422Den 2560 64 64 501 1489 r2422S2560N64 r2422S2624N64
private theorem r2422S2304N256 : Budget r2422Packed 2422 r2422Den 2304 256 691 := @join r2422Packed 2422 r2422Den 2304 128 128 269 422 r2422S2304N128 r2422S2432N128
private theorem r2422S2560N148 : Budget r2422Packed 2422 r2422Den 2560 148 2000 := @join r2422Packed 2422 r2422Den 2560 128 20 1990 10 r2422S2560N128 r2422S2688N20
private theorem r2422S2304N404 : Budget r2422Packed 2422 r2422Den 2304 404 2691 := @join r2422Packed 2422 r2422Den 2304 256 148 691 2000 r2422S2304N256 r2422S2560N148
theorem r2422Part3 : Budget r2422Packed 2422 r2422Den 2304 404 2691 := r2422S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
