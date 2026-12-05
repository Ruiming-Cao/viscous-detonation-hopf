import Round2uBatch2596Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2596G144 : Budget r2596Packed 2596 r2596Den 2304 16 1 := by decide +kernel
private theorem r2596G145 : Budget r2596Packed 2596 r2596Den 2320 16 1 := by decide +kernel
private theorem r2596G146 : Budget r2596Packed 2596 r2596Den 2336 16 1 := by decide +kernel
private theorem r2596G147 : Budget r2596Packed 2596 r2596Den 2352 16 1 := by decide +kernel
private theorem r2596G148 : Budget r2596Packed 2596 r2596Den 2368 16 1 := by decide +kernel
private theorem r2596G149 : Budget r2596Packed 2596 r2596Den 2384 16 21 := by decide +kernel
private theorem r2596G150 : Budget r2596Packed 2596 r2596Den 2400 16 16 := by decide +kernel
private theorem r2596G151 : Budget r2596Packed 2596 r2596Den 2416 16 12 := by decide +kernel
private theorem r2596G152 : Budget r2596Packed 2596 r2596Den 2432 16 10 := by decide +kernel
private theorem r2596G153 : Budget r2596Packed 2596 r2596Den 2448 16 8 := by decide +kernel
private theorem r2596G154 : Budget r2596Packed 2596 r2596Den 2464 16 4 := by decide +kernel
private theorem r2596G155 : Budget r2596Packed 2596 r2596Den 2480 16 10 := by decide +kernel
private theorem r2596G156 : Budget r2596Packed 2596 r2596Den 2496 16 13 := by decide +kernel
private theorem r2596G157 : Budget r2596Packed 2596 r2596Den 2512 16 9 := by decide +kernel
private theorem r2596G158 : Budget r2596Packed 2596 r2596Den 2528 16 11 := by decide +kernel
private theorem r2596G159 : Budget r2596Packed 2596 r2596Den 2544 16 17 := by decide +kernel
private theorem r2596G160 : Budget r2596Packed 2596 r2596Den 2560 16 22 := by decide +kernel
private theorem r2596G161 : Budget r2596Packed 2596 r2596Den 2576 16 26 := by decide +kernel
private theorem r2596G162 : Budget r2596Packed 2596 r2596Den 2592 16 31 := by decide +kernel
private theorem r2596G163 : Budget r2596Packed 2596 r2596Den 2608 16 46 := by decide +kernel
private theorem r2596G164 : Budget r2596Packed 2596 r2596Den 2624 16 28 := by decide +kernel
private theorem r2596G165 : Budget r2596Packed 2596 r2596Den 2640 16 64 := by decide +kernel
private theorem r2596G166 : Budget r2596Packed 2596 r2596Den 2656 16 60 := by decide +kernel
private theorem r2596G167 : Budget r2596Packed 2596 r2596Den 2672 16 92 := by decide +kernel
private theorem r2596G168 : Budget r2596Packed 2596 r2596Den 2688 16 2 := by decide +kernel
private theorem r2596G169 : Budget r2596Packed 2596 r2596Den 2704 4 0 := by decide +kernel
private theorem r2596S2304N32 : Budget r2596Packed 2596 r2596Den 2304 32 2 := @join r2596Packed 2596 r2596Den 2304 16 16 1 1 r2596G144 r2596G145
private theorem r2596S2336N32 : Budget r2596Packed 2596 r2596Den 2336 32 2 := @join r2596Packed 2596 r2596Den 2336 16 16 1 1 r2596G146 r2596G147
private theorem r2596S2368N32 : Budget r2596Packed 2596 r2596Den 2368 32 22 := @join r2596Packed 2596 r2596Den 2368 16 16 1 21 r2596G148 r2596G149
private theorem r2596S2400N32 : Budget r2596Packed 2596 r2596Den 2400 32 28 := @join r2596Packed 2596 r2596Den 2400 16 16 16 12 r2596G150 r2596G151
private theorem r2596S2432N32 : Budget r2596Packed 2596 r2596Den 2432 32 18 := @join r2596Packed 2596 r2596Den 2432 16 16 10 8 r2596G152 r2596G153
private theorem r2596S2464N32 : Budget r2596Packed 2596 r2596Den 2464 32 14 := @join r2596Packed 2596 r2596Den 2464 16 16 4 10 r2596G154 r2596G155
private theorem r2596S2496N32 : Budget r2596Packed 2596 r2596Den 2496 32 22 := @join r2596Packed 2596 r2596Den 2496 16 16 13 9 r2596G156 r2596G157
private theorem r2596S2528N32 : Budget r2596Packed 2596 r2596Den 2528 32 28 := @join r2596Packed 2596 r2596Den 2528 16 16 11 17 r2596G158 r2596G159
private theorem r2596S2560N32 : Budget r2596Packed 2596 r2596Den 2560 32 48 := @join r2596Packed 2596 r2596Den 2560 16 16 22 26 r2596G160 r2596G161
private theorem r2596S2592N32 : Budget r2596Packed 2596 r2596Den 2592 32 77 := @join r2596Packed 2596 r2596Den 2592 16 16 31 46 r2596G162 r2596G163
private theorem r2596S2624N32 : Budget r2596Packed 2596 r2596Den 2624 32 92 := @join r2596Packed 2596 r2596Den 2624 16 16 28 64 r2596G164 r2596G165
private theorem r2596S2656N32 : Budget r2596Packed 2596 r2596Den 2656 32 152 := @join r2596Packed 2596 r2596Den 2656 16 16 60 92 r2596G166 r2596G167
private theorem r2596S2688N20 : Budget r2596Packed 2596 r2596Den 2688 20 2 := @join r2596Packed 2596 r2596Den 2688 16 4 2 0 r2596G168 r2596G169
private theorem r2596S2304N64 : Budget r2596Packed 2596 r2596Den 2304 64 4 := @join r2596Packed 2596 r2596Den 2304 32 32 2 2 r2596S2304N32 r2596S2336N32
private theorem r2596S2368N64 : Budget r2596Packed 2596 r2596Den 2368 64 50 := @join r2596Packed 2596 r2596Den 2368 32 32 22 28 r2596S2368N32 r2596S2400N32
private theorem r2596S2432N64 : Budget r2596Packed 2596 r2596Den 2432 64 32 := @join r2596Packed 2596 r2596Den 2432 32 32 18 14 r2596S2432N32 r2596S2464N32
private theorem r2596S2496N64 : Budget r2596Packed 2596 r2596Den 2496 64 50 := @join r2596Packed 2596 r2596Den 2496 32 32 22 28 r2596S2496N32 r2596S2528N32
private theorem r2596S2560N64 : Budget r2596Packed 2596 r2596Den 2560 64 125 := @join r2596Packed 2596 r2596Den 2560 32 32 48 77 r2596S2560N32 r2596S2592N32
private theorem r2596S2624N64 : Budget r2596Packed 2596 r2596Den 2624 64 244 := @join r2596Packed 2596 r2596Den 2624 32 32 92 152 r2596S2624N32 r2596S2656N32
private theorem r2596S2304N128 : Budget r2596Packed 2596 r2596Den 2304 128 54 := @join r2596Packed 2596 r2596Den 2304 64 64 4 50 r2596S2304N64 r2596S2368N64
private theorem r2596S2432N128 : Budget r2596Packed 2596 r2596Den 2432 128 82 := @join r2596Packed 2596 r2596Den 2432 64 64 32 50 r2596S2432N64 r2596S2496N64
private theorem r2596S2560N128 : Budget r2596Packed 2596 r2596Den 2560 128 369 := @join r2596Packed 2596 r2596Den 2560 64 64 125 244 r2596S2560N64 r2596S2624N64
private theorem r2596S2304N256 : Budget r2596Packed 2596 r2596Den 2304 256 136 := @join r2596Packed 2596 r2596Den 2304 128 128 54 82 r2596S2304N128 r2596S2432N128
private theorem r2596S2560N148 : Budget r2596Packed 2596 r2596Den 2560 148 371 := @join r2596Packed 2596 r2596Den 2560 128 20 369 2 r2596S2560N128 r2596S2688N20
private theorem r2596S2304N404 : Budget r2596Packed 2596 r2596Den 2304 404 507 := @join r2596Packed 2596 r2596Den 2304 256 148 136 371 r2596S2304N256 r2596S2560N148
theorem r2596Part3 : Budget r2596Packed 2596 r2596Den 2304 404 507 := r2596S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
