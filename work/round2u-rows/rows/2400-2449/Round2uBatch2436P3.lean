import Round2uBatch2436Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2436G144 : Budget r2436Packed 2436 r2436Den 2304 16 1 := by decide +kernel
private theorem r2436G145 : Budget r2436Packed 2436 r2436Den 2320 16 1 := by decide +kernel
private theorem r2436G146 : Budget r2436Packed 2436 r2436Den 2336 16 1 := by decide +kernel
private theorem r2436G147 : Budget r2436Packed 2436 r2436Den 2352 16 1 := by decide +kernel
private theorem r2436G148 : Budget r2436Packed 2436 r2436Den 2368 16 1 := by decide +kernel
private theorem r2436G149 : Budget r2436Packed 2436 r2436Den 2384 16 31 := by decide +kernel
private theorem r2436G150 : Budget r2436Packed 2436 r2436Den 2400 16 21 := by decide +kernel
private theorem r2436G151 : Budget r2436Packed 2436 r2436Den 2416 16 18 := by decide +kernel
private theorem r2436G152 : Budget r2436Packed 2436 r2436Den 2432 16 16 := by decide +kernel
private theorem r2436G153 : Budget r2436Packed 2436 r2436Den 2448 16 11 := by decide +kernel
private theorem r2436G154 : Budget r2436Packed 2436 r2436Den 2464 16 13 := by decide +kernel
private theorem r2436G155 : Budget r2436Packed 2436 r2436Den 2480 16 8 := by decide +kernel
private theorem r2436G156 : Budget r2436Packed 2436 r2436Den 2496 16 13 := by decide +kernel
private theorem r2436G157 : Budget r2436Packed 2436 r2436Den 2512 16 18 := by decide +kernel
private theorem r2436G158 : Budget r2436Packed 2436 r2436Den 2528 16 23 := by decide +kernel
private theorem r2436G159 : Budget r2436Packed 2436 r2436Den 2544 16 32 := by decide +kernel
private theorem r2436G160 : Budget r2436Packed 2436 r2436Den 2560 16 22 := by decide +kernel
private theorem r2436G161 : Budget r2436Packed 2436 r2436Den 2576 16 44 := by decide +kernel
private theorem r2436G162 : Budget r2436Packed 2436 r2436Den 2592 16 70 := by decide +kernel
private theorem r2436G163 : Budget r2436Packed 2436 r2436Den 2608 16 75 := by decide +kernel
private theorem r2436G164 : Budget r2436Packed 2436 r2436Den 2624 16 58 := by decide +kernel
private theorem r2436G165 : Budget r2436Packed 2436 r2436Den 2640 16 124 := by decide +kernel
private theorem r2436G166 : Budget r2436Packed 2436 r2436Den 2656 16 129 := by decide +kernel
private theorem r2436G167 : Budget r2436Packed 2436 r2436Den 2672 16 91 := by decide +kernel
private theorem r2436G168 : Budget r2436Packed 2436 r2436Den 2688 16 4 := by decide +kernel
private theorem r2436G169 : Budget r2436Packed 2436 r2436Den 2704 4 0 := by decide +kernel
private theorem r2436S2304N32 : Budget r2436Packed 2436 r2436Den 2304 32 2 := @join r2436Packed 2436 r2436Den 2304 16 16 1 1 r2436G144 r2436G145
private theorem r2436S2336N32 : Budget r2436Packed 2436 r2436Den 2336 32 2 := @join r2436Packed 2436 r2436Den 2336 16 16 1 1 r2436G146 r2436G147
private theorem r2436S2368N32 : Budget r2436Packed 2436 r2436Den 2368 32 32 := @join r2436Packed 2436 r2436Den 2368 16 16 1 31 r2436G148 r2436G149
private theorem r2436S2400N32 : Budget r2436Packed 2436 r2436Den 2400 32 39 := @join r2436Packed 2436 r2436Den 2400 16 16 21 18 r2436G150 r2436G151
private theorem r2436S2432N32 : Budget r2436Packed 2436 r2436Den 2432 32 27 := @join r2436Packed 2436 r2436Den 2432 16 16 16 11 r2436G152 r2436G153
private theorem r2436S2464N32 : Budget r2436Packed 2436 r2436Den 2464 32 21 := @join r2436Packed 2436 r2436Den 2464 16 16 13 8 r2436G154 r2436G155
private theorem r2436S2496N32 : Budget r2436Packed 2436 r2436Den 2496 32 31 := @join r2436Packed 2436 r2436Den 2496 16 16 13 18 r2436G156 r2436G157
private theorem r2436S2528N32 : Budget r2436Packed 2436 r2436Den 2528 32 55 := @join r2436Packed 2436 r2436Den 2528 16 16 23 32 r2436G158 r2436G159
private theorem r2436S2560N32 : Budget r2436Packed 2436 r2436Den 2560 32 66 := @join r2436Packed 2436 r2436Den 2560 16 16 22 44 r2436G160 r2436G161
private theorem r2436S2592N32 : Budget r2436Packed 2436 r2436Den 2592 32 145 := @join r2436Packed 2436 r2436Den 2592 16 16 70 75 r2436G162 r2436G163
private theorem r2436S2624N32 : Budget r2436Packed 2436 r2436Den 2624 32 182 := @join r2436Packed 2436 r2436Den 2624 16 16 58 124 r2436G164 r2436G165
private theorem r2436S2656N32 : Budget r2436Packed 2436 r2436Den 2656 32 220 := @join r2436Packed 2436 r2436Den 2656 16 16 129 91 r2436G166 r2436G167
private theorem r2436S2688N20 : Budget r2436Packed 2436 r2436Den 2688 20 4 := @join r2436Packed 2436 r2436Den 2688 16 4 4 0 r2436G168 r2436G169
private theorem r2436S2304N64 : Budget r2436Packed 2436 r2436Den 2304 64 4 := @join r2436Packed 2436 r2436Den 2304 32 32 2 2 r2436S2304N32 r2436S2336N32
private theorem r2436S2368N64 : Budget r2436Packed 2436 r2436Den 2368 64 71 := @join r2436Packed 2436 r2436Den 2368 32 32 32 39 r2436S2368N32 r2436S2400N32
private theorem r2436S2432N64 : Budget r2436Packed 2436 r2436Den 2432 64 48 := @join r2436Packed 2436 r2436Den 2432 32 32 27 21 r2436S2432N32 r2436S2464N32
private theorem r2436S2496N64 : Budget r2436Packed 2436 r2436Den 2496 64 86 := @join r2436Packed 2436 r2436Den 2496 32 32 31 55 r2436S2496N32 r2436S2528N32
private theorem r2436S2560N64 : Budget r2436Packed 2436 r2436Den 2560 64 211 := @join r2436Packed 2436 r2436Den 2560 32 32 66 145 r2436S2560N32 r2436S2592N32
private theorem r2436S2624N64 : Budget r2436Packed 2436 r2436Den 2624 64 402 := @join r2436Packed 2436 r2436Den 2624 32 32 182 220 r2436S2624N32 r2436S2656N32
private theorem r2436S2304N128 : Budget r2436Packed 2436 r2436Den 2304 128 75 := @join r2436Packed 2436 r2436Den 2304 64 64 4 71 r2436S2304N64 r2436S2368N64
private theorem r2436S2432N128 : Budget r2436Packed 2436 r2436Den 2432 128 134 := @join r2436Packed 2436 r2436Den 2432 64 64 48 86 r2436S2432N64 r2436S2496N64
private theorem r2436S2560N128 : Budget r2436Packed 2436 r2436Den 2560 128 613 := @join r2436Packed 2436 r2436Den 2560 64 64 211 402 r2436S2560N64 r2436S2624N64
private theorem r2436S2304N256 : Budget r2436Packed 2436 r2436Den 2304 256 209 := @join r2436Packed 2436 r2436Den 2304 128 128 75 134 r2436S2304N128 r2436S2432N128
private theorem r2436S2560N148 : Budget r2436Packed 2436 r2436Den 2560 148 617 := @join r2436Packed 2436 r2436Den 2560 128 20 613 4 r2436S2560N128 r2436S2688N20
private theorem r2436S2304N404 : Budget r2436Packed 2436 r2436Den 2304 404 826 := @join r2436Packed 2436 r2436Den 2304 256 148 209 617 r2436S2304N256 r2436S2560N148
theorem r2436Part3 : Budget r2436Packed 2436 r2436Den 2304 404 826 := r2436S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
